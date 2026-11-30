#!/usr/bin/env python3
"""lua_subset.py -- tokenizer + recursive-descent parser for the machine-
generated Luau subset used by Luraph v15.0 VM sources.

Handles: local decls (single+multi), assignments (single+multi), compound
assign, calls (incl. method calls), index expressions, table constructors,
binary/unary ops (incl. and/or/not, comparison ops), if/elseif/else,
while/numeric-for/generic-for, function literals, return, break, continue,
if-else expressions, varargs.

AST nodes are plain dicts: {"t": "...", ...}.
Statements: Local, Assign, Compound, ExprStat, If, While, NumFor, GenFor,
Return, Break, Continue, Do.
Expressions: Name, Number, String, Bool, Nil, Vararg, Index, Call, Method,
Table, Binop, Unop, IfElse, Function.
"""
import re

KEYWORDS = {"and", "break", "do", "else", "elseif", "end", "false", "for",
            "function", "if", "in", "local", "nil", "not", "or", "repeat",
            "return", "then", "true", "until", "while", "continue"}

TOKEN_RE = re.compile(r"""
    (?P<ws>\s+)
  | (?P<longstr>\[(=*)\[)
  | (?P<num>0[xX][0-9a-fA-F]+|\d+\.\d+(?:[eE][+-]?\d+)?|\.\d+(?:[eE][+-]?\d+)?|\d+(?:[eE][+-]?\d+)?)
  | (?P<name>[A-Za-z_][A-Za-z0-9_]*)
  | (?P<str>'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*")
  | (?P<op>\.\.\.|\.\.|==|~=|<=|>=|\+=|-=|\*=|/=|%=|\^=|\.\.=|[-+*/%^#<>=(){}\[\];:,.])
""", re.X)

CMP_OPS = {"<": "Lt", ">": "Gt", "<=": "Le", ">=": "Ge", "==": "Eq", "~=": "Ne"}


def tokenize(src):
    toks = []
    i, n = 0, len(src)
    while i < n:
        m = TOKEN_RE.match(src, i)
        if not m:
            if src[i] == '-':
                # comment?
                m2 = re.match(r"--\[(=*)\[", src[i:])
                if m2:
                    close = "]" + m2.group(1) + "]"
                    j = src.find(close, i)
                    i = (j + len(close)) if j != -1 else n
                    continue
                m3 = re.match(r"--[^\n]*", src[i:])
                if m3:
                    i += m3.end()
                    continue
                raise SyntaxError(f"unexpected char {src[i]!r} at {i}")
            if src[i] == '[':
                m2 = re.match(r"\[(=*)\[", src[i:])
                if m2:
                    close = "]" + m2.group(1) + "]"
                    j = src.find(close, i)
                    toks.append(("str", src[i:(j + len(close)) if j != -1 else n]))
                    i = (j + len(close)) if j != -1 else n
                    continue
            raise SyntaxError(f"unexpected char {src[i]!r} at {i} ctx={src[max(0,i-30):i+10]!r}")
        kind = m.lastgroup
        text = m.group(0)
        i = m.end()
        if kind in ("ws",):
            continue
        if kind == "longstr":
            # find close
            eq = text[1:-1]
            close = "]" + eq + "]"
            j = src.find(close, i)
            if j == -1:
                raise SyntaxError("unterminated long string")
            toks.append(("str", src[m.start():j + len(close)]))
            i = j + len(close)
            continue
        toks.append((kind, text))
    toks.append(("eof", ""))
    return toks


class Parser:
    def __init__(self, toks):
        self.toks = toks
        self.p = 0

    def peek(self, k=0):
        return self.toks[self.p + k]

    def next(self):
        t = self.toks[self.p]
        self.p += 1
        return t

    def accept(self, kind, text=None):
        t = self.peek()
        if t[0] == kind and (text is None or t[1] == text):
            self.p += 1
            return t
        return None

    def expect(self, kind, text=None):
        t = self.accept(kind, text)
        if t is None:
            raise SyntaxError(f"expected {kind} {text!r}, got {self.peek()!r} at tok {self.p}")
        return t

    # ---------------- statements ----------------

    def parse_block(self, stops=("end", "else", "elseif", "until")):
        stmts = []
        while True:
            t = self.peek()
            if t[0] == "eof":
                break
            if t[0] == "name" and t[1] in stops:
                break
            if t[0] == "op" and t[1] == ";":
                self.next()
                continue
            st = self.parse_stmt()
            if st is not None:
                stmts.append(st)
        return stmts

    def parse_stmt(self):
        t = self.peek()
        if t[0] == "name":
            w = t[1]
            if w == "local":
                return self.parse_local()
            if w == "if":
                return self.parse_if()
            if w == "while":
                return self.parse_while()
            if w == "for":
                return self.parse_for()
            if w == "function":
                return self.parse_funcstat()
            if w == "return":
                return self.parse_return()
            if w == "break":
                self.next()
                return {"t": "Break"}
            if w == "continue":
                self.next()
                return {"t": "Continue"}
            if w == "do":
                self.next()
                body = self.parse_block()
                self.expect("name", "end")
                return {"t": "Do", "body": body}
        # expression statement (assignment or call)
        e = self.parse_postfix()
        if self.peek()[0] == "op" and self.peek()[1] in (",", "="):
            vars_ = [e]
            while self.accept("op", ","):
                vars_.append(self.parse_postfix())
            self.expect("op", "=")
            vals = [self.parse_expr()]
            while self.accept("op", ","):
                vals.append(self.parse_expr())
            return {"t": "Assign", "vars": vars_, "values": vals}
        if self.peek()[0] == "op" and self.peek()[1] in ("+=", "-=", "*=", "/=", "%=", "^=", "..="):
            op = self.next()[1][:-1]
            v = self.parse_expr()
            return {"t": "Compound", "op": op, "var": e, "value": v}
        return {"t": "ExprStat", "expr": e}

    def parse_local(self):
        self.expect("name", "local")
        names = []
        while True:
            names.append(self.expect("name")[1])
            if not self.accept("op", ","):
                break
        vals = []
        if self.accept("op", "="):
            vals.append(self.parse_expr())
            while self.accept("op", ","):
                vals.append(self.parse_expr())
        return {"t": "Local", "names": names, "values": vals}

    def parse_funcstat(self):
        self.expect("name", "function")
        # local function name / function a.b.c
        e = self.parse_primary()
        params, is_vararg = self.parse_params()
        body = self.parse_block()
        self.expect("name", "end")
        return {"t": "Assign", "vars": [e], "values": [{"t": "Function", "params": params, "vararg": is_vararg, "body": body}]}

    def parse_suffixed_target(self):
        e = self.parse_primary()
        return e

    def parse_params(self):
        self.expect("op", "(")
        params = []
        vararg = False
        if not self.accept("op", ")"):
            while True:
                t = self.peek()
                if t[0] == "op" and t[1] == "...":
                    self.next()
                    vararg = True
                    if not self.accept("op", ")"):
                        self.expect("op", ",")
                        self.expect("op", ")")
                    break
                params.append(self.expect("name")[1])
                if self.accept("op", ")"):
                    break
                self.expect("op", ",")
        return params, vararg

    def parse_if(self):
        self.expect("name", "if")
        branches = []
        cond = self.parse_expr()
        self.expect("name", "then")
        body = self.parse_block()
        branches.append((cond, body))
        while True:
            t = self.peek()
            if t[0] == "name" and t[1] == "elseif":
                self.next()
                c = self.parse_expr()
                self.expect("name", "then")
                b = self.parse_block()
                branches.append((c, b))
            elif t[0] == "name" and t[1] == "else":
                self.next()
                b = self.parse_block()
                branches.append((None, b))
                break
            else:
                break
        self.expect("name", "end")
        return {"t": "If", "branches": branches}

    def parse_while(self):
        self.expect("name", "while")
        cond = self.parse_expr()
        self.expect("name", "do")
        body = self.parse_block()
        self.expect("name", "end")
        return {"t": "While", "cond": cond, "body": body}

    def parse_for(self):
        self.expect("name", "for")
        n1 = self.expect("name")[1]
        if self.accept("op", "="):
            a = self.parse_expr()
            self.expect("op", ",")
            b = self.parse_expr()
            c = None
            if self.accept("op", ","):
                c = self.parse_expr()
            self.expect("name", "do")
            body = self.parse_block()
            self.expect("name", "end")
            return {"t": "NumFor", "var": n1, "start": a, "stop": b, "step": c, "body": body}
        names = [n1]
        while self.accept("op", ","):
            names.append(self.expect("name")[1])
        self.expect("name", "in")
        exprs = [self.parse_expr()]
        while self.accept("op", ","):
            exprs.append(self.parse_expr())
        self.expect("name", "do")
        body = self.parse_block()
        self.expect("name", "end")
        return {"t": "GenFor", "names": names, "exprs": exprs, "body": body}

    def parse_return(self):
        self.expect("name", "return")
        if self.peek()[0] == "name" and self.peek()[1] in ("end", "else", "elseif", "until"):
            return {"t": "Return", "values": []}
        if self.peek()[0] == "eof" or (self.peek()[0] == "op" and self.peek()[1] == ";"):
            return {"t": "Return", "values": []}
        vals = [self.parse_expr()]
        while self.accept("op", ","):
            vals.append(self.parse_expr())
        return {"t": "Return", "values": vals}

    # ---------------- expressions ----------------

    def parse_expr(self):
        return self.parse_or()

    def parse_or(self):
        l = self.parse_and()
        while self.peek()[0] == "name" and self.peek()[1] == "or":
            self.next()
            r = self.parse_and()
            l = {"t": "Binop", "op": "Or", "l": l, "r": r}
        return l

    def parse_and(self):
        l = self.parse_cmp()
        while self.peek()[0] == "name" and self.peek()[1] == "and":
            self.next()
            r = self.parse_cmp()
            l = {"t": "Binop", "op": "And", "l": l, "r": r}
        return l

    def parse_cmp(self):
        l = self.parse_bor()
        while self.peek()[0] == "op" and self.peek()[1] in CMP_OPS:
            op = CMP_OPS[self.next()[1]]
            r = self.parse_bor()
            l = {"t": "Binop", "op": op, "l": l, "r": r}
        return l

    def parse_bor(self):
        l = self.parse_bxor()
        while self.peek()[0] == "name" and self.peek()[1] == "bor":
            self.next()
            r = self.parse_bxor()
            l = {"t": "Binop", "op": "Bor", "l": l, "r": r}
        return l

    def parse_bxor(self):
        l = self.parse_band()
        while True:
            t = self.peek()
            if t[0] == "name" and t[1] == "bxor":
                self.next()
                r = self.parse_band()
                l = {"t": "Binop", "op": "Bxor", "l": l, "r": r}
            elif t[0] == "op" and t[1] == "~":
                self.next()
                r = self.parse_band()
                l = {"t": "Binop", "op": "Bxor", "l": l, "r": r}
            else:
                break
        return l

    def parse_band(self):
        l = self.parse_shift()
        while self.peek()[0] == "name" and self.peek()[1] == "band":
            self.next()
            r = self.parse_shift()
            l = {"t": "Binop", "op": "Band", "l": l, "r": r}
        return l

    def parse_shift(self):
        l = self.parse_concat()
        while True:
            t = self.peek()
            if t[0] == "name" and t[1] in ("lshift", "rshift"):
                self.next()
                r = self.parse_concat()
                l = {"t": "Binop", "op": "Lsh" if t[1] == "lshift" else "Rsh", "l": l, "r": r}
            else:
                break
        return l

    def parse_concat(self):
        l = self.parse_add()
        if self.peek()[0] == "op" and self.peek()[1] == "..":
            self.next()
            r = self.parse_concat()
            return {"t": "Binop", "op": "Cat", "l": l, "r": r}
        return l

    def parse_add(self):
        l = self.parse_mul()
        while self.peek()[0] == "op" and self.peek()[1] in ("+", "-"):
            op = "Add" if self.next()[1] == "+" else "Sub"
            r = self.parse_mul()
            l = {"t": "Binop", "op": op, "l": l, "r": r}
        return l

    def parse_mul(self):
        l = self.parse_unary()
        while self.peek()[0] == "op" and self.peek()[1] in ("*", "/", "%", "^"):
            sym = self.next()[1]
            op = {"*": "Mul", "/": "Div", "%": "Mod", "^": "Pow"}[sym]
            r = self.parse_unary()
            l = {"t": "Binop", "op": op, "l": l, "r": r}
        return l

    def parse_unary(self):
        t = self.peek()
        if t[0] == "name" and t[1] == "not":
            self.next()
            return {"t": "Unop", "op": "Not", "e": self.parse_unary()}
        if t[0] == "op" and t[1] in ("-", "#", "~"):
            self.next()
            op = {"-": "Neg", "#": "Len", "~": "Bnot"}[t[1]]
            return {"t": "Unop", "op": op, "e": self.parse_unary()}
        return self.parse_postfix()

    def parse_postfix(self):
        e = self.parse_primary()
        while True:
            t = self.peek()
            if t[0] == "op" and t[1] == ".":
                self.next()
                nm = self.expect("name")[1]
                e = {"t": "Index", "obj": e, "key": {"t": "String", "v": nm}}
            elif t[0] == "op" and t[1] == "[":
                self.next()
                k = self.parse_expr()
                self.expect("op", "]")
                e = {"t": "Index", "obj": e, "key": k}
            elif t[0] == "op" and t[1] == "(":
                args = self.parse_args_close()
                e = {"t": "Call", "fn": e, "args": args}
            elif t[0] == "op" and t[1] == ":":
                self.next()
                nm = self.expect("name")[1]
                if self.peek()[0] == "op" and self.peek()[1] == "(":
                    args = self.parse_args_close()
                else:
                    args = []
                e = {"t": "Method", "obj": e, "name": nm, "args": args}
            elif (t[0] == "str") or (t[0] == "op" and t[1] == "{"):
                args = [self.parse_simple_expr()]
                e = {"t": "Call", "fn": e, "args": args}
            else:
                break
        return e

    def parse_args_close(self):
        self.expect("op", "(")
        args = []
        if not self.accept("op", ")"):
            while True:
                args.append(self.parse_expr())
                if self.accept("op", ")"):
                    break
                self.expect("op", ",")
        return args

    def parse_simple_expr(self):
        t = self.peek()
        if t[0] == "num":
            self.next()
            v = float(t[1])
            if v.is_integer() and "." not in t[1] and "e" not in t[1].lower() and "x" not in t[1].lower():
                v = int(t[1], 0)
            return {"t": "Number", "v": v}
        if t[0] == "str":
            self.next()
            return {"t": "String", "v": decode_lua_string(t[1])}
        if t[0] == "op" and t[1] == "{":
            return self.parse_table()
        return self.parse_expr()

    def parse_table(self):
        self.expect("op", "{")
        items = []
        while not self.accept("op", "}"):
            if self.peek()[0] == "op" and self.peek()[1] == "[":
                self.next()
                k = self.parse_expr()
                self.expect("op", "]")
                self.expect("op", "=")
                v = self.parse_expr()
                items.append({"key": k, "value": v})
            elif self.peek()[0] == "name" and self.peek(1)[0] == "op" and self.peek(1)[1] == "=":
                nm = self.next()[1]
                self.next()
                v = self.parse_expr()
                items.append({"key": {"t": "String", "v": nm}, "value": v})
            else:
                items.append({"key": None, "value": self.parse_expr()})
            if not self.accept("op", ",") and not self.accept("op", ";"):
                self.expect("op", "}")
                break
        return {"t": "Table", "items": items}

    def parse_primary(self):
        t = self.peek()
        if t[0] == "name":
            if t[1] == "function":
                self.next()
                params, vararg = self.parse_params()
                body = self.parse_block()
                self.expect("name", "end")
                return {"t": "Function", "params": params, "vararg": vararg, "body": body}
            if t[1] == "if":
                # if-else expression
                self.next()
                cond = self.parse_expr()
                self.expect("name", "then")
                a = self.parse_expr()
                self.expect("name", "else")
                b = self.parse_expr()
                return {"t": "IfElse", "cond": cond, "a": a, "b": b}
            self.next()
            return {"t": "Name", "name": t[1]}
        if t[0] == "num":
            self.next()
            v = float(t[1])
            if v.is_integer() and "." not in t[1] and "e" not in t[1].lower() and "x" not in t[1].lower():
                v = int(t[1], 0)
            return {"t": "Number", "v": v}
        if t[0] == "str":
            self.next()
            return {"t": "String", "v": decode_lua_string(t[1])}
        if t[0] == "op" and t[1] == "(":
            self.next()
            e = self.parse_expr()
            self.expect("op", ")")
            return e
        if t[0] == "op" and t[1] == "...":
            self.next()
            return {"t": "Vararg"}
        if t[0] == "op" and t[1] == "{":
            return self.parse_table()
        if t[0] == "name" and t[1] in ("true", "false", "nil"):
            self.next()
            return {"t": "Bool", "v": t[1] == "true"} if t[1] != "nil" else {"t": "Nil"}
        raise SyntaxError(f"unexpected token {t!r} at {self.p}")


def decode_lua_string(lit):
    body = lit
    if body.startswith("["):
        m = re.match(r"\[(=*)\[", body)
        if m:
            body = body[m.end():body.rfind("]" + m.group(1) + "]")]
            return body
        return body
    q = body[0]
    body = body[1:-1]
    out = []
    i = 0
    while i < len(body):
        c = body[i]
        if c == "\\":
            nx = body[i + 1]
            if nx == "n":
                out.append("\n"); i += 2
            elif nx == "t":
                out.append("\t"); i += 2
            elif nx == "r":
                out.append("\r"); i += 2
            elif nx in ('\\', '"', "'"):
                out.append(nx); i += 2
            elif nx == "z":
                i += 2
                while i < len(body) and body[i] in " \t\r\n":
                    i += 1
            elif nx == "x":
                out.append(chr(int(body[i + 2:i + 4], 16))); i += 4
            elif nx.isdigit():
                num = ""
                j = i + 1
                while j < len(body) and body[j].isdigit() and len(num) < 3:
                    num += body[j]; j += 1
                out.append(chr(int(num))); i = j
            else:
                out.append(nx); i += 2
        else:
            out.append(c); i += 1
    return "".join(out)


def parse_source(src):
    toks = tokenize(src)
    p = Parser(toks)
    return p.parse_block()
