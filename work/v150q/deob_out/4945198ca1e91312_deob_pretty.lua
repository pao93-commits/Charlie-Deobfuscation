return setmetatable({dW=function(Q,a,_,R,J,x,w,E,h)
    if w<=276 then
        h[E]=_;
        h[h[1]]=R[2];
        local w=Q[28](J,x);
        local Q,J=not not(128<=w)and 83 or 41,R[1];
        return Q,R[2],J,a,x,4,w;
    else
        local Q,J=(a-128)*128,x-128;
        local a,x=Q+(E*16384+J),R[1];
        return 187,R[2],x,a,3,E,_;
    end;
end,K=function(Q,...)
    return(...)[...];
end,vs=function(Q,a,_,R,J,x,w)
    if a<=89 then
        return 105,1+R,_,J,x;elseif a<=90 then
        local a=Q[28](J,1+R);
        if not not(128<=a)then
            return 20,R,_,J,a;
        else
            return 213,R,_,a,x;
        end;
    else
        local Q,a,E=w[5],w[1],w[3];
        local h,U=Q+a,a<=0;
        local a,k,s=not U,h>=E,h<=E;
        Q=U and k or a and s;
        w[5]=h;
        if Q then
            return 192,R,h,J,x;
        else
            return 22,R,_,J,x;
        end;
    end;
end,ds=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if s<=56 then
        if s<=55 then
            local A=U%h;
            Q[73](b,x,(Q[22](R,Q[28](J,x+c),A)));
            local p,S=9,(a+A*w)%256;
            Q[73](b,p,(Q[22](S,R,(Q[28](J,c+p)))));
            return 66,E,R,_,10,(w*S+a)%256,Q[73],Q[28];
        else
            local J,b=Q[57](_),1+0;
            local Q=1-b;
            return 91,{b,E,_+0,nil,Q},J,_,x,U,h,k;
        end;elseif s<=57 then
        return not(118==w)and 173 or 155,E,R,_,x,U,h,k;
    else
        local Q=_-128+a*128;
        return 223,E,2+R,Q,x,U,h,k;
    end;
end,[53]=buffer.readi32,C=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if _<=48 then
        local c,A,p,S=Q[28](k,J+3),(x-128)*16384,2097152*(U-128),R-128;
        local R=c%128*128;
        local U,W,v=(c-c%128)*2097152+(R+A+p+S),J+4,E[1];
        return 320,E[2],v,b,w,W,h,k,s,U;elseif _<=49 then
        local _,R,U,c=a[a[8]],a[a[10]],a[a[12]],a[a[11]];
        _[0]=a[a[16]];
        local A,p=a[15],E[1];
        return 281,E[2],p,_,R,U,c,0,A,x;
    else
        a[h]=s;
        local a=Q[28](k,J);
        local Q,_=a<128 and 228 or 131,E[1];
        return Q,E[2],_,b,w,J,8,k,a,x;
    end;
end,TT=function(Q,...)
    local a,_,R,J,x,w,E,h,U,k,s=Q:AW();
    local b,c,A,p,S,W,v,D,I,z,f=_,R,Q[8](...),J,x,w,E,h,U,k,s;
    while a do
        if b<=16 then
            if b<=7 then
                if b<=3 then
                    b,p,W,v,D,I=Q:hW(p,I,z,D,b,W,v);elseif b<=5 then
                    b,p,W,D=Q:SW(W,b,I,z,D,v,p);
                else
                    b,W,I=Q:FW(I,b,z,f,p,W);
                end;elseif b<=11 then
                b,c,p,W,v=Q:nW(W,b,p,I,D,c,v,S);
            else
                b,p,S,W,v,D=Q:ys(b,D,W,S,p,v,I,Q:kW(A));
            end;elseif b<=24 then
            if b<=20 then
                b,p,I,z,f=Q:ps(I,b,z,f,S,W,p);
            else
                _,R,U,J,s,E=Q:as(I,v,p,D,W,b,z);
                if _==1 then
                    b,W,v,D,I=R,U,J,s,E;elseif _==2 then
                    return p;
                end;
            end;elseif b<=28 then
            b,W,D,I=Q:Us(I,z,W,D,p,c,b,f);
        else
            b,p,W,v,D,z=Q:Os(W,b,v,D,S,p,I,z);
        end;
    end;
end,[6]=vector.create,GT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if E<=169 then
        U(k,h,(Q[22](J,b,(s(a,x+h)))));
        local E=15;
        Q[73](k,E,(Q[22]((_+w*b)%256,J,(Q[28](a,E+x)))));
        return 15,Q[6](Q[87](k,R),Q[87](k,4),Q[87](k,8),(Q[87](k,12))),J,R;
    else
        local a=1+J;
        local _=Q[28](w,a);
        return not not(128<=_)and 9 or 147,x,a,_;
    end;
end,BW=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if _<=231 then
        if _<=230 then
            x[k]=R;
            local R=Q[28](E,w);
            local c,A=not(R>=128)and 237 or 71,a[1];
            return c,a[2],A,U,x,s,w,R,b,h;
        else
            a[1]=a[2][6];
            local R,c=a[1][J],a[2][5];
            local J=1+R;
            R=Q[28](c,J);
            local A,p=not(R>=128)and 145 or 51,a[1];
            return A,a[2],p,c,J,R,w,k,b,h;
        end;elseif _<=232 then
        local R=Q[28](E,w+2);
        local J,c=not(R>=128)and 149 or 7,a[1];
        return J,a[2],c,U,x,s,w,k,b,R;elseif _<=233 then
        local _,R=1+w,a[1];
        return 253,a[2],R,U,x,s,_,k,b,h;
    else
        local _=Q[28](E,w);
        local Q,R=not(_>=128)and 190 or 104,a[1];
        return Q,a[2],R,U,x,s,w,k,_,h;
    end;
end,[67]=bit32.lshift,[94]=setmetatable,xs=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if E<=78 then
        if E<=77 then
            local b=(h*w+x)%256;
            Q[73](J,U,(Q[22](b,a,(Q[28](s,k+U)))));
            return 88,b,J,U,R,_;
        else
            return not(s<81)and 5 or 135,h,J,U,R,_;
        end;elseif E<=79 then
        return 104,1+h,J,U,R,_;
    else
        local _=U%R;
        Q[73](x,J,(Q[22](k,_,(Q[28](s,J+h)))));
        local R,J=9,(a*_+w)%256;
        Q[73](x,R,(Q[22](Q[28](s,h+R),J,k)));
        return 8,h,10,(J*a+w)%256,Q[73],Q[28];
    end;
end,S=function(Q,a,_,R,J,x,w,E,h)
    if _<=143 then
        local _=128*(R-128);
        local U,k,s=h-128+16384*w+_,3+E,a[1];
        return 241,a[2],s,x,U,k;
    else
        local _,w,U,k=Q[28](J,3+x),16384*(R-128),2097152*(E-128),h-128;
        local Q=128*(_%128);
        local R,J,h=2097152*(_-_%128)+k+(w+(U+Q)),4+x,a[1];
        return 161,a[2],h,J,R,E;
    end;
end,P=function(Q,a,_,R,J,x,w,E)
    if x<=62 then
        if x<=61 then
            local h,U=1+w,E[1];
            return 70,E[2],U,h,J,R;
        else
            local h,U=128*(J-128),R-128;
            local k,s,b=h+(16384*a+U),3+w,E[1];
            return 16,E[2],b,s,k,R;
        end;elseif x<=63 then
        local h,U,k,s=Q[28](_,3+w),16384*(J-128),(R-128)*2097152,a-128;
        local a=h%128*128;
        local b,c,A=2097152*(h-h%128)+(a+U)+k+s,4+w,E[1];
        return 77,E[2],A,c,b,R;elseif x<=64 then
        local a=Q[28](_,1+w);
        local x,h=not(a>=128)and 246 or 222,E[1];
        return x,E[2],h,w,a,R;
    else
        local a=Q[28](_,w+1);
        local Q,_=not(128>a)and 160 or 57,E[1];
        return Q,E[2],_,w,J,a;
    end;
end,MW=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if U<=278 then
        local c,A,p,S=Q[28](R,3+J),16384*(s-128),(E-128)*2097152,a-128;
        local a,R=128*(c%128),2097152*(c-c%128);
        local c,W,v=a+A+(p+(R+S)),4+J,k[1];
        return 193,h,k[2],v,W,w,b,c;elseif U<=279 then
        local a,R=Q[57](x),Q[57](x);
        _[_[9]]=a;
        _[_[12]]=R;
        R=1+0;
        local Q,_={1-R,R,h,nil,x+0},k[1];
        return 258,Q,k[2],_,J,a,b,s;
    else
        local Q,a=(b-128)*128,s-128;
        local _,R,x=E*16384+(Q+a),J+3,k[1];
        return 50,h,k[2],x,R,w,_,s;
    end;
end,XT=function(Q,a,_,R,J,x,w)
    if x<=186 then
        local x=w+1;
        local E=Q[28](_,x);
        return not(128<=E)and 172 or 120,a,x,E;
    else
        local x,E,h,U=Q[28](_,a+3),(w-128)*16384,2097152*(R-128),J-128;
        local Q=128*(x%128);
        local _=U+((x-x%128)*2097152+(E+Q+h));
        return 75,a+4,_,R;
    end;
end,[78]=buffer.writef64,es=function(Q,a,_,R,J,x,w,E)
    if w<=101 then
        if w<=100 then
            local h=R+1;
            local U=Q[28](J,h);
            return U<128 and 131 or 216,h,U,_;
        else
            local J=Q[a];
            if not J then
                return 215,x,R,_;
            else
                return 199,J,R,_;
            end;
        end;elseif w<=102 then
        local Q,a,J=E[4],E[2],E[3];
        local w,h=Q+a,a<=0;
        local a,U,k=not h,w>=J,w<=J;
        Q=h and U or a and k;
        E[4]=w;
        if Q then
            return 129,x,R,w;
        else
            return 65,x,R,_;
        end;
    else
        return 83,x,R+1,_;
    end;
end,HW=function(Q,a,_,R,J,x,w,E,h,U)
    if R then
        if w<=189 then
            local R=128*(_-128);
            local k,s,b=E-128+(a*16384+R),3+h,U[1];
            return 194,U[2],b,s,k;
        else
            local R,k=h+1,U[1];
            return 320,U[2],k,R,_;
        end;elseif w<=191 then
        local R,k,s,b=Q[28](J,h+3),(_-128)*16384,(E-128)*2097152,a-128;
        local c,A=R%128*128,(R-R%128)*2097152;
        local R,p,S=b+(c+s+k+A),4+h,U[1];
        return 16,U[2],S,p,R;elseif w<=192 then
        local R,w,k,s=Q[28](J,h+3),(_-128)*16384,(E-128)*2097152,a-128;
        local Q,a=128*(R%128),(R-R%128)*2097152;
        local R,J,b=Q+w+(s+(a+k)),4+h,U[1];
        return 260,U[2],b,J,R;
    else
        x[_]=E;
        local Q=U[1];
        return 119,U[2],Q,h,_;
    end;
end,[41]=buffer.writeu32,wW=function(Q,a,_,R,J,x,w,E)
    if J<=201 then
        if J<=199 then
            local h=Q[28](x,E+1);
            local U,k=not(128<=h)and 5 or 137,w[1];
            return U,w[2],k,E,a,R,h;elseif J<=200 then
            local h=128*(a-128);
            local U,k,s=R-128+16384*_+h,3+E,w[1];
            return 128,w[2],s,k,U,R,_;
        else
            local h=a-128;
            local U,k,s=R*128+h,2+E,w[1];
            return 128,w[2],s,k,U,R,_;
        end;elseif J<=202 then
        local h,U=E+1,w[1];
        return 284,w[2],U,h,a,R,_;elseif J<=203 then
        local J,h=E+1,w[1];
        return 114,w[2],h,J,a,R,_;
    else
        local R=Q[28](x,1+E);
        local Q,J=128>R and 248 or 205,w[1];
        return Q,w[2],J,E,a,R,_;
    end;
end,G=function(Q,a,_,R,J,x,w,E)
    if a<=0 then
        local a=Q[28](x,J+1);
        local Q,J=128>a and 273 or 226,E[1];
        return Q,E[2],J,_,a;
    else
        local Q,a,J=w[2],w[1],w[4];
        local x,h=Q+a,a<=0;
        local Q,U,k=not h,x>=J,x<=J;
        a=h and U or Q and k;
        w[2]=x;
        if a then
            J=E[1];
            return 91,E[2],J,x,R;
        else
            k=E[1];
            return 285,E[2],k,_,R;
        end;
    end;
end,[29]=setfenv,V=function(Q,a,_,R,J,x,w,E)
    if E<=82 then
        local E,h,U,k=Q[28](J,3+R),16384*(x-128),2097152*(a-128),_-128;
        local a,s,b=128*(E%128)+(h+(k+(E-E%128)*2097152+U)),4+R,w[1];
        return 271,w[2],b,s,a,_;
    else
        local a=Q[28](J,R+1);
        local Q,_=not(128>a)and 37 or 110,w[1];
        return Q,w[2],_,R,x,a;
    end;
end,IW=function(Q,a,_,R,J,x,w,E,h,U)
    if R<=268 then
        local k,s,b,c=Q[28](x,3+h),(E-128)*16384,(_-128)*2097152,J-128;
        local J,A,p=128*(k%128)+(s+(c+(b+2097152*(k-k%128)))),4+h,a[1];
        return 128,a[2],p,w,U,A,J,_;elseif R<=269 then
        local R={[Q.Gs]=function(J,k)
            local s,b,c,A,p,S,W,v,D,I,z,f,o,N,i=Q:ws();
            local H,d,Z,P,C,T,r,O,X,B,L,Y,F,u,q,m=b,c,J,k,A,p,S,W,v,D,I,z,f,o,N,i;
            while s do
                if H<=118 then
                    if H<=58 then
                        if H<=28 then
                            if H<=13 then
                                if H<=6 then
                                    if H<=2 then
                                        H,T,O,X=Q:Js(B,L,X,T,H,O);elseif H<=4 then
                                        H,C,T,X,B,L,Y,F=Q:is(H,B,L,O,F,X,Y,T,C);
                                    else
                                        i,k,W,J,f,D,S,c=nil;
                                        H,C,i,k,W,J,f,D,S,c=Q:Xs(C,H,O,T,r,X);
                                    end;elseif H<=9 then
                                    H,C,O,B=Q:us(u,r,q,F,X,Y,B,T,L,O,H,C);
                                else
                                    H,d,C,T,O,X,L=Q:ss(T,d,X,r,L,H,O,C);
                                end;elseif H<=20 then
                                if H<=16 then
                                    H,T,Y,F,u=Q:Ys(F,u,O,T,Z,P,C,X,H,B,L,Y);
                                else
                                    H,d,C,r,X,B,L=Q:Bs(H,r,q,X,T,C,m,d,L,B,O,Y,F,u);
                                end;elseif H<=24 then
                                H,d,C,T,Y,F,u,q=Q:qs(X,T,u,q,H,B,L,d,C,O,Y,F);
                            else
                                H,d,C,T,r,O,u=Q:js(Y,u,O,X,H,r,C,T,d);
                            end;elseif H<=43 then
                            if H<=35 then
                                if H<=31 then
                                    H,d,C,T,r,O=Q:Qs(O,H,T,d,C,X,L,r,B,F);
                                else
                                    H,C,T,r,O,X,B=Q:Ns(O,L,B,Y,r,T,H,X,C);
                                end;elseif H<=39 then
                                H,C,T,r,O,B,L,Y,F,u,q,m=Q:gs(B,H,r,F,X,Y,O,C,u,m,L,q,T);elseif H<=41 then
                                H,C,T,X,B,L,Y,F,u,q,m=Q:Es(H,q,m,L,T,O,Y,F,u,B,X,C);
                            else
                                H,C,T,X,B,L,Y,F,u=Q:Cs(L,O,X,Y,F,C,r,u,B,H,T);
                            end;elseif H<=50 then
                            if H<=46 then
                                H,T,r=Q:Zs(B,T,Y,O,r,H);
                            else
                                H,C,T,r=Q:Is(H,T,r,B,C,X,O,Y);
                            end;elseif H<=54 then
                            H,C,T,O,X,B=Q:Ps(X,B,H,T,C,O,r);
                        else
                            H,d,T,r,Y,F,u,q=Q:ds(B,r,T,O,Y,X,d,u,F,q,H,L,C);
                        end;elseif H<=88 then
                        if H<=73 then
                            if H<=65 then
                                if H<=61 then
                                    H,C,T,r,X,L=Q:Ms(L,O,C,H,r,T,B,X);
                                else
                                    H,d,r,O,L=Q:Ts(O,H,X,d,L,r,B,T);
                                end;elseif H<=69 then
                                H,C,T,r,B,L=Q:Ws(u,B,C,H,Y,q,L,X,T,F,O,r);elseif H<=71 then
                                H,T,r,Y=Q:Vs(L,T,H,B,X,O,F,Y,r,C);
                            else
                                H,T,Y,F=Q:Ls(T,C,X,u,F,B,q,L,m,H,O,Y);
                            end;elseif H<=80 then
                            if H<=76 then
                                H,C,O,u=Q:ts(T,X,C,d,O,H,u);
                            else
                                H,C,Y,F,u,q=Q:xs(r,q,u,Y,L,B,H,C,F,T,X);
                            end;elseif H<=84 then
                            H,T,r,O,X=Q:ls(B,Y,O,r,T,H,X);
                        else
                            H,T,O,F=Q:Rs(T,H,d,O,B,F,X);
                        end;elseif H<=103 then
                        if H<=95 then
                            if H<=91 then
                                H,T,r,X,B=Q:vs(H,r,T,X,B,d);
                            else
                                A,z,I,b,N=Q:Ds(r,X,H,O,T);
                                if A==1 then
                                    H,T,r,O=z,I,b,N;elseif A==2 then
                                    return C;
                                end;
                            end;elseif H<=99 then
                            if H<=97 then
                                H,C,r=Q:zs(F,u,C,m,L,O,r,B,d,Y,T,H,q,X);
                            else
                                H,B=Q:bs(H,B,T,Y);
                            end;
                        else
                            H,C,T,B=Q:es(O,B,T,X,C,H,d);
                        end;elseif H<=110 then
                        if H<=106 then
                            H,d,C,O,B,L,Y,F,u,q,m=Q:os(d,q,r,X,T,u,Y,F,L,H,C,O,B,m);
                        else
                            H,C,T,O=Q:_s(O,X,H,C,B,r,T);
                        end;elseif H<=114 then
                        H,T,Y,F=Q:fs(L,r,H,q,T,X,C,u,Y,B,F);
                    else
                        H,C,T,r,Y,F,u,q=Q:As(F,O,u,L,Y,q,H,C,r,B,X,T);
                    end;elseif H<=178 then
                    if H<=148 then
                        if H<=133 then
                            if H<=125 then
                                if H<=121 then
                                    H,d,C,T,r,B,L,Y,F=Q:hs(d,T,H,Y,X,L,r,F,C,B);
                                else
                                    H,C,T,r,B=Q:Ss(T,H,B,X,d,r,C);
                                end;elseif H<=129 then
                                if H<=127 then
                                    H,C,Y,F,u,q=Q:Fs(L,H,T,u,F,Y,r,q,O,C,B,X,m);
                                else
                                    H,C=Q:ns(C,Y,O,H,L,r,u,F,X,m,q,T,B);
                                end;
                            else
                                H,C,T,r=Q:ks(H,C,B,X,r,T);
                            end;elseif H<=140 then
                            if H<=136 then
                                o,v=nil;
                                H,C,r,o,v=Q:yT(O,H,r,T,C);
                            else
                                H,d,X,B,F=Q:pT(d,B,C,O,T,H,X,r,F);
                            end;elseif H<=144 then
                            H,C,T,r,X,B,L,Y,F,u,q,m=Q:aT(L,O,C,m,B,Y,X,q,F,H,r,u,T);
                        else
                            H,d,C,T=Q:UT(d,T,r,H,B,O,C);
                        end;elseif H<=163 then
                        if H<=155 then
                            if H<=151 then
                                H,r,Y,F,u,q,m=Q:OT(O,C,F,q,T,Y,X,r,B,H,m,u,L);
                            else
                                H,C,T,r,O,Y,F,u,q=Q:KT(Y,T,X,B,q,r,O,H,F,C,L,u);
                            end;elseif H<=159 then
                            H,C,B=Q:cT(Y,C,F,r,H,O,T,B,L,X);
                        else
                            H,d,C,T,r,O,X=Q:mT(B,F,r,L,d,X,H,O,C,T);
                        end;elseif H<=170 then
                        if H<=166 then
                            H,C,T,X,B,L,Y,F,u,q,m=Q:HT(F,C,Y,T,X,m,L,B,u,q,O,H);elseif H<=168 then
                            H,X,Y,F=Q:rT(L,T,Y,O,C,d,H,u,m,F,B,q,X);
                        else
                            H,C,T,r=Q:GT(O,B,r,T,C,X,H,Y,u,L,q,F);
                        end;elseif H<=174 then
                        H,d,C,T,r,O,X,B,L,Y,F,u,q,m=Q:wT(C,u,F,O,X,r,d,H,q,Y,L,B,T,m);
                    else
                        H,T,r,O=Q:JT(T,r,H,C,B,X,O);
                    end;elseif H<=208 then
                    if H<=193 then
                        if H<=185 then
                            H,C,T,O,Y,F,u,q=Q:iT(u,H,T,C,q,L,r,X,B,O,F,Y);elseif H<=189 then
                            if H<=187 then
                                H,C,T,r=Q:XT(C,X,r,O,H,T);
                            else
                                H,d,T,r=Q:uT(d,H,B,r,T,X,O);
                            end;
                        else
                            H,d,C,X=Q:sT(T,X,d,C,O,H);
                        end;elseif H<=200 then
                        if H<=196 then
                            H,T,r,O=Q:YT(O,B,H,L,X,r,T);
                        else
                            H,d,C,T,r=Q:BT(d,O,r,X,H<=198,H,T,B,C);
                        end;elseif H<=204 then
                        if H<=202 then
                            H,C,T,X,B,L,Y,F,u,q,m=Q:qT(L,T,H,B,Y,m,C,u,X,O,q,F);
                        else
                            H,C,T,r=Q:jT(L,T,F,H,B,q,Y,u,X,r,C,O);
                        end;
                    else
                        H,C,T,O,B=Q:QT(Y,X,L,r,T,C,u,m,q,B,O,H,F);
                    end;elseif H<=223 then
                    if H<=215 then
                        if H<=211 then
                            H,C,Y,F=Q:NT(u,r,q,L,O,T,B,C,X,Y,H,F);
                        else
                            H,C,T,O=Q:gT(Y,H,F,L,r,C,X,T,O,B);
                        end;elseif H<=219 then
                        if H<=217 then
                            H,C,T,r=Q:ET(O,r,C,T,X,H);
                        else
                            H,O,Y=Q:CT(X,L,Y,T,d,B,H,O);
                        end;
                    else
                        H,d,C,T,r,O,X,B,L,Y=Q:ZT(a,T,r,L,H,P,d,X,Z,O,B,Y,C);
                    end;elseif H<=230 then
                    if H<=226 then
                        H,d,C,r,X,B,L,Y,F,u,q=Q:IT(u,Y,O,X,L,C,d,B,T,m,H,q,r,F);
                    else
                        H,T,r,X,B=Q:PT(X,B,H,r,O,T);
                    end;elseif H<=234 then
                    H,C,T,r,X,B,L,Y,F,u=Q:dT(L,C,B,Y,u,r,F,H,X,T,O);
                else
                    H,C,T,L=Q:MT(T,C,L,X,r,H,O,B);
                end;
            end;
        end};
        a[2][7]=R;
        local J=a[1];
        return 86,a[2],J,R,U,h,E,_;
    else
        local _,R=U-92829,Q[28](x,h);
        local Q,J=R<128 and 55 or 73,a[1];
        return Q,a[2],J,w,_,h,9,R;
    end;
end,[20]=buffer.writei16,[54]=coroutine.wrap,us=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if s<=7 then
        local c=Q[28](h,k+1);
        return not(128>c)and 69 or 54,b,k,c;elseif s<=8 then
        a(U,w,(Q[22](J,R(x,b+w),h)));
        local a=11;
        Q[73](U,a,(Q[22]((E+J*_)%256,h,(Q[28](x,a+b)))));
        return 15,Q[92](Q[87](U,k),Q[87](U,4),(Q[87](U,8))),k,E;
    else
        local a=Q[28](x,h+1);
        return not not(a>=128)and 123 or 92,b,a,E;
    end;
end,[52]=buffer.writestring,Vs=function(Q,a,_,R,J,x,w,E,h,U,k)
    if R<=70 then
        local R,s,b,c=Q[28](x,3+_),(U-128)*16384,(J-128)*2097152,a-128;
        local A,p=128*(R%128),2097152*(R-R%128);
        R=A+b+(c+(p+s));
        return 223,4+_,R,h;
    else
        Q[73](a,h,(Q[22](E,Q[28](w,h+k),_)));
        local R,h=10,(x*E+J)%256;
        Q[73](a,R,(Q[22](Q[28](w,k+R),h,_)));
        R=11;
        local E=(h*x+J)%256;
        Q[73](a,R,(Q[22](E,Q[28](w,R+k),_)));
        return 153,_,U,E;
    end;
end,pW=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if s<=160 then
        if s<=158 then
            local c=x-128;
            local A,p,S=h*128+c,J+2,R[1];
            return 253,U,R[2],S,b,k,p,_,a,A,h,w;elseif s<=159 then
            local c,A=128*(h-128),w-128;
            local p,S,W=E*16384+c+A,J+3,R[1];
            return 193,U,R[2],W,b,k,S,_,a,x,p,w;
        else
            local E=Q[28](a,2+J);
            local c,A=not not(128<=E)and 220 or 189,R[1];
            return c,U,R[2],A,b,k,J,_,a,x,h,E;
        end;elseif s<=161 then
        local E,c,A,p=(b+198)%256,Q[1](k),k-1,1+0;
        local Q=0-p;
        local S,W={nil,A+0,Q,U,p},R[1];
        return 236,S,R[2],W,E,198,45,79,c,x,h,w;elseif s<=162 then
        local Q,E=U[1],R[1];
        return 292,Q,R[2],E,b,k,J,_,a,x,h,w;
    else
        local Q,E=1+J,R[1];
        return 276,U,R[2],E,b,k,Q,_,a,x,h,w;
    end;
end,[73]=buffer.writeu8,Ns=function(Q,a,_,R,J,x,w,E,h,U)
    if E<=33 then
        if E<=32 then
            local k,s,b,c=Q[28](a,3+w),16384*(x-128),2097152*(h-128),R-128;
            local A=128*(k%128);
            local p=s+(k-k%128)*2097152+(c+A+b);
            return 18,U,w+4,p,a,h,R;
        else
            local k,s=(h-128)*128,R-128;
            local b=k+(_*16384+s);
            return 162,U,w,x,3+a,b,R;
        end;elseif E<=34 then
        local E=(R+h*U)%256;
        Q[73](_,J,(Q[22](Q[28](a,J+w),E,x)));
        return 218,E,w,x,a,h,R;
    else
        local _=Q[28](h,w+2);
        return not not(_>=128)and 204 or 60,U,w,x,a,h,_;
    end;
end,Bs=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c,A)
    if a<=18 then
        if a<=17 then
            return 75,h,1+w,_,J,k,U;
        else
            local p,S,W,v=(w+106)%256,Q[1](_),_-1,1+0;
            return 218,{v,0-v,nil,W+0,h},p,106,45,79,S;
        end;elseif a<=19 then
        A(U,b,(Q[22](R(s,E),x,c)));
        local a,R=1,(c*J+k)%256;
        Q[73](U,a,(Q[22](Q[28](s,w+a),R,x)));
        return 15,h,Q[46](U,_),_,J,k,U;
    else
        local a=Q[28](J,2+x);
        if not(a<128)then
            return 194,h,w,_,J,k,a;
        else
            return 0,h,w,_,a,k,U;
        end;
    end;
end,[26]=function(Q,a,_,R,R)
    local R,J,x;
    local w,E,h,U,k,s,b,c,A,p,S,W,v,D,I,z,f,o,N,i,H,d,Z,P,C,T,r,O,X,B,L,Y,F,u,q,m,M,e,V,n,t,y=Q[57],Q[115],Q[109],Q[67],Q[125],Q[70],Q[22],Q[56],Q[76],Q.H,Q[54],Q.Ks,Q[16],Q.cs,Q.bW,Q[8],Q[68],Q[60],Q[29],Q[28],Q[73],Q[83],Q.ms,2;
    while true do
        if P<=0 then
            C=_[y];
            T=_[_[V]];
            r=_[_[u]];
            O=_[_[n]];
            X=_[_[q]];
            B=_[_[M]];
            L=_[_[m]];
            Y=_[_[e]];
            F=_[_[t]];
            P,u=1,function(...)
                local l,g;
                local G,K,j=B;
                local B,QZ=x,w(F);
                local w;
                local F,aZ,_Z,RZ,JZ,xZ,wZ,EZ,hZ,UZ,kZ,sZ,bZ,cZ,AZ,pZ,SZ,WZ,vZ,DZ=E(),A,v,U,k,s,b,c,p,S,W,D,I,z,f,o,N,i,H,d;
                local E,U,k,s,b=h(function(...)
                    local h,c,A,p,S,W,v,D;
                    if B==12 then
                        while true do
                            local I=Y[G];
                            if I>=61 then
                                if I>=92 then
                                    if I>=107 then
                                        if I<115 then
                                            if I>=111 then
                                                if I<113 then
                                                    if I==112 then
                                                        QZ[X[G]]=QZ[L[G]]*QZ[R[G]];
                                                    else
                                                        c,W,A=R[G],X[G],L[G];
                                                        D=A<16384 and 7 or(A<2097152 and 14 or 21);
                                                        S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                                        local z,f,o,N=X,G,Q:Hs(W),Q:Hs(D);
                                                        z[f]=Q:Hs(wZ(o,94)+Q:rs(914321164,4294967295)+(Q:rs(3380646132,N)+Q:rs(3380646132,(EZ(N)))));
                                                        N,o,f,z=L,G,G,Q:Hs(S);
                                                        local i=Q:Hs(f);
                                                        N[o]=Q:Hs(wZ(z,3)+Q:rs(1151879575,4294967295)+(Q:rs(3143087721,i)+Q:rs(3143087721,(EZ(i)))));
                                                        N,o,i,z=R,G,Q:Hs(c),Q:Hs(A);
                                                        N[o]=Q:Hs(wZ(i,50)+Q:rs(1567292957,4294967295)+(Q:rs(2727674339,z)+Q:rs(2727674339,(EZ(z)))));
                                                        i,z,f=Y,G,Q:Hs(p);
                                                        i[z]=Q:Hs(wZ(f,39)+Q:rs(1258940990,4294967295)+(Q:rs(3036026306,f)+Q:rs(3036026306,(EZ(f)))));
                                                        G-=1;
                                                    end;elseif I~=114 then
                                                    local z,f=QZ[R[G]],r[G];
                                                    if z<f then
                                                        G=L[G];
                                                    end;
                                                else
                                                    QZ[R[G]]=QZ[L[G]]();
                                                end;elseif I>=109 then
                                                if I~=110 then
                                                    QZ[R[G]]=QZ[L[G]][r[G]];
                                                else
                                                    QZ[X[G]]=QZ[R[G]](O[G]);
                                                end;elseif I~=108 then
                                                QZ[L[G]]=QZ[X[G]]==R[G];
                                            else
                                                QZ[R[G]]=a[L[G]];
                                            end;elseif I>=119 then
                                            if I<121 then
                                                if I==120 then
                                                    QZ[X[G]](aZ(QZ[R[G]],1,QZ[R[G]][hZ]));
                                                else
                                                    QZ[L[G]](QZ[R[G]],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                                end;elseif I~=122 then
                                                QZ[R[G]]();
                                            else
                                                c=a[R[G]];
                                                c[7][c[6]]=QZ[L[G]];
                                            end;elseif I<117 then
                                            if I==116 then
                                                QZ[R[G]]=QZ[L[G]](QZ[X[G]]);
                                            else
                                                QZ[R[G]](O[G]);
                                            end;elseif I==118 then
                                            QZ[X[G]]=not QZ[L[G]];
                                        else
                                            l={[8]=g,[9]=w,[6]=l,[5]=j};
                                            c,W=X[G],UZ(kZ);
                                            W(Q,QZ[c],QZ[c+1],QZ[c+2]);
                                            w=W;
                                            G=L[G];
                                        end;elseif I<99 then
                                        if I>=95 then
                                            if I<97 then
                                                if I~=96 then
                                                    QZ[X[G]]=C[G]..QZ[L[G]];
                                                else
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return sZ,bZ,cZ(r[G]);
                                                end;elseif I~=98 then
                                                local z,f=QZ[X[G]],C[G];
                                                if z~=f then
                                                    G=L[G];
                                                end;
                                            else
                                                QZ[X[G]]=#QZ[L[G]];
                                            end;elseif I<93 then
                                            c,W,A=X[G],{...},R[G];
                                            AZ(W,1,c-1,A,QZ);
                                            QZ[A+c-1]=cZ(pZ(c,...));elseif I~=94 then
                                            a[R[G]][r[G]]=O[G];
                                        else
                                            c,W,A,D=X[G],w();
                                            if W then
                                                QZ[c+1]=A;
                                                QZ[c+2]=D;
                                                G=L[G];
                                            end;
                                        end;elseif I<103 then
                                        if I>=101 then
                                            if I~=102 then
                                                local z=X[G];
                                                QZ[z],QZ[L[G]]=QZ[R[G]]();
                                            else
                                                QZ[X[G]][QZ[L[G]]]=QZ[R[G]];
                                            end;elseif I==100 then
                                            c,W,A=X[G],R[G],L[G];
                                            D=W<2097152 and 7 or 14;
                                            S,p=JZ(W,RZ(1,D)-1),xZ(W,D);
                                            local z,f,o,N=X,G,Q:Hs(c),Q:Hs(S);
                                            z[f]=Q:Hs(wZ(o,81)+Q:rs(1694665708,4294967295)+(Q:rs(2600301588,N)+Q:rs(2600301588,(EZ(N)))));
                                            z,o,f=L,G,Q:Hs(A);
                                            z[o]=Q:Hs(Q:rs(3134206048,f)+Q:rs(3134206048,11)+(Q:rs(2321522496,(JZ(f,11)))+Q:rs(1160761249,(wZ(f,11)))));
                                            N,o,z,f=R,G,G,Q:Hs(S);
                                            local i=Q:Hs(z);
                                            N[o]=Q:Hs(wZ(f,60)+Q:rs(2357048022,4294967295)+(Q:rs(1937919274,i)+Q:rs(1937919274,(EZ(i)))));
                                            o,i,N,f=Y,G,Q:Hs(p),Q:Hs(S);
                                            o[i]=Q:Hs(wZ(N,59)+Q:rs(851175796,4294967295)+(Q:rs(3443791500,f)+Q:rs(3443791500,(EZ(f)))));
                                            G-=1;
                                        else
                                            QZ[X[G]]=a[R[G]][L[G]];
                                        end;elseif I>=105 then
                                        if I~=106 then
                                            c=a[L[G]];
                                            c[7][c[6]][C[G]]=X[G];
                                        else
                                            QZ[X[G]]=QZ[L[G]]*C[G];
                                        end;elseif I==104 then
                                        c,W,A=L[G],R[G],X[G];
                                        D,S=QZ[c],c+W;
                                        p=QZ[S];
                                        AZ(QZ,c+1,S-1,A+1,D);
                                        AZ(p,1,p[hZ],A+W,D);
                                    else
                                        c,W,A=R[G],X[G],L[G];
                                        D,S=c+A-1,c+W;
                                        p=QZ[S];
                                        h=p[hZ];
                                        v=W+h-1;
                                        p.n=v;
                                        AZ(p,1,h,W,p);
                                        AZ(QZ,c+1,S-1,1,p);
                                        h=cZ(QZ[c](aZ(p,1,p[hZ])));
                                        AZ(h,1,A,c,QZ);
                                    end;elseif I<76 then
                                    if I>=68 then
                                        if I>=72 then
                                            if I>=74 then
                                                if I==75 then
                                                    QZ[L[G]]=-QZ[X[G]];
                                                else
                                                    c,W=R[G],QZ[L[G]];
                                                    QZ[c+1]=W;
                                                    QZ[c]=W[r[G]];
                                                end;elseif I~=73 then
                                                QZ[L[G]]=QZ[X[G]]>=R[G];
                                            else
                                                QZ[X[G]]=QZ[L[G]][QZ[R[G]]];
                                            end;elseif I>=70 then
                                            if I==71 then
                                                QZ[X[G]]=cZ(QZ[L[G]]());
                                            else
                                                QZ[X[G]]=cZ(QZ[R[G]](QZ[L[G]]));
                                            end;elseif I==69 then
                                            QZ[X[G]]=QZ[L[G]]..C[G];
                                        else
                                            QZ[L[G]]=QZ[R[G]]<X[G];
                                        end;elseif I<64 then
                                        if I>=62 then
                                            if I==63 then
                                                c=a[R[G]];
                                                QZ[L[G]]=c[7][c[6]];
                                            else
                                                c,W,A=X[G],R[G],L[G];
                                                D=c+W;
                                                S=QZ[D];
                                                p=S[hZ];
                                                h=W+p-1;
                                                S.n=h;
                                                AZ(S,1,p,W,S);
                                                AZ(QZ,c+1,D-1,1,S);
                                                QZ[c]=cZ(QZ[c](aZ(S,1,S[hZ])));
                                            end;
                                        else
                                            c=R[G]+1;
                                            for z=1,X[G],1 do
                                                W=JZ(wZ(L[G],z),127);
                                                X[c]=wZ(X[c],W);
                                                L[c]=wZ(L[c],W);
                                                R[c]=wZ(R[c],W);
                                                Y[c]=wZ(Y[c],W);
                                                c+=1;
                                            end;
                                            Y[G]=86;
                                        end;elseif I>=66 then
                                        if I~=67 then
                                            local z,f=QZ[X[G]],L[G];
                                            if z~=f then
                                                G=R[G];
                                            end;
                                        else
                                            local z=K;
                                            if z then
                                                for f in _Z,z,nil do
                                                    if z then
                                                        local o=z[f];
                                                        if o then
                                                            o[7]=o;
                                                            o[3]=QZ[f];
                                                            o[6]=3;
                                                            z[f]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return bZ,bZ,X[G],cZ(QZ[L[G]]);
                                        end;elseif I~=65 then
                                        QZ[R[G]]=a[X[G]][O[G]];
                                    else
                                        c=C[G];
                                        local z,f,o=O[G],a,K;
                                        local N=z and#z/2 or 0;
                                        local i,H=N>0 and{};
                                        if i then
                                            H=o;
                                            for d=1,N,1 do
                                                local N=(d-1)*2;
                                                local pZ,IZ=z[N+2],z[N+1];
                                                if pZ==0 then
                                                    H=if not H then{}else H;
                                                    local z,N=H[IZ];
                                                    if not z then
                                                        z={[7]=QZ,[6]=IZ};
                                                        H[IZ]=z;
                                                        N=z;
                                                    else
                                                        N=z;
                                                    end;
                                                    i[d]=N;elseif pZ==1 then
                                                    i[d]=QZ[IZ];elseif pZ==3 then
                                                    i[d]={[6]=IZ,[7]=QZ};elseif pZ==2 then
                                                    i[d]=f[IZ];
                                                end;
                                            end;
                                        else
                                            H=o;
                                        end;
                                        K=H;
                                        A=Q[c[c[3]]](Q,i,c,nil,nil);
                                        SZ(A,F);
                                        QZ[X[G]]=A;
                                        W=i;
                                    end;elseif I>=84 then
                                    if I<88 then
                                        if I<86 then
                                            if I==85 then
                                                QZ[L[G]]=QZ[X[G]]>R[G];
                                            else
                                                QZ[X[G]](O[G],QZ[R[G]]);
                                            end;elseif not(I~=87)then
                                            QZ[R[G]]=QZ[L[G]]/QZ[X[G]];
                                        end;elseif I>=90 then
                                        if I~=91 then
                                            QZ[R[G]]=QZ[X[G]]<=L[G];
                                        else
                                            c,W,A=R[G],L[G],X[G];
                                            D=c+W;
                                            QZ[c]=cZ(QZ[c](aZ(QZ,c+1,D)));
                                        end;elseif I==89 then
                                        c=a[L[G]];
                                        QZ[X[G]]=c[7][c[6]][QZ[R[G]]];
                                    else
                                        local z,f=QZ[X[G]],QZ[R[G]];
                                        if z<=f then
                                            G=L[G];
                                        end;
                                    end;elseif I>=80 then
                                    if I<82 then
                                        if I==81 then
                                            QZ[L[G]]=QZ[X[G]]+C[G];
                                        else
                                            G=QZ[X[G]];
                                        end;elseif I==83 then
                                        QZ[R[G]][O[G]]=QZ[X[G]];
                                    else
                                        QZ[L[G]](r[G],aZ(QZ[R[G]],1,QZ[R[G]][hZ]));
                                    end;elseif I<78 then
                                    if I==77 then
                                        c=a[R[G]];
                                        c[7][c[6]]=O[G];
                                    else
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return sZ,bZ,cZ(QZ[R[G]]);
                                    end;elseif I==79 then
                                    QZ[X[G]]=F[C[G]];
                                else
                                    QZ[R[G]]=L[G]-QZ[X[G]];
                                end;elseif I<30 then
                                if I<15 then
                                    if I<7 then
                                        if I>=3 then
                                            if I>=5 then
                                                if I==6 then
                                                    B=X[G];
                                                    G=L[G]+1;
                                                    break;
                                                else
                                                    local z,f=R[G],QZ[X[G]];
                                                    if z<f then
                                                        G=L[G];
                                                    end;
                                                end;elseif I~=4 then
                                                local z,f=K,R[G];
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            else
                                                QZ[L[G]]=X[G];
                                            end;elseif I<1 then
                                            w=l[9];
                                            g=l[8];
                                            j=l[5];
                                            l=l[6];elseif I==2 then
                                            QZ[L[G]]=QZ[R[G]](aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                        else
                                            c=a[L[G]];
                                            c[7][c[6]][C[G]]=QZ[X[G]];
                                        end;elseif I>=11 then
                                        if I<13 then
                                            if I~=12 then
                                                QZ[L[G]]=QZ[X[G]]~=QZ[R[G]];
                                            else
                                                local z,f=QZ[L[G]],QZ[R[G]];
                                                if z~=f then
                                                    G=X[G];
                                                end;
                                            end;elseif I==14 then
                                            local z,f,o=_,L[G],R[G];
                                            local N=z[z[1]];
                                            z=N[6];
                                            local i=wZ(z[f],376724272);
                                            z[f]=i;
                                            f,z=N[5],i+1;
                                            i=WZ(f,z);
                                            local H,d;
                                            if i<128 then
                                                H,d=i,z+1;
                                            else
                                                N=WZ(f,z+1);
                                                if N<128 then
                                                    H,d=i-128+N*128,z+2;
                                                else
                                                    local pZ=WZ(f,z+2);
                                                    if pZ<128 then
                                                        H,d=(i-128)*128+(N-128)+pZ*16384,z+3;
                                                    else
                                                        local IZ=WZ(f,z+3);
                                                        H,d=(i-128)*16384+(N-128)*2097152+(pZ-128)+IZ%128*128+(IZ-IZ%128)*2097152,z+4;
                                                    end;
                                                end;
                                            end;
                                            for z=d,d+H-1,1 do
                                                vZ(f,z,(wZ(WZ(f,z),o)));
                                            end;
                                            L[G],R[G],X[G],Y[G]=17,0,205,86;
                                        else
                                            c,W={...},X[G];
                                            AZ(c,1,L[G],W,QZ);
                                        end;elseif I<9 then
                                        if I==8 then
                                            QZ[R[G]]=QZ[X[G]]==O[G];
                                        else
                                            local z=K;
                                            if z then
                                                for f in _Z,z,nil do
                                                    if z then
                                                        local o=z[f];
                                                        if o then
                                                            o[7]=o;
                                                            o[3]=QZ[f];
                                                            o[6]=3;
                                                            z[f]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return bZ,bZ,L[G],cZ(QZ[X[G]],C[G]);
                                        end;elseif I==10 then
                                        QZ[L[G]]={};
                                    else
                                        QZ[L[G]]=QZ[X[G]];
                                    end;elseif I<22 then
                                    if I>=18 then
                                        if I<20 then
                                            if I~=19 then
                                                QZ[X[G]]=QZ[L[G]]>=QZ[R[G]];
                                            else
                                                QZ[R[G]]=QZ[X[G]]+QZ[L[G]];
                                            end;elseif I==21 then
                                            QZ[L[G]]=QZ[X[G]]+R[G];
                                        else
                                            l={[8]=g,[9]=w,[6]=l,[5]=j};
                                            c=R[G];
                                            j=QZ[c+2]+0;
                                            g=QZ[c+1]+0;
                                            w=QZ[c]-j;
                                            G=X[G];
                                        end;elseif I<16 then
                                        QZ[R[G]]=QZ[L[G]]<QZ[X[G]];elseif I~=17 then
                                        QZ[L[G]]=r[G];
                                    else
                                        c=a[X[G]];
                                        QZ[L[G]]=c[7][c[6]][C[G]];
                                    end;elseif I<26 then
                                    if I<24 then
                                        if I~=23 then
                                            QZ[L[G]]=QZ[X[G]]%R[G];
                                        else
                                            QZ[L[G]]=QZ[X[G]]==QZ[R[G]];
                                        end;elseif I==25 then
                                        QZ[L[G]](r[G],C[G]);
                                    else
                                        QZ[L[G]]=QZ[X[G]][R[G]];
                                    end;elseif I<28 then
                                    if I~=27 then
                                        QZ[L[G]]=a[R[G]][QZ[X[G]]];
                                    else
                                        a[X[G]][QZ[L[G]]]=QZ[R[G]];
                                    end;elseif I==29 then
                                    local z=K;
                                    if z then
                                        for f in _Z,z,nil do
                                            if z then
                                                local o=z[f];
                                                if o then
                                                    o[7]=o;
                                                    o[3]=QZ[f];
                                                    o[6]=3;
                                                    z[f]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return false,false;
                                else
                                    QZ[L[G]]=QZ[R[G]]%QZ[X[G]];
                                end;elseif I<45 then
                                if I<37 then
                                    if I>=33 then
                                        if I>=35 then
                                            if I~=36 then
                                                c=X[G];
                                                A=c+L[G];
                                                local z=K;
                                                if z then
                                                    for f in _Z,z,nil do
                                                        if z then
                                                            local o=z[f];
                                                            if o then
                                                                o[7]=o;
                                                                o[3]=QZ[f];
                                                                o[6]=3;
                                                                z[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return bZ,sZ,c,A;
                                            else
                                                c,W,A=L[G],R[G],X[G];
                                                D,S,p=c+A-1,c+W,cZ(QZ[c](aZ(QZ,c+1,c+W)));
                                                AZ(p,1,A,c,QZ);
                                            end;elseif I~=34 then
                                            c=a[X[G]];
                                            c[7][c[6]][O[G]]=C[G];
                                        else
                                            QZ[L[G]]=QZ[R[G]]>QZ[X[G]];
                                        end;elseif I>=31 then
                                        if I~=32 then
                                            QZ[X[G]]=QZ[R[G]]/L[G];
                                        else
                                            QZ[L[G]]=QZ[R[G]]-QZ[X[G]];
                                        end;
                                    else
                                        QZ[L[G]]=R[G]/QZ[X[G]];
                                    end;elseif I<41 then
                                    if I>=39 then
                                        if I~=40 then
                                            c,W,A=R[G],L[G],X[G];
                                            D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                            S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                            local z,f,o=X,G,Q:Hs(A);
                                            z[f]=Q:Hs(wZ(o,113)+Q:rs(420400706,4294967295)+(Q:rs(3874566590,o)+Q:rs(3874566590,(EZ(o)))));
                                            L[G]=Q:Hs(wZ(Q:Hs(W),79)+Q:rs(70102388,4294967295)+(Q:rs(4224864908,79)+Q:rs(4224864908,(EZ(79)))));
                                            local z,f,N,i=R,G,G,Q:Hs(S);
                                            o=Q:Hs(N);
                                            z[f]=Q:Hs(wZ(i,81)+Q:rs(889221525,4294967295)+(Q:rs(3405745771,o)+Q:rs(3405745771,(EZ(o)))));
                                            i,f,N,o=Y,G,Q:Hs(p),Q:Hs(D);
                                            i[f]=Q:Hs(wZ(N,82)+Q:rs(256251843,4294967295)+(Q:rs(4038715453,o)+Q:rs(4038715453,(EZ(o)))));
                                            G-=1;
                                        else
                                            local z,f=L[G],QZ[X[G]];
                                            if z<=f then
                                                G=R[G];
                                            end;
                                        end;elseif I==38 then
                                        QZ[X[G]][O[G]]=R[G];
                                    else
                                        QZ[X[G]](QZ[L[G]]);
                                    end;elseif I<43 then
                                    if I~=42 then
                                        QZ[X[G]](QZ[R[G]],O[G]);
                                    else
                                        QZ[X[G]]=QZ[R[G]]^O[G];
                                    end;elseif I==44 then
                                    local z,f=QZ[R[G]],QZ[L[G]];
                                    if z==f then
                                        G=X[G];
                                    end;
                                else
                                    c,W,A=L[G],R[G],X[G];
                                    D=QZ[c];
                                    AZ(QZ,c+1,c+W,A+1,D);
                                end;elseif I>=53 then
                                if I>=57 then
                                    if I<59 then
                                        if I==58 then
                                            G=if QZ[L[G]]then R[G]else X[G];
                                        else
                                            c,W,A=L[G],X[G],R[G];
                                            D=W<2097152 and 7 or 14;
                                            S,p=JZ(W,RZ(1,D)-1),xZ(W,D);
                                            local z,f,o=X,G,Q:Hs(S);
                                            z[f]=Q:Hs(Q:rs(3324225657,o)+Q:rs(3324225657,121)+(Q:rs(1941483278,(JZ(o,121)))+Q:rs(970741640,(wZ(o,121)))));
                                            local N,i,H,d=L,G,Q:Hs(c),Q:Hs(p);
                                            N[i]=Q:Hs(wZ(H,55)+Q:rs(646737045,4294967295)+(Q:rs(3648230251,d)+Q:rs(3648230251,(EZ(d)))));
                                            N,i,z,d=R,G,Q:Hs(A),Q:Hs(p);
                                            N[i]=Q:Hs(wZ(z,2)+Q:rs(535252516,4294967295)+(Q:rs(3759714780,d)+Q:rs(3759714780,(EZ(d)))));
                                            N,o,d,f=Y,G,Q:Hs(p),Q:Hs(A);
                                            N[o]=Q:Hs(wZ(d,101)+Q:rs(551326324,4294967295)+(Q:rs(3743640972,f)+Q:rs(3743640972,(EZ(f)))));
                                            G-=1;
                                        end;elseif I==60 then
                                        c,W,A=X[G],L[G],R[G];
                                        D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                        S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                        local z,f,o=X,G,Q:Hs(S);
                                        z[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,o)+(Q:rs(2147483648,101)+Q:rs(2147483647,(EZ((wZ(o,101)))))));
                                        local z,N,i,H=L,G,Q:Hs(W),Q:Hs(A);
                                        z[N]=Q:Hs(wZ(i,42)+Q:rs(838271704,4294967295)+(Q:rs(3456695592,H)+Q:rs(3456695592,(EZ(H)))));
                                        f,i,H=R,G,Q:Hs(A);
                                        f[i]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,H)+(Q:rs(2147483648,47)+Q:rs(2147483647,(EZ((wZ(H,47)))))));
                                        N,i,o,H=Y,G,Q:Hs(p),Q:Hs(S);
                                        N[i]=Q:Hs(wZ(o,116)+Q:rs(2659405393,4294967295)+(Q:rs(1635561903,H)+Q:rs(1635561903,(EZ(H)))));
                                        G-=1;
                                    else
                                        c=R[G];
                                        W,A,D=QZ[c],QZ[c+1],QZ[c+2];
                                        QZ[c]=W(A,D);
                                    end;elseif I>=55 then
                                    if I==56 then
                                        QZ[R[G]]=QZ[X[G]]*L[G];
                                    else
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return bZ,bZ,X[G],cZ();
                                    end;elseif I==54 then
                                    local z,f=QZ[X[G]],C[G];
                                    if z==f then
                                        G=L[G];
                                    end;
                                else
                                    QZ[L[G]]=cZ(QZ[R[G]](aZ(QZ[X[G]],1,QZ[X[G]][hZ])));
                                end;elseif I<49 then
                                if I>=47 then
                                    if I~=48 then
                                        a[X[G]][O[G]]=QZ[R[G]];
                                    else
                                        QZ[X[G]][QZ[R[G]]]=O[G];
                                    end;elseif I==46 then
                                    c,W,A=X[G],R[G],L[G];
                                    D=A<2097152 and 7 or 14;
                                    S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                    local z,f,o,N=X,G,Q:Hs(c),Q:Hs(D);
                                    z[f]=Q:Hs(wZ(o,60)+Q:rs(1056669376,4294967295)+(Q:rs(3238297920,N)+Q:rs(3238297920,(EZ(N)))));
                                    L[G]=Q:Hs(wZ(Q:Hs(S),107)+Q:rs(256326967,4294967295)+(Q:rs(4038640329,107)+Q:rs(4038640329,(EZ(107)))));
                                    f,o,z=R,G,Q:Hs(W);
                                    f[o]=Q:Hs(Q:rs(1496061333,z)+87+(Q:rs(4294967294,(JZ(87,z)))+(Q:rs(2798905964,4294967295)+Q:rs(1496061332,(EZ(z))))));
                                    N,f,o,z=Y,G,G,Q:Hs(p);
                                    local i=Q:Hs(o);
                                    N[f]=Q:Hs(wZ(z,8)+Q:rs(1489196782,4294967295)+(Q:rs(2805770514,i)+Q:rs(2805770514,(EZ(i)))));
                                    G-=1;
                                else
                                    QZ[L[G]]=QZ[R[G]]~=r[G];
                                end;elseif I>=51 then
                                if I==52 then
                                    G=X[G];
                                else
                                    QZ[R[G]](QZ[L[G]],QZ[X[G]]);
                                end;elseif I~=50 then
                                QZ[X[G]][O[G]]=C[G];
                            else
                                local I,z=QZ[X[G]],L[G];
                                if I<=z then
                                    G=R[G];
                                end;
                            end;
                            G+=1;
                        end;
                    end;
                    if B==154 then
                        while true do
                            local I=R[G];
                            if I<60 then
                                if I>=30 then
                                    if I>=45 then
                                        if I>=52 then
                                            if I>=56 then
                                                if I>=58 then
                                                    if I~=59 then
                                                        QZ[L[G]]=cZ(QZ[X[G]](aZ(QZ[Y[G]],1,QZ[Y[G]][hZ])));
                                                    else
                                                        QZ[L[G]](QZ[Y[G]],QZ[X[G]]);
                                                    end;elseif I==57 then
                                                    QZ[X[G]]=QZ[Y[G]]-O[G];
                                                else
                                                    QZ[X[G]]=QZ[Y[G]]==O[G];
                                                end;elseif I<54 then
                                                if I==53 then
                                                    B=Y[G];
                                                    G=L[G]+1;
                                                    break;
                                                else
                                                    QZ[L[G]]=QZ[X[G]]==Y[G];
                                                end;elseif I==55 then
                                                c,W,A=L[G],Y[G],X[G];
                                                D=W<2097152 and 7 or 14;
                                                S,p=JZ(W,RZ(1,D)-1),xZ(W,D);
                                                local z,f,o,N=L,G,Q:Hs(c),Q:Hs(D);
                                                z[f]=Q:Hs(wZ(o,78)+Q:rs(814808057,4294967295)+(Q:rs(3480159239,N)+Q:rs(3480159239,(EZ(N)))));
                                                z,f,o,N=X,G,Q:Hs(A),Q:Hs(W);
                                                z[f]=Q:Hs(wZ(o,23)+Q:rs(768625056,4294967295)+(Q:rs(3526342240,N)+Q:rs(3526342240,(EZ(N)))));
                                                o,f,N=Y,G,Q:Hs(S);
                                                o[f]=Q:Hs(Q:rs(1188055330,N)+Q:rs(1188055330,72)+(Q:rs(1918856636,(JZ(N,72)))+Q:rs(3106911967,(wZ(N,72)))));
                                                R[G]=Q:Hs(wZ(Q:Hs(p),45)+Q:rs(3156485167,4294967295)+(Q:rs(1138482129,45)+Q:rs(1138482129,(EZ(45)))));
                                                G-=1;
                                            else
                                                c=Y[G]+1;
                                                for z=1,L[G],1 do
                                                    W=JZ(wZ(X[G],z),127);
                                                    L[c]=wZ(L[c],W);
                                                    X[c]=wZ(X[c],W);
                                                    Y[c]=wZ(Y[c],W);
                                                    R[c]=wZ(R[c],W);
                                                    c+=1;
                                                end;
                                                R[G]=103;
                                            end;elseif I>=48 then
                                            if I>=50 then
                                                if I~=51 then
                                                    QZ[X[G]]=QZ[L[G]]<=Y[G];
                                                else
                                                    G=if QZ[Y[G]]then X[G]else L[G];
                                                end;elseif I==49 then
                                                QZ[Y[G]]=QZ[X[G]]..QZ[L[G]];
                                            else
                                                c=a[Y[G]];
                                                c[7][c[6]]=QZ[X[G]];
                                            end;elseif I>=46 then
                                            if I~=47 then
                                                local z,f=Y[G],QZ[X[G]];
                                                if z<=f then
                                                    G=L[G];
                                                end;
                                            else
                                                QZ[X[G]](J[G]);
                                            end;
                                        else
                                            QZ[X[G]]=QZ[Y[G]]>=L[G];
                                        end;elseif I>=37 then
                                        if I>=41 then
                                            if I>=43 then
                                                if I~=44 then
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return bZ,bZ,Y[G],cZ(QZ[X[G]],O[G]);
                                                else
                                                    QZ[X[G]]=QZ[Y[G]](aZ(QZ[L[G]],1,QZ[L[G]][hZ]));
                                                end;elseif I==42 then
                                                QZ[L[G]](QZ[Y[G]]);
                                            else
                                                local z,f=K,L[G];
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                                f,z=K,L[G+1];
                                                if f then
                                                    local o=f[z];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[z];
                                                        o[6]=3;
                                                        f[z]=nil;
                                                    end;
                                                end;
                                                f,z=K,L[G+2];
                                                if f then
                                                    local o=f[z];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[z];
                                                        o[6]=3;
                                                        f[z]=nil;
                                                    end;
                                                end;
                                                z,f=K,L[G+3];
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                                G+=3;
                                            end;elseif I<39 then
                                            if I~=38 then
                                                QZ[Y[G]]=QZ[L[G]]();
                                            else
                                                QZ[X[G]]=QZ[Y[G]]%QZ[L[G]];
                                            end;elseif I~=40 then
                                            QZ[Y[G]]=a[L[G]];
                                        else
                                            c,W,A,D=L[G],w();
                                            if W then
                                                QZ[c+1]=A;
                                                QZ[c+2]=D;
                                                G=Y[G];
                                            end;
                                        end;elseif I>=33 then
                                        if I>=35 then
                                            if I==36 then
                                                QZ[Y[G]]=r[G]..QZ[L[G]];
                                            else
                                                local z=K;
                                                if z then
                                                    for f in _Z,z,nil do
                                                        if z then
                                                            local o=z[f];
                                                            if o then
                                                                o[7]=o;
                                                                o[3]=QZ[f];
                                                                o[6]=3;
                                                                z[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return bZ,bZ,L[G],QZ[Y[G]];
                                            end;elseif I~=34 then
                                            w=l[9];
                                            g=l[8];
                                            j=l[5];
                                            l=l[6];
                                        else
                                            QZ[Y[G]][O[G]]=X[G];
                                        end;elseif I<31 then
                                        local z,f,o=_,Y[G],L[G];
                                        local N=z[z[1]];
                                        z=N[6];
                                        local i=wZ(z[f],376724272);
                                        z[f]=i;
                                        z,f=N[5],i+1;
                                        i=WZ(z,f);
                                        local H,d;
                                        if i<128 then
                                            H,d=i,f+1;
                                        else
                                            N=WZ(z,f+1);
                                            if N<128 then
                                                H,d=i-128+N*128,f+2;
                                            else
                                                local pZ=WZ(z,f+2);
                                                if pZ<128 then
                                                    H,d=(i-128)*128+(N-128)+pZ*16384,f+3;
                                                else
                                                    local IZ=WZ(z,f+3);
                                                    H,d=(i-128)*16384+(N-128)*2097152+(pZ-128)+IZ%128*128+(IZ-IZ%128)*2097152,f+4;
                                                end;
                                            end;
                                        end;
                                        for f=d,d+H-1,1 do
                                            vZ(z,f,(wZ(WZ(z,f),o)));
                                        end;
                                        Y[G],L[G],X[G],R[G]=153,123,144,103;elseif I~=32 then
                                        local z,f=QZ[X[G]],O[G];
                                        if z==f then
                                            G=Y[G];
                                        end;
                                    else
                                        QZ[L[G]]=QZ[X[G]](QZ[Y[G]]);
                                    end;elseif I>=15 then
                                    if I>=22 then
                                        if I<26 then
                                            if I<24 then
                                                if I==23 then
                                                    QZ[X[G]](QZ[Y[G]],aZ(QZ[L[G]],1,QZ[L[G]][hZ]));
                                                else
                                                    QZ[L[G]]=QZ[X[G]]<QZ[Y[G]];
                                                end;elseif I==25 then
                                                QZ[X[G]]=L[G];
                                            else
                                                QZ[X[G]]=QZ[L[G]]+Y[G];
                                            end;elseif I>=28 then
                                            if I==29 then
                                                c,W,A=L[G],Y[G],X[G];
                                                D=QZ[c];
                                                AZ(QZ,c+1,c+W,A+1,D);
                                            else
                                                QZ[Y[G]]=QZ[L[G]]~=r[G];
                                            end;elseif I==27 then
                                            QZ[X[G]]=QZ[L[G]]..J[G];
                                        else
                                            QZ[X[G]]=QZ[Y[G]][QZ[L[G]]];
                                        end;elseif I>=18 then
                                        if I>=20 then
                                            if I==21 then
                                                c=a[Y[G]];
                                                QZ[X[G]]=c[7][c[6]][O[G]];
                                            else
                                                QZ[X[G]]=QZ[Y[G]]/L[G];
                                            end;elseif I==19 then
                                            local z,f=QZ[Y[G]],L[G];
                                            if z<=f then
                                                G=X[G];
                                            end;
                                        else
                                            w+=j;
                                            c=if j<=0 then w>=g else w<=g;
                                            if c then
                                                QZ[X[G]]=w;
                                                G=L[G];
                                            end;
                                        end;elseif I>=16 then
                                        if I~=17 then
                                            QZ[L[G]](aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                        else
                                            local z=X[G]<QZ[Y[G]];
                                            if not z then
                                                G=L[G];
                                            end;
                                        end;
                                    else
                                        a[X[G]][O[G]]=QZ[Y[G]];
                                    end;elseif I<7 then
                                    if I<3 then
                                        if I>=1 then
                                            if I~=2 then
                                                QZ[L[G]]=a[Y[G]][QZ[X[G]]];
                                            else
                                                QZ[X[G]]=a[L[G]][J[G]];
                                            end;
                                        else
                                            local z,f=QZ[X[G]],O[G];
                                            if z~=f then
                                                G=Y[G];
                                            end;
                                        end;elseif I<5 then
                                        if I~=4 then
                                            local z,f=QZ[X[G]],QZ[L[G]];
                                            if z<f then
                                                G=Y[G];
                                            end;
                                        else
                                            a[L[G]][r[G]]=J[G];
                                        end;elseif I~=6 then
                                        QZ[Y[G]][QZ[L[G]]]=QZ[X[G]];
                                    else
                                        QZ[X[G]]=QZ[L[G]];
                                    end;elseif I<11 then
                                    if I>=9 then
                                        if I==10 then
                                            c,W,A=Y[G],X[G],L[G];
                                            D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                            S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                            local z,f,o,N=L,G,Q:Hs(A),Q:Hs(W);
                                            z[f]=Q:Hs(wZ(o,37)+Q:rs(1536671924,4294967295)+(Q:rs(2758295372,N)+Q:rs(2758295372,(EZ(N)))));
                                            N,o,f=X,G,Q:Hs(W);
                                            N[o]=Q:Hs(Q:rs(4294967295,f)+Q:rs(824033188,9)+(Q:rs(2,(DZ(9,f)))+(Q:rs(3470934107,4294967295)+Q:rs(824033189,(EZ(9))))));
                                            o,N,f=Y,G,Q:Hs(S);
                                            o[N]=Q:Hs(Q:rs(4274613762,f)+Q:rs(4274613762,37)+(Q:rs(40707068,(JZ(37,f)))+Q:rs(20353535,(wZ(f,37)))));
                                            o,f,N,z=R,G,G,Q:Hs(p);
                                            local i=Q:Hs(N);
                                            o[f]=Q:Hs(wZ(z,6)+Q:rs(130164246,4294967295)+(Q:rs(4164803050,i)+Q:rs(4164803050,(EZ(i)))));
                                            G-=1;
                                        else
                                            G=X[G];
                                        end;elseif I~=8 then
                                        QZ[X[G]][O[G]]=J[G];
                                    else
                                        local z,f=QZ[L[G]],QZ[Y[G]];
                                        if z==f then
                                            G=X[G];
                                        end;
                                    end;elseif I>=13 then
                                    if I~=14 then
                                        c,W,A=Y[G],L[G],X[G];
                                        D,S=c+A-1,c+W;
                                        p=QZ[S];
                                        h=p[hZ];
                                        v=W+h-1;
                                        p[hZ]=v;
                                        AZ(p,1,h,W,p);
                                        AZ(QZ,c+1,S-1,1,p);
                                        S=cZ(QZ[c](aZ(p,1,p[hZ])));
                                        AZ(S,1,A,c,QZ);
                                    else
                                        QZ[Y[G]]=#QZ[X[G]];
                                    end;elseif I==12 then
                                    c,W,A=L[G],Y[G],X[G];
                                    D,S,p=c+A-1,c+W,cZ(QZ[c](aZ(QZ,c+1,c+W)));
                                    AZ(p,1,A,c,QZ);
                                else
                                    c,W,A=X[G],Y[G],L[G];
                                    D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                    S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                    local z,f,o,N=L,G,Q:Hs(A),Q:Hs(W);
                                    z[f]=Q:Hs(wZ(o,114)+Q:rs(1262903184,4294967295)+(Q:rs(3032064112,N)+Q:rs(3032064112,(EZ(N)))));
                                    o,f,z,N=X,G,Q:Hs(S),Q:Hs(D);
                                    o[f]=Q:Hs(wZ(z,75)+Q:rs(1122569991,4294967295)+(Q:rs(3172397305,N)+Q:rs(3172397305,(EZ(N)))));
                                    f,z,N=Y,G,Q:Hs(W);
                                    f[z]=Q:Hs(Q:rs(1415060822,N)+Q:rs(1415060822,60)+(Q:rs(1464845652,(JZ(60,N)))+Q:rs(2879906475,(wZ(N,60)))));
                                    o,f,z,N=R,G,Q:Hs(p),Q:Hs(D);
                                    o[f]=Q:Hs(wZ(z,69)+Q:rs(6524427,4294967295)+(Q:rs(4288442869,N)+Q:rs(4288442869,(EZ(N)))));
                                    G-=1;
                                end;elseif I>=90 then
                                if I<105 then
                                    if I>=97 then
                                        if I>=101 then
                                            if I<103 then
                                                if I~=102 then
                                                    local z,f=QZ[Y[G]],X[G];
                                                    if z==f then
                                                        G=L[G];
                                                    end;
                                                else
                                                    QZ[X[G]]=QZ[Y[G]]-QZ[L[G]];
                                                end;elseif not(I~=104)then
                                                c,W,A=L[G],X[G],Y[G];
                                                D=c<2097152 and 7 or 14;
                                                S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                                local z,f,o=L,G,Q:Hs(S);
                                                z[f]=Q:Hs(Q:rs(590595775,o)+Q:rs(590595775,56)+(Q:rs(3113775746,(DZ(o,56)))+Q:rs(590595776,(wZ(o,56)))));
                                                local N,i,H,d=X,G,G,Q:Hs(W);
                                                o=Q:Hs(H);
                                                N[i]=Q:Hs(wZ(d,43)+Q:rs(584617072,4294967295)+(Q:rs(3710350224,o)+Q:rs(3710350224,(EZ(o)))));
                                                z,d,i=Y,G,Q:Hs(A);
                                                z[d]=Q:Hs(Q:rs(3061143027,i)+Q:rs(3061143027,84)+(Q:rs(2467648538,(JZ(i,84)))+Q:rs(1233824270,(wZ(i,84)))));
                                                o,z,f,N=R,G,Q:Hs(p),Q:Hs(W);
                                                o[z]=Q:Hs(wZ(f,50)+Q:rs(2095794847,4294967295)+(Q:rs(2199172449,N)+Q:rs(2199172449,(EZ(N)))));
                                                G-=1;
                                            end;elseif I<99 then
                                            if I~=98 then
                                                local z=K;
                                                if z then
                                                    for f in _Z,z,nil do
                                                        if z then
                                                            local o=z[f];
                                                            if o then
                                                                o[7]=o;
                                                                o[3]=QZ[f];
                                                                o[6]=3;
                                                                z[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return sZ,true,cZ(r[G]);
                                            else
                                                c=a[X[G]];
                                                c[7][c[6]]=O[G];
                                            end;elseif I==100 then
                                            c,W,A=Y[G],X[G],L[G];
                                            D=A<16384 and 7 or(A<2097152 and 14 or 21);
                                            S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                            local z,f,o=L,G,Q:Hs(S);
                                            z[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,o)+(Q:rs(2147483648,125)+Q:rs(2147483647,(EZ((wZ(o,125)))))));
                                            local f,N,i,H=X,G,Q:Hs(W),Q:Hs(S);
                                            f[N]=Q:Hs(wZ(i,10)+Q:rs(5605970,4294967295)+(Q:rs(4289361326,H)+Q:rs(4289361326,(EZ(H)))));
                                            i,z,N,o=Y,G,Q:Hs(c),Q:Hs(D);
                                            i[z]=Q:Hs(wZ(N,91)+Q:rs(1496216597,4294967295)+(Q:rs(2798750699,o)+Q:rs(2798750699,(EZ(o)))));
                                            i,H,o,N=R,G,Q:Hs(p),Q:Hs(c);
                                            i[H]=Q:Hs(wZ(o,109)+Q:rs(2195196456,4294967295)+(Q:rs(2099770840,N)+Q:rs(2099770840,(EZ(N)))));
                                            G-=1;
                                        else
                                            local z=QZ[X[G]]<L[G];
                                            if not z then
                                                G=Y[G];
                                            end;
                                        end;elseif I<93 then
                                        if I>=91 then
                                            if I~=92 then
                                                QZ[L[G]]=QZ[X[G]]+J[G];
                                            else
                                                local z,f=QZ[X[G]],QZ[L[G]];
                                                if z~=f then
                                                    G=Y[G];
                                                end;
                                            end;
                                        else
                                            QZ[X[G]]=QZ[L[G]](J[G]);
                                        end;elseif I<95 then
                                        if I~=94 then
                                            QZ[X[G]]=QZ[L[G]]~=QZ[Y[G]];
                                        else
                                            c,W,A=L[G],Y[G],X[G];
                                            D=A<2097152 and 7 or 14;
                                            S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                            local z,f,o,N=L,G,Q:Hs(c),Q:Hs(S);
                                            z[f]=Q:Hs(Q:rs(400234528,4294967295)+Q:rs(4294967295,(EZ((wZ(o,81)))))+(Q:rs(3894732769,N)+Q:rs(3894732769,(EZ(N)))));
                                            o,N,f=X,G,Q:Hs(S);
                                            o[N]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,f)+(Q:rs(2147483648,35)+Q:rs(2147483647,(EZ((wZ(f,35)))))));
                                            N,o,f,z=Y,G,Q:Hs(W),Q:Hs(c);
                                            N[o]=Q:Hs(wZ(f,65)+Q:rs(456044248,4294967295)+(Q:rs(3838923048,z)+Q:rs(3838923048,(EZ(z)))));
                                            f,z,N,o=R,G,Q:Hs(p),Q:Hs(W);
                                            f[z]=Q:Hs(wZ(N,100)+Q:rs(2147483648,N)+(Q:rs(2147483648,o)+Q:rs(2147483648,(wZ(o,N)))));
                                            G-=1;
                                        end;elseif I~=96 then
                                        QZ[X[G]]=QZ[L[G]]>Y[G];
                                    else
                                        QZ[Y[G]]=cZ(QZ[L[G]]());
                                    end;elseif I<112 then
                                    if I<108 then
                                        if I<106 then
                                            local z,f=QZ[Y[G]],QZ[L[G]];
                                            if z<=f then
                                                G=X[G];
                                            end;elseif I==107 then
                                            QZ[Y[G]](QZ[L[G]],r[G]);
                                        else
                                            a[L[G]][QZ[Y[G]]]=r[G];
                                        end;elseif I>=110 then
                                        if I==111 then
                                            QZ[L[G]]=a[Y[G]][X[G]];
                                        else
                                            QZ[X[G]]=QZ[L[G]]<=QZ[Y[G]];
                                        end;elseif I==109 then
                                        QZ[Y[G]]=F[O[G]];
                                    else
                                        QZ[X[G]][QZ[Y[G]]]=O[G];
                                    end;elseif I<116 then
                                    if I<114 then
                                        if I~=113 then
                                            QZ[Y[G]]=QZ[X[G]]*O[G];
                                        else
                                            QZ[X[G]]=QZ[Y[G]][O[G]];
                                        end;elseif I~=115 then
                                        l={[8]=g,[9]=w,[6]=l,[5]=j};
                                        c,W=X[G],UZ(kZ);
                                        W(Q,QZ[c],QZ[c+1],QZ[c+2]);
                                        w=W;
                                        G=Y[G];
                                    else
                                        QZ[Y[G]]=QZ[X[G]]+QZ[L[G]];
                                    end;elseif I<118 then
                                    if I~=117 then
                                        l={[8]=g,[9]=w,[6]=l,[5]=j};
                                        c=Y[G];
                                        j=QZ[c+2]+0;
                                        g=QZ[c+1]+0;
                                        w=QZ[c]-j;
                                        G=L[G];
                                    else
                                        G=QZ[Y[G]];
                                    end;elseif I==119 then
                                    QZ[Y[G]]=r[G];
                                else
                                    QZ[L[G]]=QZ[Y[G]]*X[G];
                                end;elseif I>=75 then
                                if I>=82 then
                                    if I>=86 then
                                        if I<88 then
                                            if I~=87 then
                                                QZ[Y[G]]=QZ[X[G]]>O[G];
                                            else
                                                QZ[X[G]]={};
                                            end;elseif I~=89 then
                                            c,W,A=L[G],X[G],Y[G];
                                            D=c+W;
                                            QZ[c]=cZ(QZ[c](aZ(QZ,c+1,D)));
                                        else
                                            c=a[L[G]];
                                            c[7][c[6]][J[G]]=r[G];
                                        end;elseif I<84 then
                                        if I==83 then
                                            c,W=L[G],QZ[X[G]];
                                            QZ[c+1]=W;
                                            QZ[c]=W[J[G]];
                                        else
                                            QZ[Y[G]][O[G]]=QZ[X[G]];
                                        end;elseif I==85 then
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return sZ,sZ;
                                    else
                                        QZ[X[G]]=QZ[L[G]]*QZ[Y[G]];
                                    end;elseif I<78 then
                                    if I>=76 then
                                        if I~=77 then
                                            c=O[G];
                                            local z,f,o=r[G],a,K;
                                            local N=z and#z/2 or 0;
                                            local i,H=N>0 and{};
                                            if i then
                                                H=o;
                                                for d=1,N,1 do
                                                    local N=(d-1)*2;
                                                    local pZ,IZ=z[N+2],z[N+1];
                                                    if pZ==0 then
                                                        H=if not H then{}else H;
                                                        local z,N=H[IZ];
                                                        if not z then
                                                            z={[7]=QZ,[6]=IZ};
                                                            H[IZ]=z;
                                                            N=z;
                                                        else
                                                            N=z;
                                                        end;
                                                        i[d]=N;elseif pZ==1 then
                                                        i[d]=QZ[IZ];elseif pZ==3 then
                                                        i[d]={[6]=IZ,[7]=QZ};elseif pZ==2 then
                                                        i[d]=f[IZ];
                                                    end;
                                                end;
                                            else
                                                H=o;
                                            end;
                                            K=H;
                                            A=Q[c[c[3]]](Q,i,c,nil,nil);
                                            SZ(A,F);
                                            QZ[Y[G]]=A;
                                            W=i;
                                        else
                                            local z,f=QZ[L[G]],X[G];
                                            if z~=f then
                                                G=Y[G];
                                            end;
                                        end;
                                    else
                                        QZ[Y[G]]=QZ[X[G]]>=QZ[L[G]];
                                    end;elseif I>=80 then
                                    if I~=81 then
                                        QZ[Y[G]]=QZ[L[G]][X[G]];
                                    else
                                        QZ[X[G]]=QZ[L[G]];
                                        QZ[X[G+1]]=L[G+1];
                                        G+=1;
                                    end;elseif I==79 then
                                    local z=QZ[L[G]]<QZ[X[G]];
                                    if not z then
                                        G=Y[G];
                                    end;
                                else
                                    QZ[Y[G]]=cZ(QZ[X[G]](QZ[L[G]]));
                                end;elseif I<67 then
                                if I>=63 then
                                    if I<65 then
                                        if I==64 then
                                            QZ[L[G]]=not QZ[X[G]];
                                        else
                                            QZ[Y[G]]=QZ[L[G]]>QZ[X[G]];
                                        end;elseif I~=66 then
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return bZ,bZ,Y[G],cZ(QZ[L[G]],QZ[X[G]]);
                                    else
                                        QZ[L[G]]=QZ[X[G]]<Y[G];
                                    end;elseif I<61 then
                                    QZ[X[G]]();elseif I~=62 then
                                    c=a[Y[G]];
                                    QZ[X[G]]=c[7][c[6]];
                                else
                                    local z=K;
                                    if z then
                                        for f in _Z,z,nil do
                                            if z then
                                                local o=z[f];
                                                if o then
                                                    o[7]=o;
                                                    o[3]=QZ[f];
                                                    o[6]=3;
                                                    z[f]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return false,bZ,cZ(QZ[Y[G]]);
                                end;elseif I>=71 then
                                if I<73 then
                                    if I~=72 then
                                        local z,f=K,L[G];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        z,f=K,L[G+1];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        z,f=K,L[G+2];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        G+=2;
                                    else
                                        c=a[Y[G]];
                                        c[7][c[6]][O[G]]=QZ[X[G]];
                                    end;elseif I==74 then
                                    c,W,A=X[G],Y[G],L[G];
                                    D=c+W;
                                    S=QZ[D];
                                    p=S[hZ];
                                    h=W+p-1;
                                    S[hZ]=h;
                                    AZ(S,1,p,W,S);
                                    AZ(QZ,c+1,D-1,1,S);
                                    QZ[c]=cZ(QZ[c](aZ(S,1,S[hZ])));
                                else
                                    QZ[X[G]]=QZ[L[G]]==QZ[Y[G]];
                                end;elseif I<69 then
                                if I~=68 then
                                    QZ[Y[G]]=QZ[L[G]]-X[G];
                                else
                                    local z,f=K,L[G];
                                    if z then
                                        local o=z[f];
                                        if o then
                                            o[7]=o;
                                            o[3]=QZ[f];
                                            o[6]=3;
                                            z[f]=nil;
                                        end;
                                    end;
                                end;elseif I~=70 then
                                c=Y[G];
                                A=c+X[G];
                                local I=K;
                                if I then
                                    for z in _Z,I,nil do
                                        if I then
                                            local f=I[z];
                                            if f then
                                                f[7]=f;
                                                f[3]=QZ[z];
                                                f[6]=3;
                                                I[z]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return bZ,sZ,c,A;
                            else
                                local I,z=O[G],QZ[Y[G]];
                                if I<=z then
                                    G=X[G];
                                end;
                            end;
                            G+=1;
                        end;
                    end;
                    if B==174 then
                        while true do
                            local I=L[G];
                            if I<63 then
                                if I>=31 then
                                    if I>=47 then
                                        if I>=55 then
                                            if I>=59 then
                                                if I<61 then
                                                    if I~=60 then
                                                        QZ[R[G]]();
                                                    else
                                                        c,W,A=Y[G],R[G],X[G];
                                                        D,S=QZ[c],c+W;
                                                        p=QZ[S];
                                                        AZ(QZ,c+1,S-1,A+1,D);
                                                        AZ(p,1,p[hZ],A+W,D);
                                                    end;elseif I==62 then
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return sZ,sZ;
                                                else
                                                    QZ[Y[G]]=#QZ[X[G]];
                                                end;elseif I>=57 then
                                                if I~=58 then
                                                    local z=QZ[R[G]]<=QZ[X[G]];
                                                    if not z then
                                                        G=Y[G];
                                                    end;
                                                else
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return sZ,bZ,cZ(C[G],QZ[Y[G]]);
                                                end;elseif I==56 then
                                                local z,f=QZ[R[G]],QZ[Y[G]];
                                                if z==f then
                                                    G=X[G];
                                                end;
                                            else
                                                local z,f=QZ[X[G]],Y[G];
                                                if z~=f then
                                                    G=R[G];
                                                end;
                                            end;elseif I<51 then
                                            if I<49 then
                                                if I~=48 then
                                                    c=a[X[G]];
                                                    c[7][c[6]]=C[G];
                                                else
                                                    QZ[X[G]]=QZ[Y[G]]>=R[G];
                                                end;elseif I~=50 then
                                                QZ[Y[G]]=a[R[G]];
                                            else
                                                c=a[X[G]];
                                                c[7][c[6]]=QZ[Y[G]];
                                            end;elseif I>=53 then
                                            if I==54 then
                                                QZ[Y[G]](QZ[X[G]],QZ[R[G]]);
                                            else
                                                c,W,A=R[G],X[G],Y[G];
                                                D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                                S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                                local z,f,o=R,G,Q:Hs(S);
                                                z[f]=Q:Hs(Q:rs(3799712182,o)+Q:rs(3799712182,110)+(Q:rs(990510228,(DZ(o,110)))+Q:rs(3799712183,(wZ(o,110)))));
                                                local z,N,i,H=X,G,Q:Hs(W),Q:Hs(S);
                                                z[N]=Q:Hs(wZ(i,33)+Q:rs(357709933,4294967295)+(Q:rs(3937257363,H)+Q:rs(3937257363,(EZ(H)))));
                                                z,f,o,H=Y,G,Q:Hs(A),Q:Hs(c);
                                                z[f]=Q:Hs(Q:rs(3283052857,4294967295)+Q:rs(4294967295,(EZ((wZ(o,99)))))+(Q:rs(1011914440,H)+Q:rs(1011914440,(EZ(H)))));
                                                i,H,N=L,G,Q:Hs(p);
                                                i[H]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,N)+(Q:rs(2147483648,0)+Q:rs(2147483647,(EZ((wZ(N,0)))))));
                                                G-=1;
                                            end;elseif I~=52 then
                                            QZ[X[G]]=QZ[R[G]]-Y[G];
                                        else
                                            QZ[X[G]]=QZ[R[G]][Y[G]];
                                        end;elseif I>=39 then
                                        if I<43 then
                                            if I<41 then
                                                if I==40 then
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return bZ,bZ,R[G],cZ(QZ[Y[G]],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                                else
                                                    QZ[X[G]]=QZ[Y[G]]*QZ[R[G]];
                                                end;elseif I==42 then
                                                c,W,A=R[G],X[G],Y[G];
                                                D=W<2097152 and 7 or 14;
                                                S,p=JZ(W,RZ(1,D)-1),xZ(W,D);
                                                local z,f,o=R,G,Q:Hs(c);
                                                z[f]=Q:Hs(Q:rs(550795857,o)+Q:rs(550795857,109)+(Q:rs(3193375582,(DZ(109,o)))+Q:rs(550795858,(wZ(o,109)))));
                                                o,f,z=X,G,Q:Hs(S);
                                                o[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,z)+(Q:rs(2147483648,0)+Q:rs(2147483647,(EZ((wZ(z,0)))))));
                                                local f,N,i,H=Y,G,Q:Hs(A),Q:Hs(c);
                                                f[N]=Q:Hs(wZ(i,80)+Q:rs(1332394958,4294967295)+(Q:rs(2962572338,H)+Q:rs(2962572338,(EZ(H)))));
                                                H,o,f,z=L,G,Q:Hs(p),Q:Hs(c);
                                                H[o]=Q:Hs(wZ(f,55)+Q:rs(560219346,4294967295)+(Q:rs(3734747950,z)+Q:rs(3734747950,(EZ(z)))));
                                                G-=1;
                                            else
                                                QZ[Y[G]]=a[R[G]][X[G]];
                                            end;elseif I<45 then
                                            if I==44 then
                                                local z=K;
                                                if z then
                                                    for f in _Z,z,nil do
                                                        if z then
                                                            local o=z[f];
                                                            if o then
                                                                o[7]=o;
                                                                o[3]=QZ[f];
                                                                o[6]=3;
                                                                z[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return bZ,bZ,X[G],cZ(QZ[R[G]]);
                                            else
                                                B=X[G];
                                                G=Y[G]+1;
                                                break;
                                            end;elseif I==46 then
                                            local z,f=Y[G],QZ[R[G]];
                                            if z<f then
                                                G=X[G];
                                            end;
                                        else
                                            c=a[Y[G]];
                                            QZ[R[G]]=c[7][c[6]][QZ[X[G]]];
                                        end;elseif I<35 then
                                        if I<33 then
                                            if I~=32 then
                                                QZ[R[G]](r[G],QZ[Y[G]]);
                                            else
                                                QZ[X[G]](QZ[Y[G]],C[G]);
                                            end;elseif I==34 then
                                            QZ[Y[G]](C[G]);
                                        else
                                            QZ[X[G]]=QZ[R[G]]<=QZ[Y[G]];
                                        end;elseif I>=37 then
                                        if I==38 then
                                            c=a[X[G]];
                                            c[7][c[6]][C[G]]=QZ[Y[G]];
                                        else
                                            QZ[R[G]]=QZ[X[G]]>=J[G];
                                        end;elseif I~=36 then
                                        QZ[R[G]]=QZ[Y[G]]==X[G];
                                    else
                                        c=a[R[G]];
                                        QZ[Y[G]]=c[7][c[6]][r[G]];
                                    end;elseif I>=15 then
                                    if I<23 then
                                        if I<19 then
                                            if I>=17 then
                                                if I~=18 then
                                                    G=R[G];
                                                else
                                                    QZ[X[G]]=QZ[R[G]]/Y[G];
                                                end;elseif I==16 then
                                                QZ[X[G]](C[G],J[G]);
                                            else
                                                a[Y[G]][C[G]]=QZ[X[G]];
                                            end;elseif I<21 then
                                            if I==20 then
                                                QZ[R[G]]=QZ[Y[G]]~=r[G];
                                            else
                                                QZ[Y[G]]=a[X[G]][C[G]];
                                            end;elseif I==22 then
                                            local z=Y[G]<QZ[R[G]];
                                            if not z then
                                                G=X[G];
                                            end;
                                        else
                                            c,W,A=X[G],R[G],Y[G];
                                            D=A<2097152 and 7 or 14;
                                            S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                            local z,f,o=R,G,Q:Hs(W);
                                            z[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,o)+(Q:rs(2147483648,40)+Q:rs(2147483647,(EZ((wZ(o,40)))))));
                                            local N,i,H,d=X,G,Q:Hs(c),Q:Hs(S);
                                            N[i]=Q:Hs(wZ(H,24)+Q:rs(3542410344,4294967295)+(Q:rs(752556952,d)+Q:rs(752556952,(EZ(d)))));
                                            d,f,z=Y,G,Q:Hs(S);
                                            d[f]=Q:Hs(Q:rs(2762745848,z)+Q:rs(2762745848,8)+(Q:rs(3064442896,(DZ(z,8)))+(Q:rs(2762745849,4294967295)+Q:rs(1532221447,(EZ((wZ(z,8))))))));
                                            H,N,d,o=L,G,Q:Hs(p),Q:Hs(D);
                                            H[N]=Q:Hs(wZ(d,37)+Q:rs(1418463422,4294967295)+(Q:rs(2876503874,o)+Q:rs(2876503874,(EZ(o)))));
                                            G-=1;
                                        end;elseif I>=27 then
                                        if I<29 then
                                            if I~=28 then
                                                QZ[Y[G]]=QZ[X[G]];
                                                QZ[R[G+1]]=X[G+1];
                                                G+=1;
                                            else
                                                QZ[X[G]]=QZ[R[G]]*Y[G];
                                            end;elseif I~=30 then
                                            local z,f=QZ[R[G]],r[G];
                                            if z~=f then
                                                G=Y[G];
                                            end;
                                        else
                                            c=X[G];
                                            W,A,D=QZ[c],QZ[c+1],QZ[c+2];
                                            QZ[c]=W(A,D);
                                        end;elseif I>=25 then
                                        if I==26 then
                                            c,W,A=R[G],Y[G],X[G];
                                            D=c+W;
                                            QZ[c]=cZ(QZ[c](aZ(QZ,c+1,D)));
                                        else
                                            QZ[R[G]][QZ[Y[G]]]=r[G];
                                        end;elseif I~=24 then
                                        local z,f,o=_,R[G],X[G];
                                        local N=z[z[1]];
                                        z=N[6];
                                        local i=wZ(z[f],376724272);
                                        z[f]=i;
                                        f,z=N[5],i+1;
                                        N=WZ(f,z);
                                        local H,d;
                                        if N<128 then
                                            H,d=N,z+1;
                                        else
                                            i=WZ(f,z+1);
                                            if i<128 then
                                                H,d=N-128+i*128,z+2;
                                            else
                                                local pZ=WZ(f,z+2);
                                                if pZ<128 then
                                                    H,d=(N-128)*128+(i-128)+pZ*16384,z+3;
                                                else
                                                    local IZ=WZ(f,z+3);
                                                    H,d=(N-128)*16384+(i-128)*2097152+(pZ-128)+IZ%128*128+(IZ-IZ%128)*2097152,z+4;
                                                end;
                                            end;
                                        end;
                                        for z=d,d+H-1,1 do
                                            vZ(f,z,(wZ(WZ(f,z),o)));
                                        end;
                                        R[G],X[G],Y[G],L[G]=40,136,124,108;
                                    else
                                        QZ[Y[G]][QZ[X[G]]]=QZ[R[G]];
                                    end;elseif I<7 then
                                    if I>=3 then
                                        if I>=5 then
                                            if I==6 then
                                                QZ[X[G]]=QZ[Y[G]](aZ(QZ[R[G]],1,QZ[R[G]][hZ]));
                                            else
                                                QZ[X[G]]=QZ[R[G]]();
                                            end;elseif I==4 then
                                            QZ[Y[G]][r[G]]=QZ[R[G]];
                                        else
                                            QZ[Y[G]]=QZ[R[G]]..r[G];
                                        end;elseif I<1 then
                                        l={[8]=g,[9]=w,[6]=l,[5]=j};
                                        c,W=X[G],UZ(kZ);
                                        W(Q,QZ[c],QZ[c+1],QZ[c+2]);
                                        w=W;
                                        G=Y[G];elseif I==2 then
                                        QZ[Y[G]]=QZ[R[G]]+X[G];
                                    else
                                        QZ[R[G]]={};
                                    end;elseif I<11 then
                                    if I>=9 then
                                        if I==10 then
                                            l={[8]=g,[9]=w,[6]=l,[5]=j};
                                            c=X[G];
                                            j=QZ[c+2]+0;
                                            g=QZ[c+1]+0;
                                            w=QZ[c]-j;
                                            G=R[G];
                                        else
                                            local z,f=QZ[R[G]],r[G];
                                            if z==f then
                                                G=Y[G];
                                            end;
                                        end;elseif I~=8 then
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return false,true,cZ(J[G]);
                                    else
                                        c=a[R[G]];
                                        QZ[X[G]]=c[7][c[6]];
                                    end;elseif I<13 then
                                    if I==12 then
                                        QZ[Y[G]]=QZ[X[G]]>R[G];
                                    else
                                        QZ[Y[G]]=QZ[R[G]]==QZ[X[G]];
                                    end;elseif I~=14 then
                                    QZ[Y[G]]=QZ[R[G]]<QZ[X[G]];
                                else
                                    QZ[X[G]](QZ[Y[G]]);
                                end;elseif I>=95 then
                                if I>=111 then
                                    if I<119 then
                                        if I>=115 then
                                            if I<117 then
                                                if I==116 then
                                                    a[Y[G]][r[G]]=C[G];
                                                else
                                                    QZ[Y[G]]=QZ[R[G]]%X[G];
                                                end;elseif I==118 then
                                                QZ[R[G]]=J[G]..QZ[X[G]];
                                            else
                                                local z=K;
                                                if z then
                                                    for f in _Z,z,nil do
                                                        if z then
                                                            local o=z[f];
                                                            if o then
                                                                o[7]=o;
                                                                o[3]=QZ[f];
                                                                o[6]=3;
                                                                z[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return true,bZ,R[G],cZ(J[G],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                            end;elseif I<113 then
                                            if I==112 then
                                                local z,f=QZ[Y[G]],QZ[R[G]];
                                                if z~=f then
                                                    G=X[G];
                                                end;
                                            else
                                                QZ[X[G]]=QZ[Y[G]]-QZ[R[G]];
                                            end;elseif I==114 then
                                            QZ[R[G]]=QZ[Y[G]][QZ[X[G]]];
                                        else
                                            QZ[Y[G]](QZ[R[G]],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                        end;elseif I>=123 then
                                        if I>=125 then
                                            if I~=126 then
                                                QZ[Y[G]]=QZ[X[G]]/QZ[R[G]];
                                            else
                                                QZ[X[G]]=QZ[R[G]]+J[G];
                                            end;elseif I~=124 then
                                            QZ[X[G]]=QZ[Y[G]]~=QZ[R[G]];
                                        else
                                            c,W,A=Y[G],R[G],X[G];
                                            D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                            S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                            local z,f,o,N=R,G,Q:Hs(W),Q:Hs(D);
                                            z[f]=Q:Hs(wZ(o,125)+Q:rs(593272739,4294967295)+(Q:rs(3701694557,N)+Q:rs(3701694557,(EZ(N)))));
                                            o,z,N,f=X,G,G,Q:Hs(A);
                                            local i=Q:Hs(N);
                                            o[z]=Q:Hs(wZ(f,22)+Q:rs(3063987110,4294967295)+(Q:rs(1230980186,i)+Q:rs(1230980186,(EZ(i)))));
                                            f,i,o,N=Y,G,Q:Hs(S),Q:Hs(W);
                                            f[i]=Q:Hs(wZ(o,10)+Q:rs(1254413343,4294967295)+(Q:rs(3040553953,N)+Q:rs(3040553953,(EZ(N)))));
                                            z,N,o=L,G,Q:Hs(p);
                                            z[N]=Q:Hs(Q:rs(224856744,o)+Q:rs(224856744,79)+(Q:rs(3845253808,(DZ(79,o)))+Q:rs(224856745,(wZ(o,79)))));
                                            G-=1;
                                        end;elseif I<121 then
                                        if I==120 then
                                            c=Y[G];
                                            W,A,D,S=QZ[c],QZ[c+1],QZ[c+2],QZ[c+3];
                                            QZ[c]=W(A,D,S);
                                        else
                                            QZ[R[G]]=X[G];
                                        end;elseif I~=122 then
                                        c,W,A=X[G],R[G],Y[G];
                                        D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                        S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                        local z,f,o=R,G,Q:Hs(W);
                                        z[f]=Q:Hs(Q:rs(825989752,o)+Q:rs(825989752,92)+(Q:rs(2642987792,(DZ(92,o)))+Q:rs(825989753,(wZ(o,92)))));
                                        local z,N,i,H=X,G,Q:Hs(S),Q:Hs(p);
                                        z[N]=Q:Hs(wZ(i,25)+Q:rs(1315588981,4294967295)+(Q:rs(2979378315,H)+Q:rs(2979378315,(EZ(H)))));
                                        o,N,f=Y,G,Q:Hs(A);
                                        o[N]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,f)+(Q:rs(2147483648,81)+Q:rs(2147483647,(EZ((wZ(f,81)))))));
                                        i,f,z=L,G,Q:Hs(p);
                                        i[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,z)+(Q:rs(2147483648,80)+Q:rs(2147483647,(EZ((wZ(z,80)))))));
                                        G-=1;
                                    else
                                        local z,f=QZ[X[G]],Y[G];
                                        if z<=f then
                                            G=R[G];
                                        end;
                                    end;elseif I<103 then
                                    if I>=99 then
                                        if I>=101 then
                                            if I==102 then
                                                c=r[G];
                                                local z,f,o=J[G],a,K;
                                                local N=z and#z/2 or 0;
                                                local i,H=N>0 and{};
                                                if i then
                                                    H=o;
                                                    for d=1,N,1 do
                                                        local N=(d-1)*2;
                                                        local pZ,IZ=z[N+2],z[N+1];
                                                        if pZ==0 then
                                                            H=if not H then{}else H;
                                                            local z,N=H[IZ];
                                                            if not z then
                                                                z={[7]=QZ,[6]=IZ};
                                                                H[IZ]=z;
                                                                N=z;
                                                            else
                                                                N=z;
                                                            end;
                                                            i[d]=N;elseif pZ==1 then
                                                            i[d]=QZ[IZ];elseif pZ==3 then
                                                            i[d]={[6]=IZ,[7]=QZ};elseif pZ==2 then
                                                            i[d]=f[IZ];
                                                        end;
                                                    end;
                                                else
                                                    H=o;
                                                end;
                                                K=H;
                                                A=Q[c[c[3]]](Q,i,c,nil,nil);
                                                SZ(A,F);
                                                QZ[R[G]]=A;
                                                W=i;
                                            else
                                                c,W,A=X[G],Y[G],R[G];
                                                D=c+W;
                                                S=QZ[D];
                                                p=S[hZ];
                                                h=W+p-1;
                                                S[hZ]=h;
                                                AZ(S,1,p,W,S);
                                                AZ(QZ,c+1,D-1,1,S);
                                                QZ[c]=cZ(QZ[c](aZ(S,1,S[hZ])));
                                            end;elseif I==100 then
                                            QZ[Y[G]]=QZ[X[G]];
                                        else
                                            QZ[R[G]]=QZ[Y[G]][r[G]];
                                        end;elseif I<97 then
                                        if I==96 then
                                            QZ[Y[G]]=QZ[R[G]]>r[G];
                                        else
                                            QZ[Y[G]]=QZ[X[G]]-C[G];
                                        end;elseif I==98 then
                                        G=QZ[R[G]];
                                    else
                                        local z=K;
                                        if z then
                                            for f in _Z,z,nil do
                                                if z then
                                                    local o=z[f];
                                                    if o then
                                                        o[7]=o;
                                                        o[3]=QZ[f];
                                                        o[6]=3;
                                                        z[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return sZ,bZ,cZ(QZ[R[G]]);
                                    end;elseif I>=107 then
                                    if I>=109 then
                                        if I==110 then
                                            c,W,A,D=X[G],w();
                                            if W then
                                                QZ[c+1]=A;
                                                QZ[c+2]=D;
                                                G=Y[G];
                                            end;
                                        else
                                            QZ[Y[G]]=a[X[G]][QZ[R[G]]];
                                        end;elseif I~=108 then
                                        local z,f=K,X[G];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        z,f=K,X[G+1];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        f,z=K,X[G+2];
                                        if f then
                                            local o=f[z];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[z];
                                                o[6]=3;
                                                f[z]=nil;
                                            end;
                                        end;
                                        z,f=K,X[G+3];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        z,f=K,X[G+4];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        G+=4;
                                    end;elseif I>=105 then
                                    if I~=106 then
                                        a[R[G]][QZ[Y[G]]]=r[G];
                                    else
                                        local z,f=K,X[G];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        f,z=K,X[G+1];
                                        if f then
                                            local o=f[z];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[z];
                                                o[6]=3;
                                                f[z]=nil;
                                            end;
                                        end;
                                        z,f=K,X[G+2];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                        G+=2;
                                    end;elseif I~=104 then
                                    w=l[9];
                                    g=l[8];
                                    j=l[5];
                                    l=l[6];
                                else
                                    QZ[Y[G]]=r[G];
                                end;elseif I>=79 then
                                if I>=87 then
                                    if I<91 then
                                        if I<89 then
                                            if I~=88 then
                                                QZ[Y[G]]=QZ[X[G]](QZ[R[G]]);
                                            else
                                                QZ[Y[G]]=QZ[X[G]]+QZ[R[G]];
                                            end;elseif I==90 then
                                            w+=j;
                                            c=if j<=0 then w>=g else w<=g;
                                            if c then
                                                QZ[X[G]]=w;
                                                G=R[G];
                                            end;
                                        else
                                            c,W=R[G],QZ[Y[G]];
                                            QZ[c+1]=W;
                                            QZ[c]=W[r[G]];
                                        end;elseif I>=93 then
                                        if I==94 then
                                            c=a[Y[G]];
                                            c[7][c[6]][r[G]]=C[G];
                                        else
                                            a[Y[G]][QZ[X[G]]]=QZ[R[G]];
                                        end;elseif I~=92 then
                                        QZ[R[G]]=J[G]/QZ[X[G]];
                                    else
                                        local z,f=QZ[R[G]],X[G];
                                        if z==f then
                                            G=Y[G];
                                        end;
                                    end;elseif I<83 then
                                    if I<81 then
                                        if I==80 then
                                            QZ[R[G]]=QZ[Y[G]]*r[G];
                                        else
                                            QZ[X[G]]=QZ[Y[G]]>=QZ[R[G]];
                                        end;elseif I~=82 then
                                        G=if QZ[R[G]]then Y[G]else X[G];
                                    else
                                        QZ[X[G]]=QZ[Y[G]]<=C[G];
                                    end;elseif I>=85 then
                                    if I~=86 then
                                        QZ[X[G]]=-QZ[R[G]];
                                    else
                                        c,W,A=Y[G],R[G],X[G];
                                        D,S,p=c+A-1,c+W,cZ(QZ[c](aZ(QZ,c+1,c+W)));
                                        AZ(p,1,A,c,QZ);
                                    end;elseif I==84 then
                                    QZ[R[G]]=F[r[G]];
                                else
                                    c=Y[G]+1;
                                    for z=1,X[G],1 do
                                        W=JZ(wZ(R[G],z),127);
                                        R[c]=wZ(R[c],W);
                                        X[c]=wZ(X[c],W);
                                        Y[c]=wZ(Y[c],W);
                                        L[c]=wZ(L[c],W);
                                        c+=1;
                                    end;
                                    L[G]=108;
                                end;elseif I>=71 then
                                if I>=75 then
                                    if I>=77 then
                                        if I~=78 then
                                            c,W,A=R[G],X[G],Y[G];
                                            D,S=c+A-1,c+W;
                                            p=QZ[S];
                                            h=p[hZ];
                                            v=W+h-1;
                                            p[hZ]=v;
                                            AZ(p,1,h,W,p);
                                            AZ(QZ,c+1,S-1,1,p);
                                            W=cZ(QZ[c](aZ(p,1,p[hZ])));
                                            AZ(W,1,A,c,QZ);
                                        else
                                            QZ[X[G]](C[G],aZ(QZ[Y[G]],1,QZ[Y[G]][hZ]));
                                        end;elseif I~=76 then
                                        QZ[X[G]]=QZ[R[G]]>QZ[Y[G]];
                                    else
                                        local z,f=K,X[G];
                                        if z then
                                            local o=z[f];
                                            if o then
                                                o[7]=o;
                                                o[3]=QZ[f];
                                                o[6]=3;
                                                z[f]=nil;
                                            end;
                                        end;
                                    end;elseif I>=73 then
                                    if I~=74 then
                                        QZ[R[G]]=QZ[X[G]](J[G]);
                                    else
                                        QZ[Y[G]]=not QZ[X[G]];
                                    end;elseif I~=72 then
                                    local z,f=QZ[R[G]],QZ[X[G]];
                                    if z<f then
                                        G=Y[G];
                                    end;
                                else
                                    QZ[X[G]]=R[G]-QZ[Y[G]];
                                end;elseif I>=67 then
                                if I>=69 then
                                    if I~=70 then
                                        QZ[Y[G]]=cZ(QZ[R[G]](QZ[X[G]]));
                                    else
                                        QZ[R[G]]=QZ[X[G]]==J[G];
                                    end;elseif I==68 then
                                    c,W,A=Y[G],R[G],X[G];
                                    D=QZ[c];
                                    AZ(QZ,c+1,c+W,A+1,D);
                                else
                                    QZ[X[G]][C[G]]=J[G];
                                end;elseif I<65 then
                                if I~=64 then
                                    QZ[R[G]]=QZ[Y[G]]..QZ[X[G]];
                                else
                                    c,W,A=X[G],R[G],Y[G];
                                    D=W<2097152 and 7 or 14;
                                    S,p=JZ(W,RZ(1,D)-1),xZ(W,D);
                                    local z,f,o,N=R,G,G,Q:Hs(S);
                                    local i=Q:Hs(o);
                                    z[f]=Q:Hs(wZ(N,74)+Q:rs(309438284,4294967295)+(Q:rs(3985529012,i)+Q:rs(3985529012,(EZ(i)))));
                                    N,f,z,i=X,G,G,Q:Hs(c);
                                    o=Q:Hs(z);
                                    N[f]=Q:Hs(wZ(i,70)+Q:rs(356149506,4294967295)+(Q:rs(3938817790,o)+Q:rs(3938817790,(EZ(o)))));
                                    f,o,i=Y,G,Q:Hs(A);
                                    f[o]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,i)+(Q:rs(2147483648,39)+Q:rs(2147483647,(EZ((wZ(i,39)))))));
                                    i,f,N=L,G,Q:Hs(p);
                                    i[f]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,N)+(Q:rs(2147483648,62)+Q:rs(2147483647,(EZ((wZ(N,62)))))));
                                    G-=1;
                                end;elseif I==66 then
                                QZ[X[G]][C[G]]=Y[G];
                            else
                                local I=QZ[X[G]]<QZ[Y[G]];
                                if not I then
                                    G=R[G];
                                end;
                            end;
                            G+=1;
                        end;
                    end;
                    if B==117 then
                        while true do
                            local I=Y[G];
                            if I>=61 then
                                if I>=91 then
                                    if I>=106 then
                                        if I>=114 then
                                            if I<118 then
                                                if I<116 then
                                                    if I==115 then
                                                        l={[8]=g,[9]=w,[6]=l,[5]=j};
                                                        c,W=X[G],UZ(kZ);
                                                        W(Q,QZ[c],QZ[c+1],QZ[c+2]);
                                                        w=W;
                                                        G=L[G];
                                                    else
                                                        QZ[X[G]]=QZ[L[G]]/QZ[R[G]];
                                                    end;elseif I==117 then
                                                    local z,f=QZ[L[G]],R[G];
                                                    if z==f then
                                                        G=X[G];
                                                    end;
                                                else
                                                    QZ[L[G]]=QZ[R[G]]+X[G];
                                                end;elseif I<120 then
                                                if I~=119 then
                                                    w+=j;
                                                    c=if j<=0 then w>=g else w<=g;
                                                    if c then
                                                        QZ[L[G]]=w;
                                                        G=X[G];
                                                    end;
                                                else
                                                    local z=K;
                                                    if z then
                                                        for f in _Z,z,nil do
                                                            if z then
                                                                local o=z[f];
                                                                if o then
                                                                    o[7]=o;
                                                                    o[3]=QZ[f];
                                                                    o[6]=3;
                                                                    z[f]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return bZ,bZ,L[G],cZ(QZ[X[G]],C[G]);
                                                end;elseif I~=121 then
                                                c,W,A=L[G],X[G],R[G];
                                                D,S=c+A-1,c+W;
                                                p=QZ[S];
                                                h=p[hZ];
                                                p[hZ]=W+h-1;
                                                AZ(p,1,h,W,p);
                                                AZ(QZ,c+1,S-1,1,p);
                                                v=cZ(QZ[c](aZ(p,1,p.n)));
                                                AZ(v,1,A,c,QZ);
                                            else
                                                local v,z=K,L[G];
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                                v,z=K,L[G+1];
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                                z,v=K,L[G+2];
                                                if z then
                                                    local f=z[v];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[v];
                                                        f[6]=3;
                                                        z[v]=nil;
                                                    end;
                                                end;
                                                v,z=K,L[G+3];
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                                G+=3;
                                            end;elseif I>=110 then
                                            if I<112 then
                                                if I~=111 then
                                                    QZ[X[G]]=QZ[L[G]][QZ[R[G]]];
                                                else
                                                    local v,z=QZ[R[G]],QZ[L[G]];
                                                    if v~=z then
                                                        G=X[G];
                                                    end;
                                                end;elseif I==113 then
                                                c=a[L[G]];
                                                QZ[R[G]]=c[7][c[6]][r[G]];
                                            else
                                                QZ[L[G]]=QZ[X[G]]/R[G];
                                            end;elseif I<108 then
                                            if I==107 then
                                                QZ[L[G]]=QZ[X[G]](QZ[R[G]]);
                                            else
                                                QZ[X[G]]=QZ[L[G]](C[G]);
                                            end;elseif I~=109 then
                                            c,W,A=L[G],R[G],X[G];
                                            D,S,p=c+A-1,c+W,cZ(QZ[c](aZ(QZ,c+1,c+W)));
                                            AZ(p,1,A,c,QZ);
                                        else
                                            local v=K;
                                            if v then
                                                for z in _Z,v,nil do
                                                    if v then
                                                        local f=v[z];
                                                        if f then
                                                            f[7]=f;
                                                            f[3]=QZ[z];
                                                            f[6]=3;
                                                            v[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return sZ,sZ;
                                        end;elseif I>=98 then
                                        if I<102 then
                                            if I<100 then
                                                if I~=99 then
                                                    local v=O[G]<QZ[X[G]];
                                                    if not v then
                                                        G=R[G];
                                                    end;
                                                else
                                                    QZ[L[G]]=QZ[R[G]]==r[G];
                                                end;elseif I==101 then
                                                QZ[R[G]](QZ[X[G]],aZ(QZ[L[G]],1,QZ[L[G]][hZ]));
                                            else
                                                QZ[R[G]]=not QZ[L[G]];
                                            end;elseif I>=104 then
                                            if I~=105 then
                                                local v,z=K,L[G];
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                            else
                                                local v=K;
                                                if v then
                                                    for z in _Z,v,nil do
                                                        if v then
                                                            local f=v[z];
                                                            if f then
                                                                f[7]=f;
                                                                f[3]=QZ[z];
                                                                f[6]=3;
                                                                v[z]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return bZ,bZ,L[G],cZ(QZ[X[G]]);
                                            end;elseif I==103 then
                                            local v=K;
                                            if v then
                                                for z in _Z,v,nil do
                                                    if v then
                                                        local f=v[z];
                                                        if f then
                                                            f[7]=f;
                                                            f[3]=QZ[z];
                                                            f[6]=3;
                                                            v[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return sZ,true,cZ(QZ[X[G]],O[G]);
                                        else
                                            QZ[X[G]][QZ[L[G]]]=QZ[R[G]];
                                        end;elseif I<94 then
                                        if not(I<92)then
                                            if I==93 then
                                                c=a[R[G]];
                                                c[7][c[6]][r[G]]=QZ[L[G]];
                                            else
                                                QZ[L[G]]=C[G];
                                            end;
                                        end;elseif I<96 then
                                        if I~=95 then
                                            c,W=X[G],QZ[L[G]];
                                            QZ[c+1]=W;
                                            QZ[c]=W[C[G]];
                                        else
                                            QZ[L[G]](QZ[X[G]],C[G]);
                                        end;elseif I~=97 then
                                        QZ[L[G]]=cZ(QZ[X[G]](QZ[R[G]]));
                                    else
                                        c,W,A=L[G],R[G],X[G];
                                        D=c<16384 and 7 or(c<2097152 and 14 or 21);
                                        S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                        local v,z,f=R,G,Q:Hs(W);
                                        v[z]=Q:Hs(wZ(f,75)+Q:rs(73973318,4294967295)+(Q:rs(4220993978,f)+Q:rs(4220993978,(EZ(f)))));
                                        local o,N,i,H=X,G,G,Q:Hs(A);
                                        f,z=Q:Hs(i),Q:Hs(D);
                                        o[N]=Q:Hs(wZ(H,124)+Q:rs(2147483648,f)+(Q:rs(2147483648,z)+Q:rs(2147483648,(wZ(z,f)))));
                                        H,v,N,z=L,G,G,Q:Hs(S);
                                        o=Q:Hs(N);
                                        H[v]=Q:Hs(Q:rs(2687964794,4294967295)+Q:rs(4294967295,(EZ((wZ(z,67)))))+(Q:rs(1607002503,o)+Q:rs(1607002503,(EZ(o)))));
                                        z,o,i=Y,G,Q:Hs(p);
                                        z[o]=Q:Hs(Q:rs(3510150381,i)+Q:rs(3510150381,117)+(Q:rs(1569633830,(DZ(117,i)))+Q:rs(3510150382,(wZ(i,117)))));
                                        G-=1;
                                    end;elseif I<76 then
                                    if I<68 then
                                        if I>=64 then
                                            if I<66 then
                                                if I~=65 then
                                                    c=a[X[G]];
                                                    c[7][c[6]][C[G]]=O[G];
                                                else
                                                    l={[8]=g,[9]=w,[6]=l,[5]=j};
                                                    c=L[G];
                                                    j=QZ[c+2]+0;
                                                    g=QZ[c+1]+0;
                                                    w=QZ[c]-j;
                                                    G=X[G];
                                                end;elseif I==67 then
                                                local v=R[G]<QZ[X[G]];
                                                if not v then
                                                    G=L[G];
                                                end;
                                            else
                                                c=O[G];
                                                local v,z,f=r[G],a,K;
                                                local o=v and#v/2 or 0;
                                                local N,i=o>0 and{};
                                                if N then
                                                    i=f;
                                                    for H=1,o,1 do
                                                        local o=(H-1)*2;
                                                        local d,B=v[o+2],v[o+1];
                                                        if d==0 then
                                                            i=if not i then{}else i;
                                                            local v,o=i[B];
                                                            if not v then
                                                                v={[7]=QZ,[6]=B};
                                                                i[B]=v;
                                                                o=v;
                                                            else
                                                                o=v;
                                                            end;
                                                            N[H]=o;elseif d==1 then
                                                            N[H]=QZ[B];elseif d==3 then
                                                            N[H]={[6]=B,[7]=QZ};elseif d==2 then
                                                            N[H]=z[B];
                                                        end;
                                                    end;
                                                else
                                                    i=f;
                                                end;
                                                K=i;
                                                A=Q[c[c[3]]](Q,N,c,nil,nil);
                                                SZ(A,F);
                                                QZ[R[G]]=A;
                                                W=N;
                                            end;elseif I>=62 then
                                            if I~=63 then
                                                c=L[G]+1;
                                                for v=1,R[G],1 do
                                                    W=JZ(wZ(X[G],v),127);
                                                    R[c]=wZ(R[c],W);
                                                    X[c]=wZ(X[c],W);
                                                    L[c]=wZ(L[c],W);
                                                    Y[c]=wZ(Y[c],W);
                                                    c+=1;
                                                end;
                                                Y[G]=91;
                                            else
                                                QZ[X[G]]=#QZ[L[G]];
                                            end;
                                        else
                                            c=X[G];
                                            W,A,D=QZ[c],QZ[c+1],QZ[c+2];
                                            QZ[c]=W(A,D);
                                        end;elseif I>=72 then
                                        if I<74 then
                                            if I~=73 then
                                                QZ[R[G]]();
                                            else
                                                c=L[G];
                                                A=c+R[G];
                                                local v=K;
                                                if v then
                                                    for z in _Z,v,nil do
                                                        if v then
                                                            local f=v[z];
                                                            if f then
                                                                f[7]=f;
                                                                f[3]=QZ[z];
                                                                f[6]=3;
                                                                v[z]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return true,sZ,c,A;
                                            end;elseif I==75 then
                                            QZ[R[G]]=QZ[L[G]]*X[G];
                                        else
                                            QZ[X[G]]=QZ[R[G]]~=O[G];
                                        end;elseif I<70 then
                                        if I==69 then
                                            c,W,A,D=R[G],w();
                                            if W then
                                                QZ[c+1]=A;
                                                QZ[c+2]=D;
                                                G=X[G];
                                            end;
                                        else
                                            local v=R[G];
                                            QZ[v],QZ[X[G]]=QZ[L[G]]();
                                        end;elseif I~=71 then
                                        local v=K;
                                        if v then
                                            for z in _Z,v,nil do
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return bZ,bZ,R[G],cZ(QZ[L[G]],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                    else
                                        local v=X[G]<=QZ[L[G]];
                                        if not v then
                                            G=R[G];
                                        end;
                                    end;elseif I<83 then
                                    if I>=79 then
                                        if I<81 then
                                            if I~=80 then
                                                QZ[X[G]]=QZ[L[G]]>QZ[R[G]];
                                            else
                                                QZ[R[G]]=QZ[X[G]]();
                                            end;elseif I==82 then
                                            QZ[L[G]]=QZ[X[G]]*C[G];
                                        else
                                            local v=K;
                                            if v then
                                                for z in _Z,v,nil do
                                                    if v then
                                                        local f=v[z];
                                                        if f then
                                                            f[7]=f;
                                                            f[3]=QZ[z];
                                                            f[6]=3;
                                                            v[z]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return bZ,bZ,R[G],cZ(QZ[L[G]],QZ[X[G]]);
                                        end;elseif I>=77 then
                                        if I~=78 then
                                            QZ[R[G]]=QZ[L[G]]-QZ[X[G]];
                                        else
                                            c,W,A=X[G],L[G],R[G];
                                            D=A<2097152 and 7 or 14;
                                            S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                            local v,z,f,o=R,G,Q:Hs(S),Q:Hs(D);
                                            v[z]=Q:Hs(Q:rs(2147483649,(wZ(f,70)))+Q:rs(2147483648,f)+(Q:rs(2147483648,o)+Q:rs(2147483648,(wZ(70,o)))));
                                            o,f,z,v=X,G,Q:Hs(c),Q:Hs(D);
                                            o[f]=Q:Hs(wZ(z,65)+Q:rs(107329135,4294967295)+(Q:rs(4187638161,v)+Q:rs(4187638161,(EZ(v)))));
                                            z,v,f=L,G,Q:Hs(W);
                                            z[v]=Q:Hs(Q:rs(633243723,f)+Q:rs(633243723,45)+(Q:rs(3028479850,(DZ(45,f)))+Q:rs(633243724,(wZ(f,45)))));
                                            v,f,z,o=Y,G,Q:Hs(p),Q:Hs(A);
                                            v[f]=Q:Hs(wZ(z,24)+Q:rs(2876312334,4294967295)+(Q:rs(1418654962,o)+Q:rs(1418654962,(EZ(o)))));
                                            G-=1;
                                        end;
                                    else
                                        QZ[R[G]]=QZ[X[G]]>L[G];
                                    end;elseif I>=87 then
                                    if I>=89 then
                                        if I==90 then
                                            c,W,A=R[G],X[G],L[G];
                                            D=c+W;
                                            QZ[c]=cZ(QZ[c](aZ(QZ,c+1,D)));
                                        else
                                            c=a[X[G]];
                                            QZ[R[G]]=c[7][c[6]];
                                        end;elseif I==88 then
                                        c,W,A=L[G],R[G],X[G];
                                        D=c<2097152 and 7 or 14;
                                        S,p=JZ(c,RZ(1,D)-1),xZ(c,D);
                                        local v,z,f=R,G,Q:Hs(W);
                                        v[z]=Q:Hs(Q:rs(1027447629,f)+Q:rs(1027447629,124)+(Q:rs(2240072038,(JZ(124,f)))+Q:rs(3267519668,(wZ(f,124)))));
                                        local o,N,i,H=X,G,G,Q:Hs(A);
                                        z,f=Q:Hs(i),Q:Hs(W);
                                        o[N]=Q:Hs(wZ(H,12)+Q:rs(2147483648,z)+(Q:rs(2147483648,f)+Q:rs(2147483648,(wZ(f,z)))));
                                        f,i,z,N,v=L,G,Q:Hs(S),Q:Hs(c),Q:Hs(p);
                                        f[i]=Q:Hs(wZ(z,51)+Q:rs(2147483648,N)+(Q:rs(2147483648,v)+Q:rs(2147483648,(wZ(N,v)))));
                                        i,z,v,N=Y,G,G,Q:Hs(p);
                                        f=Q:Hs(v);
                                        i[z]=Q:Hs(wZ(N,108)+Q:rs(415443947,4294967295)+(Q:rs(3879523349,f)+Q:rs(3879523349,(EZ(f)))));
                                        G-=1;
                                    else
                                        local v=K;
                                        if v then
                                            for z in _Z,v,nil do
                                                if v then
                                                    local f=v[z];
                                                    if f then
                                                        f[7]=f;
                                                        f[3]=QZ[z];
                                                        f[6]=3;
                                                        v[z]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return false,bZ,cZ(O[G]);
                                    end;elseif I<85 then
                                    if I==84 then
                                        QZ[X[G]]=cZ(QZ[L[G]]());
                                    else
                                        QZ[R[G]]=QZ[L[G]]%X[G];
                                    end;elseif I~=86 then
                                    QZ[X[G]]=QZ[R[G]](aZ(QZ[L[G]],1,QZ[L[G]][hZ]));
                                else
                                    local v=K;
                                    if v then
                                        for z in _Z,v,nil do
                                            if v then
                                                local f=v[z];
                                                if f then
                                                    f[7]=f;
                                                    f[3]=QZ[z];
                                                    f[6]=3;
                                                    v[z]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return sZ,bZ,cZ(QZ[X[G]]);
                                end;elseif I<30 then
                                if I<15 then
                                    if I>=7 then
                                        if I<11 then
                                            if I>=9 then
                                                if I==10 then
                                                    QZ[X[G]]={};
                                                else
                                                    local v=K;
                                                    if v then
                                                        for z in _Z,v,nil do
                                                            if v then
                                                                local f=v[z];
                                                                if f then
                                                                    f[7]=f;
                                                                    f[3]=QZ[z];
                                                                    f[6]=3;
                                                                    v[z]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return bZ,bZ,L[G],cZ(r[G],aZ(QZ[R[G]],1,QZ[R[G]][hZ]));
                                                end;elseif I~=8 then
                                                local v=K;
                                                if v then
                                                    for z in _Z,v,nil do
                                                        if v then
                                                            local f=v[z];
                                                            if f then
                                                                f[7]=f;
                                                                f[3]=QZ[z];
                                                                f[6]=3;
                                                                v[z]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return bZ,bZ,L[G],cZ(r[G],QZ[R[G]]);
                                            else
                                                a[R[G]][QZ[X[G]]]=QZ[L[G]];
                                            end;elseif I>=13 then
                                            if I==14 then
                                                QZ[R[G]]=QZ[L[G]]<=QZ[X[G]];
                                            else
                                                c,W,A=X[G],L[G],R[G];
                                                D=c+W;
                                                S=QZ[D];
                                                p=S[hZ];
                                                h=W+p-1;
                                                S[hZ]=h;
                                                AZ(S,1,p,W,S);
                                                AZ(QZ,c+1,D-1,1,S);
                                                QZ[c]=cZ(QZ[c](aZ(S,1,S[hZ])));
                                            end;elseif I==12 then
                                            QZ[R[G]](O[G],r[G]);
                                        else
                                            QZ[R[G]]=QZ[L[G]]^r[G];
                                        end;elseif I>=3 then
                                        if I>=5 then
                                            if I==6 then
                                                local h,v,z=_,R[G],X[G];
                                                local f=h[h[1]];
                                                h=f[6];
                                                local o=wZ(h[v],376724272);
                                                h[v]=o;
                                                h,v=f[5],o+1;
                                                f=WZ(h,v);
                                                local N,i;
                                                if f<128 then
                                                    N,i=f,v+1;
                                                else
                                                    o=WZ(h,v+1);
                                                    if o<128 then
                                                        N,i=f-128+o*128,v+2;
                                                    else
                                                        local H=WZ(h,v+2);
                                                        if H<128 then
                                                            N,i=(f-128)*128+(o-128)+H*16384,v+3;
                                                        else
                                                            local d=WZ(h,v+3);
                                                            N,i=(f-128)*16384+(o-128)*2097152+(H-128)+d%128*128+(d-d%128)*2097152,v+4;
                                                        end;
                                                    end;
                                                end;
                                                for v=i,i+N-1,1 do
                                                    vZ(h,v,(wZ(WZ(h,v),z)));
                                                end;
                                                R[G],X[G],L[G],Y[G]=249,128,220,91;
                                            else
                                                QZ[X[G]]=QZ[R[G]]..QZ[L[G]];
                                            end;elseif I~=4 then
                                            local h=K;
                                            if h then
                                                for v in _Z,h,nil do
                                                    if h then
                                                        local z=h[v];
                                                        if z then
                                                            z[7]=z;
                                                            z[3]=QZ[v];
                                                            z[6]=3;
                                                            h[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return false,bZ,cZ(QZ[X[G]],QZ[L[G]]);
                                        else
                                            G=QZ[X[G]];
                                        end;elseif I<1 then
                                        QZ[R[G]]=a[X[G]][O[G]];elseif I~=2 then
                                        G=X[G];
                                    else
                                        QZ[L[G]]=QZ[X[G]]..C[G];
                                    end;elseif I>=22 then
                                    if I>=26 then
                                        if I>=28 then
                                            if I~=29 then
                                                QZ[X[G]]=O[G]..QZ[R[G]];
                                            else
                                                QZ[R[G]]=QZ[X[G]]>=L[G];
                                            end;elseif I==27 then
                                            QZ[R[G]]=F[O[G]];
                                        else
                                            QZ[L[G]]=QZ[R[G]]==X[G];
                                        end;elseif I<24 then
                                        if I==23 then
                                            c=a[X[G]];
                                            c[7][c[6]]=QZ[R[G]];
                                        else
                                            local h,v=QZ[R[G]],O[G];
                                            if h~=v then
                                                G=X[G];
                                            end;
                                        end;elseif I~=25 then
                                        local h=K;
                                        if h then
                                            for v in _Z,h,nil do
                                                if h then
                                                    local z=h[v];
                                                    if z then
                                                        z[7]=z;
                                                        z[3]=QZ[v];
                                                        z[6]=3;
                                                        h[v]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return bZ,true,R[G],QZ[L[G]];
                                    else
                                        a[X[G]][C[G]]=QZ[L[G]];
                                    end;elseif I>=18 then
                                    if I<20 then
                                        if I~=19 then
                                            QZ[R[G]]=a[X[G]][QZ[L[G]]];
                                        else
                                            QZ[R[G]]=QZ[X[G]]==QZ[L[G]];
                                        end;elseif I==21 then
                                        QZ[R[G]](O[G],aZ(QZ[X[G]],1,QZ[X[G]][hZ]));
                                    else
                                        QZ[L[G]][C[G]]=QZ[X[G]];
                                    end;elseif I>=16 then
                                    if I~=17 then
                                        w=l[9];
                                        g=l[8];
                                        j=l[5];
                                        l=l[6];
                                    else
                                        c,W,A=R[G],L[G],X[G];
                                        D=A<16384 and 7 or(A<2097152 and 14 or 21);
                                        S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                        local w,h,v,z=R,G,G,Q:Hs(c);
                                        local f=Q:Hs(v);
                                        w[h]=Q:Hs(wZ(z,44)+Q:rs(1427901394,4294967295)+(Q:rs(2867065902,f)+Q:rs(2867065902,(EZ(f)))));
                                        w,z,v=X,G,Q:Hs(S);
                                        w[z]=Q:Hs(wZ(v,119)+Q:rs(1347050827,4294967295)+(Q:rs(2947916469,v)+Q:rs(2947916469,(EZ(v)))));
                                        w,h,f,v=L,G,Q:Hs(W),Q:Hs(p);
                                        w[h]=Q:Hs(wZ(f,34)+Q:rs(2637089605,4294967295)+(Q:rs(1657877691,v)+Q:rs(1657877691,(EZ(v)))));
                                        Y[G]=Q:Hs(wZ(Q:Hs(p),44)+Q:rs(1029483806,4294967295)+(Q:rs(3265483490,44)+Q:rs(3265483490,(EZ(44)))));
                                        G-=1;
                                    end;
                                else
                                    QZ[X[G]]=QZ[R[G]]~=QZ[L[G]];
                                end;elseif I>=45 then
                                if I>=53 then
                                    if I<57 then
                                        if I>=55 then
                                            if I~=56 then
                                                QZ[L[G]]=a[X[G]];
                                            else
                                                QZ[L[G]]=QZ[R[G]];
                                            end;elseif I==54 then
                                            QZ[L[G]][r[G]]=R[G];
                                        else
                                            c,W,A=R[G],X[G],L[G];
                                            D=QZ[c];
                                            AZ(QZ,c+1,c+W,A+1,D);
                                        end;elseif I<59 then
                                        if I~=58 then
                                            c,W,A=R[G],L[G],X[G];
                                            D=A<2097152 and 7 or 14;
                                            S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                            local w,h,v=R,G,Q:Hs(c);
                                            w[h]=Q:Hs(Q:rs(2031472128,v)+Q:rs(2031472128,102)+(Q:rs(232023040,(DZ(102,v)))+Q:rs(2031472129,(wZ(v,102)))));
                                            local h,z,f,o=X,G,Q:Hs(S),Q:Hs(p);
                                            h[z]=Q:Hs(wZ(f,53)+Q:rs(157010228,4294967295)+(Q:rs(4137957068,o)+Q:rs(4137957068,(EZ(o)))));
                                            f,w,z=L,G,Q:Hs(W);
                                            f[w]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,z)+(Q:rs(2147483648,42)+Q:rs(2147483647,(EZ((wZ(z,42)))))));
                                            v,h,f,z=Y,G,Q:Hs(p),Q:Hs(A);
                                            v[h]=Q:Hs(wZ(f,54)+Q:rs(3456824940,4294967295)+(Q:rs(838142356,z)+Q:rs(838142356,(EZ(z)))));
                                            G-=1;
                                        else
                                            QZ[X[G]](QZ[R[G]],QZ[L[G]]);
                                        end;elseif I~=60 then
                                        QZ[R[G]]=QZ[L[G]]>=QZ[X[G]];
                                    else
                                        QZ[R[G]](r[G]);
                                    end;elseif I<49 then
                                    if I<47 then
                                        if I==46 then
                                            QZ[X[G]]=QZ[L[G]]+C[G];
                                        else
                                            QZ[X[G]]=QZ[L[G]]<QZ[R[G]];
                                        end;elseif I~=48 then
                                        QZ[X[G]]=QZ[R[G]]*QZ[L[G]];
                                    else
                                        QZ[L[G]](C[G],QZ[X[G]]);
                                    end;elseif I<51 then
                                    if I==50 then
                                        local w=K;
                                        if w then
                                            for h in _Z,w,nil do
                                                if w then
                                                    local v=w[h];
                                                    if v then
                                                        v[7]=v;
                                                        v[3]=QZ[h];
                                                        v[6]=3;
                                                        w[h]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return sZ,bZ,cZ(QZ[X[G]],aZ(QZ[L[G]],1,QZ[L[G]][hZ]));
                                    else
                                        c,W,A=X[G],L[G],R[G];
                                        D,S=QZ[c],c+W;
                                        p=QZ[S];
                                        AZ(QZ,c+1,S-1,A+1,D);
                                        AZ(p,1,p.n,A+W,D);
                                    end;elseif I~=52 then
                                    QZ[X[G]]=QZ[L[G]]/C[G];
                                else
                                    QZ[X[G]][C[G]]=O[G];
                                end;elseif I<37 then
                                if I<33 then
                                    if I>=31 then
                                        if I==32 then
                                            c=a[X[G]];
                                            c[7][c[6]]=O[G];
                                        else
                                            G=if QZ[X[G]]then R[G]else L[G];
                                        end;
                                    else
                                        QZ[R[G]]=cZ(QZ[L[G]](aZ(QZ[X[G]],1,QZ[X[G]][hZ])));
                                    end;elseif I<35 then
                                    if I~=34 then
                                        QZ[X[G]]=QZ[L[G]]-C[G];
                                    else
                                        QZ[X[G]](QZ[L[G]]);
                                    end;elseif I~=36 then
                                    QZ[R[G]]=QZ[X[G]][O[G]];
                                else
                                    local w,h=K,L[G];
                                    if w then
                                        local v=w[h];
                                        if v then
                                            v[7]=v;
                                            v[3]=QZ[h];
                                            v[6]=3;
                                            w[h]=nil;
                                        end;
                                    end;
                                    h,w=K,L[G+1];
                                    if h then
                                        local v=h[w];
                                        if v then
                                            v[7]=v;
                                            v[3]=QZ[w];
                                            v[6]=3;
                                            h[w]=nil;
                                        end;
                                    end;
                                    G+=1;
                                end;elseif I<41 then
                                if I>=39 then
                                    if I==40 then
                                        QZ[R[G]]=X[G];
                                    else
                                        a[L[G]][C[G]]=r[G];
                                    end;elseif I==38 then
                                    QZ[R[G]]=QZ[X[G]]-L[G];
                                else
                                    c=L[G];
                                    W,A,D,S=QZ[c],QZ[c+1],QZ[c+2],QZ[c+3];
                                    QZ[c]=W(A,D,S);
                                end;elseif I>=43 then
                                if I~=44 then
                                    QZ[X[G]]=QZ[L[G]][R[G]];
                                else
                                    local a,w=QZ[L[G]],C[G];
                                    if a==w then
                                        G=X[G];
                                    end;
                                end;elseif I~=42 then
                                QZ[L[G]]=QZ[X[G]]+QZ[R[G]];
                            else
                                c,W,A=X[G],L[G],R[G];
                                D=A<16384 and 7 or(A<2097152 and 14 or 21);
                                S,p=JZ(A,RZ(1,D)-1),xZ(A,D);
                                local a,w,h,v=R,G,Q:Hs(S),Q:Hs(W);
                                a[w]=Q:Hs(wZ(h,64)+Q:rs(58140236,4294967295)+(Q:rs(4236827060,v)+Q:rs(4236827060,(EZ(v)))));
                                v,a,h,w=X,G,Q:Hs(c),Q:Hs(A);
                                v[a]=Q:Hs(h+Q:rs(2147483649,126)+(Q:rs(4294967294,(JZ(h,126)))+(Q:rs(2147483648,w)+Q:rs(2147483648,(wZ(w,126))))));
                                h,a,v,w=L,G,Q:Hs(W),Q:Hs(c);
                                h[a]=Q:Hs(Q:rs(295304704,4294967295)+Q:rs(4294967295,(EZ((wZ(v,78)))))+(Q:rs(3999662593,w)+Q:rs(3999662593,(EZ(w)))));
                                h,a,w=Y,G,Q:Hs(p);
                                h[a]=Q:Hs(Q:rs(2370947500,w)+Q:rs(2370947500,77)+(Q:rs(3848039592,(DZ(77,w)))+Q:rs(2370947501,(wZ(w,77)))));
                                G-=1;
                            end;
                            G+=1;
                        end;
                    end;
                end,...);
                if E then
                    if U then
                        if k then
                            return QZ[s](aZ(b,1,b.n));
                        else
                            return QZ[s](aZ(QZ,s+1,b));
                        end;elseif s then
                        if k then
                            return aZ(s,1,s.n);
                        else
                            return aZ(QZ,s,b);
                        end;
                    end;
                else
                    local a,w=K,QZ;
                    if a then
                        for E in _Z,a,nil do
                            if a then
                                local h=a[E];
                                if h then
                                    h[7]=h;
                                    h[3]=w[E];
                                    h[6]=3;
                                    a[E]=nil;
                                end;
                            end;
                        end;
                    end;
                    Z(Q,U,G,T);
                end;
            end;elseif P<=1 then
            return u;
        else
            R=_[_[9]];
            J=_[_[11]];
            x=_[_[5]];
            P,u,q,m,M,e,V,n,t,y=0,10,15,16,7,13,6,8,14,_[12];
        end;
    end;
end,[0]=bit32.lrotate,r=function(Q,Q)
    Q[1]=nil;
    return true,231,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,gW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if w<=252 then
        if w<=251 then
            local s=Q[28](R,E+2);
            local b,c=s<128 and 159 or 278,a[1];
            return b,a[2],c,k,E,J,U,s;
        else
            local s=Q[28](R,E);
            local b,c=s<128 and 168 or 101,a[1];
            return b,a[2],c,s,E,J,U,_;
        end;elseif w<=253 then
        h[J]=U;
        local h=Q[28](R,E);
        local Q,R=not(h<128)and 321 or 163,a[1];
        return Q,a[2],R,k,E,1,h,_;elseif w<=254 then
        local Q,R=k-128+128*E,a[1];
        return 187,a[2],R,Q,2,J,U,_;
    else
        J[U]=x;
        local Q=a[1];
        return 1,a[2],Q,k,E,J,U,_;
    end;
end,bs=function(Q,a,_,R,J)
    if a<=98 then
        local a=Q[28](J,R+2);
        return 128>a and 109 or 37,a;
    else
        return not not(200<_)and 146 or 85,_;
    end;
end,[87]=buffer.readf32,eW=": ",[108]=assert,Js=function(Q,a,_,R,J,x,w)
    if x<=0 then
        local E=128*(w-128);
        local h,U=a-128+16384*R+E,J+3;
        return 189,J,h,R;elseif x<=1 then
        local x,E,h,U=Q[28](J,3+w),16384*(R-128),2097152*(a-128),_-128;
        local Q,a=x%128*128,(x-x%128)*2097152;
        x=h+U+(a+Q+E);
        return 162,J,w+4,x;
    else
        return 102,J+1,w,R;
    end;
end,fW="LPH:",Es=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if a<=40 then
        U(J,E,(Q[22](x,h,_)));
        local a,E=4,(s*h+k)%256;
        Q[73](J,a,(Q[22](E,Q[28](w,b+a),x)));
        a=5;
        local h=(k+E*s)%256;
        Q[73](J,a,(Q[22](x,h,(Q[28](w,b+a)))));
        return 14,b,x,s,k,J,h,6,U,_,R;
    else
        local a,_,R,J,E,h=1+x,45,79,(68+b)%256,Q[1](4),0;
        local x=(R+J*_)%256;
        Q[73](E,h,(Q[22](68,Q[28](w,h+a),x)));
        h=1;
        return 97,a,68,_,R,E,h,(R+x*_)%256,Q[73],Q[28],a+h;
    end;
end,lW=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if R<=309 then
        if R<=308 then
            J[U]=E;
            local J=Q[28](w,s);
            local c,A=not(128>J)and 120 or 233,k[1];
            return c,k[2],A,s,8,J;
        else
            local J,c,A=(U-128)*128+(E-128+x*16384),s+3,k[1];
            return 107,k[2],A,c,J,E;
        end;elseif R<=310 then
        local J,c=Q[28](w,s),s+1;
        Q[55](a,h+b,J,U);
        local Q,a=k[2][4]and 227 or 44,k[1];
        return Q,k[2],a,s,U,E;elseif R<=311 then
        local Q,a,R=E-128+128*x,2+s,k[1];
        return 275,k[2],R,a,U,Q;
    else
        local Q,a,R=(E-128)*128,x-128,_*16384;
        local _,J,x=a+Q+R,s+3,k[1];
        return 230,k[2],x,J,U,_;
    end;
end,[122]=rawset,ts=function(Q,a,_,R,J,x,w,E)
    if w<=74 then
        local h,U,k=J[4],J[5],J[2];
        local s,b=h+U,U<=0;
        local h,U,c=not b,s>=k,s<=k;
        k=b and U or h and c;
        J[4]=s;
        if k then
            return 117,R,x,s;
        else
            return 31,R,x,E;
        end;elseif w<=75 then
        local J,w,w=Q[28](_,R),R+1,Q[1](a);
        Q[55](w,0,J);
        return 15,w,x,E;
    else
        return 162,R,x+1,E;
    end;
end,pT=function(Q,a,_,R,J,x,w,E,h,U)
    if w<=138 then
        if w<=137 then
            local k=Q[28](J,R+2);
            return 128>k and 132 or 110,a,k,_,U;
        else
            local k,s,b=Q[23](R,E%h+1,E%h+2),E+1,1+0;
            local R=s-b;
            return 102,{a,b,J+0,R,nil},k,_,U;
        end;elseif w<=139 then
        local R=Q[28](E,1+x);
        if not(R<128)then
            return 12,a,E,R,U;
        else
            return 108,a,R,_,U;
        end;
    else
        local Q,R,J=a[1],a[5],a[4];
        local x,w=Q+R,R<=0;
        local R,h,k=not w,x>=J,x<=J;
        Q=w and h or R and k;
        a[1]=x;
        if Q then
            return 159,a,E,_,x;
        else
            return 121,a,E,_,U;
        end;
    end;
end,Is=function(Q,a,_,R,J,x,w,E,h)
    if a<=48 then
        if a<=47 then
            local U=_-128+128*R;
            return 104,x+2,U,R;
        else
            local U,k=128*(R-128),w-128;
            local w=J*16384+(U+k);
            return 18,x,3+_,w;
        end;elseif a<=49 then
        local a,J,w,U=Q[28](h,3),16384*(x-128),2097152*(_-128),R-128;
        local h,k=128*(a%128),2097152*(a-a%128);
        return 145,J+h+(k+w+U),4,R;
    else
        return 15,Q[57](_,Q[28](E,x),x+1),_,R;
    end;
end,YT=function(Q,a,_,R,J,x,w,E)
    if R<=194 then
        local h,U,k,s=Q[28](x,3+E),(a-128)*16384,(_-128)*2097152,J-128;
        local Q=h%128*128;
        local J,x=(h-h%128)*2097152+(s+Q)+k+U,4+E;
        return 189,E,w,J;elseif R<=195 then
        local Q=w-128;
        local R=a*128+Q;
        return 105,E+2,R,a;
    else
        return 192==_ and 13 or 100,E,w,a;
    end;
end,cW=function(Q,a,_,R,J,x,w,E)
    if R<=184 then
        local R=Q[28](w,E+1);
        local h,U=not(128<=R)and 20 or 251,a[1];
        return h,a[2],U,E,J,R;
    else
        local R,h,U,k=Q[28](w,3+E),(J-128)*16384,(_-128)*2097152,x-128;
        local Q=128*(R%128);
        local _,J,w=h+(2097152*(R-R%128)+k)+(U+Q),E+4,a[1];
        return 276,a[2],w,J,_,x;
    end;
end,z=function(Q,a,_,R,J,x,w,E,h,U,k)
    if _<=108 then
        if _<=107 then
            a[k]=J;
            local s=Q[28](R,x);
            local b,c=not(s<128)and 17 or 214,h[1];
            return b,h[2],c,6,x,s,U,E,w;
        else
            local s=Q[28](R,1+x);
            local b,c=not(128>s)and 84 or 316,h[1];
            return b,h[2],c,k,x,J,U,s,w;
        end;elseif _<=109 then
        local s=Q[28](R,2+x);
        local b,c=not(128<=s)and 121 or 192,h[1];
        return b,h[2],c,k,x,J,U,E,s;elseif _<=110 then
        local _=U-128;
        local s,b,c=128*E+_,x+2,h[1];
        return 243,h[2],c,k,b,J,s,E,w;
    else
        local _,J=a[4],Q[28](R,x);
        local Q,a=not(128>J)and 13 or 286,h[1];
        return Q,h[2],a,_,x,J,U,E,w;
    end;
end,[101]=bit32.rrotate,js=function(Q,a,_,R,J,x,w,E,h,U)
    if x<=26 then
        if x<=25 then
            local k,s=U[1],Q[28](a,R);
            return not not(128<=s)and 46 or 113,k,s,h,w,R,_;
        else
            local Q=(h-128)*128+(w-128+R*16384);
            return 75,U,E+3,Q,w,R,_;
        end;elseif x<=27 then
        local Q,a,x=U[3],U[2],U[4];
        local k,s=Q+a,a<=0;
        local Q,a,b=not s,k>=x,k<=x;
        x=s and a or Q and b;
        U[3]=k;
        if x then
            return 154,U,E,h,w,R,k;
        else
            return 163,U,E,h,w,R,_;
        end;
    else
        local Q=R-128;
        local a=128*J+Q;
        return 183,U,E,h,2+w,a,_;
    end;
end,rW=function(Q,a,_,R,J,x,w,E)
    if _<=194 then
        E[R]=w;
        local _,R=E[3],Q[28](a,J);
        local w,E=R<128 and 235 or 92,x[1];
        return w,x[2],E,_,R;
    else
        local _=Q[28](a,J);
        local Q,a=not(128>_)and 199 or 265,x[1];
        return Q,x[2],a,3,_;
    end;
end,RW=function(Q,a,_,R,J,x,w,E,h)
    if a<=314 then
        if a<=313 then
            local U,k=1+R,J[1];
            return 107,x,J[2],k,U,w,h,E;
        else
            local U=Q[28](_,R+1);
            local k,s=not(128<=U)and 229 or 21,J[1];
            return k,x,J[2],s,R,w,h,U;
        end;elseif a<=315 then
        local U=Q[28](_,2+R);
        local k,s=not not(128<=U)and 328 or 143,J[1];
        return k,x,J[2],s,R,w,U,E;elseif a<=316 then
        local a=h-128;
        local U,k,s=128*E+a,R+2,J[1];
        return 164,x,J[2],s,k,w,U,E;
    else
        local a,E=Q[88](_,R),4+R;
        local R,U,k,s=Q[88](_,E),E+4,w-w%1,1+0;
        local Q,_={x,nil,s,k-s,a+0},J[1];
        return 19,Q,J[2],_,a,R,h,U;
    end;
end,[118]=string.char,YW=function(Q,a,_,R,J,x,w,E,h)
    if h<=226 then
        if h<=225 then
            local U,k=w+1,x[1];
            return 30,x[2],k,U,R,E;
        else
            local U=Q[28](J,2+w);
            local J,k=U<128 and 177 or 139,x[1];
            return J,x[2],k,w,R,U;
        end;elseif h<=227 then
        Q[126](_,x[2]);
        local Q=x[1];
        return 157,x[2],Q,w,R,E;elseif h<=228 then
        local Q,_=w+1,x[1];
        return 266,x[2],_,Q,R,E;
    else
        local Q,_,J=R-128+a*128,w+2,x[1];
        return 179,x[2],J,_,Q,E;
    end;
end,uW=function(Q,a,_,R,J,x,w,E,h)
    if w<=217 then
        local U,k,s,b=Q[28](R,h+3),(E-128)*16384,2097152*(_-128),J-128;
        local Q=128*(U%128);
        local _,R,J=2097152*(U-U%128)+b+(Q+(k+s)),h+4,a[1];
        return 186,x,a[2],J,R,_;elseif w<=218 then
        local Q,_=x[4],a[1];
        return 98,Q,a[2],_,h,E;
    else
        local Q,_,R=x[3],x[2],x[5];
        local J,w=Q+_,_<=0;
        local U,k,s=not w,J>=R,J<=R;
        _=w and k or U and s;
        x[3]=J;
        if _ then
            k=a[1];
            return 296,x,a[2],k,h,J;
        else
            Q=a[1];
            return 162,x,a[2],Q,h,E;
        end;
    end;
end,ys=function(Q,a,_,R,J,x,w,E,...)
    if a<=13 then
        if a<=12 then
            w[_]=E;
            return 26,x,J,R,w,_;
        else
            return 33,x,J,R+1,w,_;
        end;elseif a<=14 then
        local h=Q[28](x,R+1);
        if not(128>h)then
            return 18,x,J,R,w,h;
        else
            return 10,h,J,R,w,_;
        end;elseif a<=15 then
        Q.p=...;
        local a,h,U=Q.p,Q[97],{};
        local k,s=Q[28](a,h),h+1;
        U[4]=not(k==0);
        k=Q[28](a,s);
        return not not(k>=128)and 25 or 32,a,U,s,k,_;
    else
        local a,h,U,k=Q[28](x,3+R),(w-128)*16384,(_-128)*2097152,E-128;
        local Q,x=128*(a%128),2097152*(a-a%128);
        a=h+k+(Q+U+x);
        return 17,R+4,J,a,w,_;
    end;
end,j=function(Q,a,_,R,J,x,w,E,h,U)
    if E<=31 then
        if E<=30 then
            a[x]=U;
            local a=Q[28](R,J);
            local k,s=not not(128<=a)and 65 or 166,w[1];
            return k,h,w[2],s,J,9,a,_;
        else
            local a=U-128;
            local k,s,b=_*128+a,J+2,w[1];
            return 230,h,w[2],b,s,x,k,_;
        end;elseif E<=32 then
        local a,k=h[1],w[1];
        return 111,a,w[2],k,J,x,U,_;elseif E<=33 then
        local a=U-128;
        local E,k,s=128*_+a,J+2,w[1];
        return 295,h,w[2],s,k,x,E,_;
    else
        local a=Q[28](R,J);
        local Q,_=not(a>=128)and 261 or 184,w[1];
        return Q,h,w[2],_,J,x,U,a;
    end;
end,n=function(Q,a,_,R,J,x,w,E,h)
    if h<=148 then
        local h,U,k,s=Q[28](E,3+x),16384*(J-128),2097152*(_-128),R-128;
        local Q,R=h%128*128,(h-h%128)*2097152;
        local E,h,b=s+U+(R+Q)+k,x+4,w[1];
        return 255,w[2],b,h,a,E;
    else
        local Q=128*(a-128);
        local a,R,E=J-128+16384*_+Q,3+x,w[1];
        return 188,w[2],E,R,a,J;
    end;
end,_W="string",cs=false,[8]=table.pack,[40]=function(Q,Q,a)
    return function()
        local a=1;
        while true do
            if a<=3 then
                if a<=1 then
                    if a<=0 then
                        Q[1][7][Q[1][6]]=(848459*Q[1][7][Q[1][6]]+165119475)%268435456;
                        Q[1][7][Q[1][6]]=(768667*Q[1][7][Q[1][6]]+189998731)%268435456;
                        Q[1][7][Q[1][6]]=(570407*Q[1][7][Q[1][6]]+73608063)%268435456;
                        Q[1][7][Q[1][6]],a=(211725*Q[1][7][Q[1][6]]+103477047)%268435456,7;
                    else
                        Q[1][7][Q[1][6]]=(152069*Q[1][7][Q[1][6]]+184095353)%268435456;
                        Q[1][7][Q[1][6]]=(86847*Q[1][7][Q[1][6]]+84005597)%268435456;
                        Q[1][7][Q[1][6]]=(400979*Q[1][7][Q[1][6]]+56068861)%268435456;
                        Q[1][7][Q[1][6]],a=(472057*Q[1][7][Q[1][6]]+208142699)%268435456,3;
                    end;elseif a<=2 then
                    Q[1][7][Q[1][6]]=(604019*Q[1][7][Q[1][6]]+46838033)%268435456;
                    Q[1][7][Q[1][6]]=(751139*Q[1][7][Q[1][6]]+30366725)%268435456;
                    Q[1][7][Q[1][6]]=(790937*Q[1][7][Q[1][6]]+62627657)%268435456;
                    Q[1][7][Q[1][6]],a=(462783*Q[1][7][Q[1][6]]+220209595)%268435456,5;
                else
                    Q[1][7][Q[1][6]]=(108397*Q[1][7][Q[1][6]]+194598283)%268435456;
                    Q[1][7][Q[1][6]]=(1044717*Q[1][7][Q[1][6]]+93351001)%268435456;
                    Q[1][7][Q[1][6]]=(836025*Q[1][7][Q[1][6]]+126842349)%268435456;
                    Q[1][7][Q[1][6]],a=(839143*Q[1][7][Q[1][6]]+136760747)%268435456,4;
                end;elseif a<=5 then
                if a<=4 then
                    Q[1][7][Q[1][6]]=(249547*Q[1][7][Q[1][6]]+119538853)%268435456;
                    Q[1][7][Q[1][6]]=(33061*Q[1][7][Q[1][6]]+75434843)%268435456;
                    Q[1][7][Q[1][6]]=(147047*Q[1][7][Q[1][6]]+134566209)%268435456;
                    Q[1][7][Q[1][6]],a=(767873*Q[1][7][Q[1][6]]+137156211)%268435456,2;
                else
                    Q[1][7][Q[1][6]]=(30153*Q[1][7][Q[1][6]]+50621175)%268435456;
                    Q[1][7][Q[1][6]]=(1040783*Q[1][7][Q[1][6]]+10360957)%268435456;
                    Q[1][7][Q[1][6]]=(98571*Q[1][7][Q[1][6]]+33262679)%268435456;
                    Q[1][7][Q[1][6]],a=(658751*Q[1][7][Q[1][6]]+202530139)%268435456,6;
                end;elseif a<=6 then
                Q[1][7][Q[1][6]]=(18985*Q[1][7][Q[1][6]]+16100977)%268435456;
                Q[1][7][Q[1][6]]=(271997*Q[1][7][Q[1][6]]+109518265)%268435456;
                Q[1][7][Q[1][6]]=(811189*Q[1][7][Q[1][6]]+268161787)%268435456;
                Q[1][7][Q[1][6]],a=(591129*Q[1][7][Q[1][6]]+43396473)%268435456,0;
            else
                return;
            end;
        end;
    end;
end,x=function(Q,a,_,R,J,x,w,E,h)
    if J<=92 then
        local J=Q[28](w,1+R);
        local Q,R=128>J and 31 or 89,E[1];
        return Q,E[2],R,J;
    else
        h[_]=x;
        local Q=E[1];
        return 198,E[2],Q,a;
    end;
end,[46]=buffer.readu16,tW=function(Q,a,_,R,J,x,w,E,h)
    if _<=298 then
        if _<=297 then
            local U,k=E+1,R[1];
            return 186,R[2],k,U,x,w,J;
        else
            local U=Q[28](a,1+E);
            local k,s=not(U>=128)and 42 or 232,R[1];
            return k,R[2],s,E,x,U,J;
        end;elseif _<=299 then
        local U,k=128*(x-128),h-128;
        local h,s,b=w*16384+(k+U),E+3,R[1];
        return 221,R[2],b,s,h,w,J;elseif _<=300 then
        local _=Q[28](a,2+E);
        local Q,a=not(_<128)and 48 or 257,R[1];
        return Q,R[2],a,E,x,w,_;
    else
        local Q,a=1+E,R[1];
        return 295,R[2],a,Q,x,w,J;
    end;
end,Qs=function(Q,a,_,R,J,x,w,E,h,U,k)
    if _<=29 then
        local s,b=128*(h-128),U-128;
        local c=16384*E+s+b;
        return 223,J,x,3+R,c,a;elseif _<=30 then
        local a=Q[28](w,x+2);
        return not not(a>=128)and 187 or 26,J,x,R,h,a;
    else
        local a,_,x=J[1],U(k),h+R;
        local R=Q[28](w,x);
        return 128>R and 184 or 90,a,_,x,h,R;
    end;
end,PW=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if w then
        if U<=271 then
            local w,b=Q[57](k),Q[57](k);
            E[E[9]]=w;
            E[E[8]]=b;
            b=1+0;
            local c,A={R,b,1-b,nil,k+0},x[1];
            return 219,c,x[2],A,s,w,_;
        else
            local w,b=s+1,x[1];
            return 93,R,x[2],b,w,k,_;
        end;elseif U<=273 then
        local w,b,c=_-128+128*a,s+2,x[1];
        return 93,R,x[2],c,b,k,w;elseif U<=274 then
        local w,U,b,c=Q[28](h,s+3),(_-128)*16384,(a-128)*2097152,J-128;
        local a,J=w%128*128,(w-w%128)*2097152;
        local w,A,p=U+a+c+J+b,s+4,x[1];
        return 230,R,x[2],p,A,k,w;
    else
        E[k]=_;
        E[E[1]]=x[2];
        local a=Q[28](h,s);
        local Q,_=a<128 and 182 or 108,x[1];
        return Q,R,x[2],_,s,15,a;
    end;
end,ws=function(Q)
    return true,220,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[13]=table.insert,yW=function(Q,a,_,R,J,x,w,E)
    if a<=154 then
        if a<=153 then
            local h,U,k,s=Q[28](x,3+E),(_-128)*16384,2097152*(R-128),J-128;
            local Q,x=h%128*128,2097152*(h-h%128);
            local h,b,c=Q+(k+U)+x+s,4+E,w[1];
            return 2,215,w[2],c,b,h;
        else
            local Q=(_-128)*128;
            local x,h,U=R-128+(Q+J*16384),3+E,w[1];
            return 2,186,w[2],U,h,x;
        end;elseif a<=155 then
        local Q,x=(_-128)*128,R-128;
        local R,h,U=J*16384+(Q+x),3+E,w[1];
        return 2,212,w[2],U,h,R;elseif a<=156 then
        local Q,a=1+E,w[1];
        return 2,215,w[2],a,Q,_;
    else
        return 1;
    end;
end,LW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if E<=293 then
        if E<=292 then
            w[w[2]]=k;
            local k=R[1];
            return 252,R[2],k,J,x,h,_,a;
        else
            local k,s=1+J,R[1];
            return 77,R[2],s,k,x,h,_,a;
        end;elseif E<=294 then
        local k=Q[28](U,J+2);
        local s,b=not not(128<=k)and 191 or 62,R[1];
        return s,R[2],b,J,x,h,_,k;elseif E<=295 then
        w[x]=h;
        local w=Q[28](U,J);
        local E,k=w<128 and 22 or 196,R[1];
        return E,R[2],k,J,1,w,_,a;
    else
        local _=Q[28](U,J);
        local Q,w=128>_ and 61 or 211,R[1];
        return Q,R[2],w,J,x,h,_,a;
    end;
end,JW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if k then
        if a<=205 then
            local k=Q[28](J,_+2);
            local s,b=128>k and 74 or 174,h[1];
            return s,w,h[2],b,_,U,E,k,R;
        else
            local k,s,b,c=Q[28](J,3+_),(E-128)*16384,(x-128)*2097152,R-128;
            local A,p=k%128*128,(k-k%128)*2097152;
            local k,S,W=b+(s+c)+(p+A),_+4,h[1];
            return 212,w,h[2],W,S,U,k,x,R;
        end;elseif a<=207 then
        local k,s=Q[88](J,_),4+_;
        local b=k/2;
        if not(k%2==0)then
            local k=h[1];
            return 317,w,h[2],k,s,b,E,x,R;
        else
            local k=h[1];
            return 326,w,h[2],k,s,U,E,b,R;
        end;elseif a<=208 then
        local a,k=w[3],h[1];
        return 279,a,h[2],k,_,U,E,x,R;
    else
        local a=Q[28](J,2+_);
        local Q,R=128>a and 69 or 324,h[1];
        return Q,w,h[2],R,_,U,E,x,a;
    end;
end,[22]=bit32.bxor,Fs=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if _<=126 then
        J(a,w,(Q[22](R,h(b,c),x)));
        local _=1;
        Q[73](a,_,(Q[22]((E*x+s)%256,Q[28](b,k+_),R)));
        return 15,Q[75](a,U),w,x,J,h;
    else
        Q[73](a,w,(Q[22](R,Q[28](U,k+w),x)));
        local _,J=2,(s+b*x)%256;
        Q[73](a,_,(Q[22](R,Q[28](U,_+k),J)));
        _=3;
        return 40,k,_,(b*J+s)%256,Q[73],(Q[28](U,k+_));
    end;
end,h=function(Q,a,_,R,J,x,w,E,h)
    if R<=139 then
        if R<=138 then
            local U,k,s=w-128+128*h,x+2,_[1];
            return 310,_[2],s,k,U,h,E;
        else
            local U,k,s,b=Q[28](J,3+x),(h-128)*16384,(E-128)*2097152,a-128;
            local a,c,A=128*(U%128)+(U-U%128)*2097152+k+(s+b),x+4,_[1];
            return 93,_[2],A,c,w,a,E;
        end;elseif R<=140 then
        local a,U=x+1,_[1];
        return 270,_[2],U,a,w,h,E;elseif R<=141 then
        local a=Q[28](J,1+x);
        local Q,R=a<128 and 249 or 327,_[1];
        return Q,_[2],R,x,w,h,a;
    else
        local Q=w-128;
        local a,R,J=128*h+Q,2+x,_[1];
        return 307,_[2],J,R,a,h,E;
    end;
end,IT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c,A)
    if s<=224 then
        a(x,_,(Q[22](A,U,(b(R,k)))));
        local k,p=4,(J*A+h)%256;
        Q[73](x,k,(Q[22](p,U,(Q[28](R,k+w)))));
        k=5;
        local S=(h+J*p)%256;
        return 203,E,w,c,J,h,x,k,S,Q[73],(Q[22](U,S,(Q[28](R,w+k))));elseif s<=225 then
        local R,U,k,s,p=Q[95],(232+w)%256,Q[1](c),c-1,1+0;
        return 140,{0-p,E,nil,s+0,p},U,232,R,45,79,k,A,a,b;
    else
        return not(179>=h)and 99 or 205,E,w,c,J,h,x,_,A,a,b;
    end;
end,PT=function(Q,a,_,R,J,x,w)
    if R<=228 then
        if R<=227 then
            local E=w+1;
            local h=Q[28](x,E);
            return not(h<128)and 193 or 16,E,h,a,_;
        else
            local x=Q[28](a,J+1);
            if not(128>x)then
                return 61,w,J,a,x;
            else
                return 28,w,J,x,_;
            end;
        end;elseif R<=229 then
        return not(135<_)and 6 or 130,w,J,a,_;
    else
        return _~=171 and 119 or 38,w,J,a,_;
    end;
end,[63]=buffer.len,aT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if k<=142 then
        if k<=141 then
            local A=Q[28](_,c+1);
            return not(128<=A)and 122 or 68,R,c,s,A,x,a,w,U,b,h,J;
        else
            local A=2*(s-1);
            R[2+A]=Q[125](_,3);
            R[A+1]=Q[70](_,2);
            return 96,R,c,s,E,x,a,w,U,b,h,J;
        end;elseif k<=143 then
        local k,A,p,S,W,v=1+c,45,79,(R+73)%256,Q[1](4),0;
        local D=(A*S+p)%256;
        Q[73](W,v,(Q[22](D,Q[28](_,v+k),73)));
        v=1;
        return 128,k,73,s,A,p,W,v,(D*A+p)%256,Q[73],Q[28],k+v;
    else
        local _=Q[28](w,2);
        return not(128<=_)and 237 or 49,R,c,_,E,x,a,w,U,b,h,J;
    end;
end,sW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if E<=221 then
        if E<=220 then
            local s,b,c,A=Q[28](w,3+x),(R-128)*16384,2097152*(h-128),J-128;
            local J,p=s%128*128,2097152*(s-s%128);
            local s,S,W=A+J+(c+(b+p)),4+x,U[1];
            return 194,U[2],W,a,S,s,h;
        else
            k[a]=_;
            local J=Q[28](w,x);
            local k,s=not not(J>=128)and 81 or 140,U[1];
            return k,U[2],s,J,x,R,h;
        end;elseif E<=222 then
        local J=Q[28](w,2+x);
        local Q,w=not(J<128)and 291 or 43,U[1];
        return Q,U[2],w,a,x,R,J;elseif E<=223 then
        local Q=a-128;
        local J,w,E=_*128+Q,2+x,U[1];
        return 241,U[2],E,J,w,R,h;
    else
        local Q=R-128;
        local _,R,J=128*h+Q,x+2,U[1];
        return 50,U[2],J,a,R,_,h;
    end;
end,q=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if w<=26 then
        if w<=25 then
            local c=128*(J-128);
            local A,p,S=a-128+16384*E+c,U+3,x[1];
            return 253,x[2],S,b,p,A,a;
        else
            local E=Q[28](_,U+2);
            local c,A=not(128<=E)and 15 or 167,x[1];
            return c,x[2],A,b,U,J,E;
        end;elseif w<=27 then
        local E,c=U+1,x[1];
        return 305,x[2],c,b,E,J,a;elseif w<=28 then
        local w=(b*U+h)%256;
        Q[73](_,J,(Q[22](w,Q[28](k,s+J),R)));
        local _=x[1];
        return 236,x[2],_,w,U,J,a;
    else
        local _,R=s[s[8]],s[s[10]];
        _[0]=s[s[14]];
        R[0]=s[s[13]];
        Q[94](_,b);
        Q[94](R,b);
        _=x[1];
        return 157,x[2],_,b,U,J,a;
    end;
end,Ls=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if k<=72 then
        return 134,a-4294967296,b,x;
    else
        J(h,b,(Q[22](E(s,U),a,x)));
        local J,E=2,(w+x*R)%256;
        Q[73](h,J,(Q[22](Q[28](s,_+J),a,E)));
        J=3;
        local x=(E*R+w)%256;
        Q[73](h,J,(Q[22](Q[28](s,_+J),a,x)));
        return 106,a,4,x*R+w;
    end;
end,DW=function(Q,a,_,R,J,x,w,E)
    if J<=323 then
        local h,U=1+_,x[1];
        return 260,x[2],U,h,R;elseif J<=324 then
        local J,h,U,k=Q[28](E,3+_),(R-128)*16384,(a-128)*2097152,w-128;
        local Q,E=128*(J%128),(J-J%128)*2097152;
        local J,s,b=Q+(h+(k+U+E)),4+_,x[1];
        return 275,x[2],b,s,J;
    else
        local Q,J=128*(R-128),a-128;
        local a,R,E=Q+(w*16384+J),3+_,x[1];
        return 77,x[2],E,R,a;
    end;
end,O={},[109]=pcall,[96]=bit32.countrz,_=function(Q,a,_,R,J,x,w,E,h,U,k)
    if h<=124 then
        if h<=123 then
            local s=128*(J-128);
            local b,c,A=_-128+(s+16384*a),3+R,x[1];
            return 276,x[2],A,c,k,b;
        else
            local s=U[U[8]];
            s[0]=U[U[9]];
            Q[94](s,w);
            s=x[1];
            return 157,x[2],s,R,k,J;
        end;elseif h<=125 then
        local w,U,s,b=Q[28](E,R+3),16384*(J-128),2097152*(_-128),a-128;
        local a,c,A=w%128*128+(w-w%128)*2097152+b+(U+s),4+R,x[1];
        return 114,x[2],A,c,k,a;elseif h<=126 then
        local a=Q[28](E,R);
        local Q,w=not(a<128)and 85 or 116,x[1];
        return Q,x[2],w,R,2,a;
    else
        local Q=J-128;
        local a,J,w=128*_+Q,R+2,x[1];
        return 60,x[2],w,J,k,a;
    end;
end,ns=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if J<=128 then
        E(x,_,(Q[22](b,h,(s(R,k)))));
        local _,J=2,(c+h*U)%256;
        Q[73](x,_,(Q[22](b,J,(Q[28](R,a+_)))));
        _=3;
        Q[73](x,_,(Q[22](b,(U*J+c)%256,(Q[28](R,a+_)))));
        return 15,(Q[87](x,w));
    else
        return U==Q[23](a,1+c%w,c%w+2)and 2 or 102,a;
    end;
end,[76]=unpack,ls=function(Q,a,_,R,J,x,w,E)
    if w<=82 then
        if w<=81 then
            local h,U,k=(J-128)*128,E-128,16384*a;
            local a=U+h+k;
            return 225,3+x,a,R,E;
        else
            local a=Q[28](_,1+x);
            return not(128>a)and 98 or 86,x,J,R,a;
        end;elseif w<=83 then
        local a=Q[28](E,x);
        return not(128>a)and 139 or 118,x,J,a,E;
    else
        return not(24>=E)and 112 or 166,x,J,R,E;
    end;
end,[56]=bit32.bnot,H="n",Xs=function(Q,a,_,R,J,x,w)
    if _<=5 then
        local _,E,h,U=J+1,(131+a)%256,Q[1](1),0;
        Q[73](h,U,(Q[22]((45*E+79)%256,131,(Q[28](R,_+U)))));
        return 15,-Q[28](h,x);
    else
        local _,x,E,h=1+J,(196+a)%256,Q[1](1),0;
        Q[73](E,h,(Q[22]((x*45+79)%256,Q[28](w,_+h),196)));
        return 15,not(Q[28](E,R)==176);
    end;
end,X=function(Q,a,_,R,J,x,w,E)
    if J<=10 then
        local J,h,U,k=Q[28](x,3+_),16384*(R-128),(a-128)*2097152,w-128;
        local a,s=128*(J%128),(J-J%128)*2097152;
        local J,b,c=U+h+(a+k)+s,4+_,E[1];
        return 307,E[2],c,b,J,w;
    else
        local a=Q[28](x,_+1);
        local Q,J=not(128>a)and 35 or 134,E[1];
        return Q,E[2],J,_,R,a;
    end;
end,CW=function(Q,Q,a,_,R,J,x,w)
    if R<=262 then
        if R<=261 then
            local E,h=1+x,_[1];
            return 193,_[2],h,E,w,a;
        else
            local E=(a-128)*128;
            local h,U,k=Q-128+(16384*J+E),x+3,_[1];
            return 70,_[2],k,U,w,h;
        end;elseif R<=263 then
        local J=(w-128)*128;
        local E,h,U=a-128+(Q*16384+J),3+x,_[1];
        return 266,_[2],U,h,E,a;elseif R<=264 then
        local Q,R=x+1,_[1];
        return 255,_[2],R,Q,w,a;
    else
        local Q,R=1+x,_[1];
        return 308,_[2],R,Q,w,a;
    end;
end,Ts=function(Q,a,_,R,J,x,w,E,h)
    if _<=63 then
        if _<=62 then
            local U,k,s,b=Q[28](R,w+3),16384*(a-128),(E-128)*2097152,x-128;
            local c,A=128*(U%128),(U-U%128)*2097152;
            U=c+s+(b+A+k);
            return 183,J,w+4,U,x;
        else
            local U=Q[28](R,h+2);
            return not not(128<=U)and 70 or 29,J,w,a,U;
        end;elseif _<=64 then
        local _,U,k,s=Q[28](R,h+3),(a-128)*16384,2097152*(E-128),x-128;
        local Q,R=128*(_%128),2097152*(_-_%128);
        local _,E=U+Q+R+(k+s),h+4;
        return 56,J,w,_,x;
    else
        return 168,J[1],w,a,x;
    end;
end,gs=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if _<=37 then
        if _<=36 then
            local A=x-128;
            local p,S=128*c+A,2+E;
            return 101,h,c,R,p,a,s,w,J,U,b,k;
        else
            local A,p,S,W=Q[28](w,3+c),16384*(E-128),(x-128)*2097152,a-128;
            local v=128*(A%128)+((A-A%128)*2097152+(p+S)+W);
            return 142,h,4+c,R,v,a,s,w,J,U,b,k;
        end;elseif _<=38 then
        local _,A,p,S,W=c+1,45,79,(81+h)%256,0;
        return 126,_,81,A,E,p,Q[1](2),W,(S*A+p)%256,Q[73],Q[28],W+_;
    else
        local _=c+1;
        local h=Q[28](x,_);
        return not(128>h)and 150 or 79,_,h,R,E,a,s,w,J,U,b,k;
    end;
end,[116]=typeof,UW=function(Q,a,_,R,J,x,w)
    if R<=170 then
        if R<=169 then
            local E=Q[28](w,a+1);
            local h,U=not(128<=E)and 58 or 294,x[1];
            return h,x[2],U,E,J;
        else
            local E=Q[28](w,a+1);
            local h,U=not(E<128)and 165 or 303,x[1];
            return h,x[2],U,E,J;
        end;elseif R<=171 then
        local E=Q[28](w,a+2);
        local h,U=not(E<128)and 39 or 25,x[1];
        return h,x[2],U,_,E;elseif R<=172 then
        local _=Q[28](w,2+a);
        local R,E=not not(_>=128)and 216 or 52,x[1];
        return R,x[2],E,_,J;
    else
        local _=Q[28](w,a+2);
        local Q,a=not(128<=_)and 299 or 12,x[1];
        return Q,x[2],a,_,J;
    end;
end,U=function(Q,...)
    (...)[...]=nil;
end,ZT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if x<=221 then
        if x<=220 then
            local A=U[0][w];
            local w,U,p=a[1][A],a[2],0;
            local a=U[5];
            local S,W=Q[28](a,w),w+1;
            if not not(S<=124)then
                return 164,E,A,w,p,a,S,s,J,b;
            else
                return 226,E,A,w,U,p,a,S,J,b;
            end;
        else
            local a=_-128+R*128;
            return 191,E,2+c,a,R,k,h,s,J,b;
        end;elseif x<=222 then
        local a,x,w,U=Q[28](k,_+3),(R-128)*16384,2097152*(h-128),s-128;
        local A=a%128*128;
        local p=2097152*(a-a%128)+(A+x+(w+U));
        return 225,E,c,4+_,p,k,h,s,J,b;
    else
        local a,J,x,w=(21+c)%256,Q[1](R),R-1,1+0;
        local Q=0-w;
        return 88,{E,w,x+0,Q,nil},a,_,21,k,h,45,79,J;
    end;
end,nW=function(Q,a,_,R,J,x,w,E,h)
    if _<=9 then
        if _<=8 then
            local U,k,s,b=Q[28](R,3+a),16384*(E-128),(x-128)*2097152,J-128;
            local J=128*(U%128)+(s+((U-U%128)*2097152+k))+b;
            return 11,w,R,a+4,J;
        else
            return 3,w[3],R,a,E;
        end;elseif _<=10 then
        local _=E-128;
        local J=R*128+_;
        return 17,w,2+a,J,E;
    else
        local _=E-51604;
        local J=Q[57](_);
        h[6]=J;
        local Q=1+0;
        local x=1-Q;
        return 26,{_+0,x,w,nil,Q},R,a,J;
    end;
end,vW=function(Q,a,_,R,J,x,w,E,h,U)
    if J then
        if a<=318 then
            local J,k,s=_[2],_[4],_[5];
            local b,c=J+k,k<=0;
            local k,A,p=not c,b>=s,b<=s;
            s=c and A or k and p;
            _[2]=b;
            if s then
                J=w[1];
                return 207,_,w[2],J,R,U,b;
            else
                c=w[1];
                return 208,_,w[2],c,R,U,E;
            end;
        else
            local J,k=_[1],w[1];
            return 147,J,w[2],k,E,R,E;
        end;elseif a<=320 then
        U[h]=E;
        local J=w[1];
        return 258,_,w[2],J,R,U,E;elseif a<=321 then
        local a=Q[28](x,R+1);
        local J,k=128>a and 38 or 88,w[1];
        return J,_,w[2],k,R,U,a;
    else
        local a,J,k,s=Q[28](x,3+R),(U-128)*16384,(h-128)*2097152,E-128;
        local Q,x,h=a%128*128+(a-a%128)*2097152+(s+k+J),R+4,w[1];
        return 107,_,w[2],h,x,Q,E;
    end;
end,aW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if k<=165 then
        if k<=164 then
            R[a]=_;
            R[R[2]]=J;
            local R=Q[28](E,h);
            local s,b=128>R and 202 or 204,w[1];
            return s,w[2],b,12,h,R,x;
        else
            local R=Q[28](E,h+2);
            local s,b=not(128<=R)and 154 or 217,w[1];
            return s,w[2],b,J,h,a,R;
        end;elseif k<=166 then
        local R,s=h+1,w[1];
        return 194,w[2],s,J,R,a,x;elseif k<=167 then
        local R,k,s,b=Q[28](E,h+3),(a-128)*16384,2097152*(_-128),U-128;
        local Q,_=128*(R%128),(R-R%128)*2097152;
        local R,E,U=k+s+(_+(b+Q)),4+h,w[1];
        return 310,w[2],U,J,E,R,x;
    else
        local Q,_=h+1,w[1];
        return 241,w[2],_,J,Q,a,x;
    end;
end,[79]=coroutine.isyieldable,[31]=buffer.writeu16,[10]=type,dT=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if h<=232 then
        if h<=231 then
            local b=1+k;
            local c,A,A=Q[28](U,b),b+1,2+k;
            b=Q[28](U,A);
            return not(128<=b)and 103 or 93,c,A,b,U,R,a,J,E,x;
        else
            local b,c,A,p,S,W=1+k,45,79,(112+_)%256,Q[1](8),0;
            local v=(p*c+A)%256;
            Q[73](S,W,(Q[22](112,Q[28](s,W+b),v)));
            return 24,b,112,w,c,A,S,1,(A+v*c)%256,Q[73];
        end;elseif h<=233 then
        return 81<U and 3 or 157,_,k,w,U,R,a,J,E,x;
    else
        local w=Q[28](U,1+_);
        return not not(128<=w)and 30 or 238,_,k,w,U,R,a,J,E,x;
    end;
end,ET=function(Q,a,_,R,J,x,w)
    if w<=216 then
        local w=Q[28](x,R+1);
        return not(w<128)and 180 or 221,R,J,w;
    else
        local w,E,h,U=Q[28](x,R+3),(J-128)*16384,(_-128)*2097152,a-128;
        local Q=128*(w%128)+(w-w%128)*2097152+(U+(h+E));
        return 191,R+4,Q,_;
    end;
end,Ys=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if U<=14 then
        local c=(h*b+k)%256;
        Q[73](s,a,(Q[22](J,c,(Q[28](R,E+a)))));
        local A,p=7,(c*h+k)%256;
        Q[73](s,A,(Q[22](J,Q[28](R,A+E),p)));
        return 55,J,8,k+h*p,256;elseif U<=15 then
        x[w]=E;
        return 94,J,b,a,_;
    else
        return 225,J+1,b,a,_;
    end;
end,[85]=buffer.readbits,qs=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if x<=22 then
        if x<=21 then
            return not not(w<242)and 186 or 231,h,U,_,s,b,R,J;
        else
            return 15,h[2],_,_,s,b,R,J;
        end;elseif x<=23 then
        local x=_+1;
        local c=Q[28](k,x);
        return not not(128<=c)and 136 or 125,h,x,c,s,b,R,J;
    else
        R(E,s,(Q[22](Q[28](k,s+U),b,_)));
        local R,J=2,(b*a+w)%256;
        Q[73](E,R,(Q[22](J,_,(Q[28](k,U+R)))));
        R=3;
        local x=(w+a*J)%256;
        return 201,h,U,_,R,x,Q[73],(Q[22](Q[28](k,U+R),x,_));
    end;
end,[90]=coroutine.yield,Ss=function(Q,a,_,R,J,x,w,E)
    if _<=123 then
        if _<=122 then
            local h=w-128;
            local U=J*128+h;
            return 18,E,2+a,U,R;
        else
            local h=Q[28](J,a+2);
            return not not(h>=128)and 200 or 177,E,a,w,h;
        end;elseif _<=124 then
        local Q,_,J=x[4],x[1],x[5];
        local h,U=Q+_,_<=0;
        local Q,k,s=not U,h>=J,h<=J;
        _=U and k or Q and s;
        x[4]=h;
        if _ then
            return 236,E,a,w,h;
        else
            return 198,E,a,w,R;
        end;
    else
        return 50,1+E,a,w,R;
    end;
end,Us=function(Q,a,_,R,J,x,w,E,h)
    if E<=26 then
        if E<=25 then
            local U=Q[28](x,R+1);
            return U<128 and 22 or 28,R,U,a;
        else
            local U,k,s=w[2],w[5],w[1];
            local b,c=U+k,k<=0;
            local U,k,A=not c,b>=s,b<=s;
            s=c and k or U and A;
            w[2]=b;
            if s then
                return 23,R,b,a;
            else
                return 9,R,J,a;
            end;
        end;elseif E<=27 then
        local w=128*(a-128);
        local a=_-128+(w+h*16384);
        return 12,R+3,J,a;
    else
        local a=Q[28](x,R+2);
        return not(128>a)and 8 or 0,R,J,a;
    end;
end,bW=true,[89]=coroutine.create,[91]=tostring,kW=function(Q,a)
    return Q[76](a,1,a[Q.H]);
end,Rs=function(Q,Q,a,_,R,J,x,w)
    if a<=86 then
        if a<=85 then
            return not not(J<=187)and 10 or 196,Q,R,x;
        else
            local J=R-128;
            local E=w*128+J;
            return 142,Q+2,E,x;
        end;elseif a<=87 then
        return not(w<=21)and 84 or 211,Q,R,x;
    else
        local a,J,w=_[4],_[2],_[3];
        local E,h=a+J,J<=0;
        local J,U,k=not h,E>=w,E<=w;
        a=h and U or J and k;
        _[4]=E;
        if a then
            return 77,Q,R,E;
        else
            return 25,Q,R,x;
        end;
    end;
end,ss=function(Q,a,_,R,J,x,w,E,h)
    if w<=11 then
        if w<=10 then
            local U,k=J[5],1+J[6][h];
            local J=Q[28](U,k);
            return not(J>=128)and 76 or 7,_,h,U,k,J,x;
        else
            return 15,_[1],a,a,E,R,x;
        end;elseif w<=12 then
        local J=Q[28](R,a+2);
        if not(J>=128)then
            return 53,_,h,a,E,J,x;
        else
            return 64,_,h,a,E,R,J;
        end;
    else
        local J=a+1;
        local a=Q[28](R,J);
        return a<128 and 17 or 234,_,J,a,E,R,x;
    end;
end,QT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if b<=206 then
        if b<=205 then
            return not not(k>165)and 151 or 229,w,x,s,k;
        else
            local A=Q[28](_,x+1);
            return 128>A and 195 or 35,w,x,A,k;
        end;elseif b<=207 then
        local b=Q[28](x,1+s);
        if not not(128<=b)then
            return 235,w,x,s,b;
        else
            return 36,w,b,s,k;
        end;
    else
        E(R,a,(Q[22](U(s,h),c,x)));
        local a,E=2,(k+c*_)%256;
        Q[73](R,a,(Q[22](E,Q[28](s,w+a),x)));
        a=3;
        Q[73](R,a,(Q[22]((k+_*E)%256,x,(Q[28](s,a+w)))));
        return 15,Q[88](R,J),x,s,k;
    end;
end,Ws=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if J<=67 then
        if J<=66 then
            a(E,x,(Q[22](k,w(s,x+R),U)));
            local a=11;
            Q[73](E,a,(Q[22](U,(k*h+_)%256,(Q[28](s,a+R)))));
            return 15,Q[6](Q[87](E,b),Q[87](E,4),(Q[87](E,8))),U,b,_,E;
        else
            local a=b-128+s*128;
            return 83,R,U+2,a,_,E;
        end;elseif J<=68 then
        local a=Q[28](s,U+2);
        return not not(128<=a)and 32 or 48,R,U,b,a,E;
    else
        local a=Q[28](U,2+s);
        return not not(a>=128)and 1 or 33,R,U,b,_,a;
    end;
end,[42]=buffer.copy,Zs=function(Q,a,_,R,J,x,w)
    if w<=44 then
        local E=128*(x-128);
        local h=J-128+(16384*a+E);
        return 83,3+_,h;elseif w<=45 then
        return not(204>=a)and 39 or 179,_,x;
    else
        local a=Q[28](R,1);
        return not(128>a)and 144 or 181,a,x;
    end;
end,MT=function(Q,a,_,R,J,x,w,E,h)
    if w<=236 then
        if w<=235 then
            local U=Q[28](a,2+E);
            if not(U<128)then
                return 219,_,a,U;
            else
                return 175,_,U,R;
            end;
        else
            J[h]=Q[22](_,h*x);
            return 124,_,a,R;
        end;elseif w<=237 then
        local Q,J=(_-128)*128,a-128;
        return 145,16384*x+(Q+J),3,R;
    else
        local Q=a-128;
        local a=128*x+Q;
        return 75,_+2,a,R;
    end;
end,s=function(Q,a,_,R,J,x,w,E,h)
    if h<=15 then
        local h,U,k=(x-128)*128,w-128,16384*J;
        local J,s,b=U+h+k,E+3,R[1];
        return 310,R[2],b,s,J,w;
    else
        a[x]=w;
        local a=Q[28](_,E);
        local Q,_=not(128>a)and 240 or 301,R[1];
        return Q,R[2],_,E,11,a;
    end;
end,[55]=buffer.fill,Ps=function(Q,a,_,R,J,x,w,E)
    if R<=52 then
        if R<=51 then
            local h=J-128;
            local U=128*E+h;
            return 50,2+x,U,w,a,_;
        else
            local E=Q[28](a,2+J);
            return not(E>=128)and 44 or 188,x,J,w,a,E;
        end;elseif R<=53 then
        local Q,R=128*(w-128),_-128;
        local E,h=16384*a+(Q+R),J+3;
        return 56,x,J,E,a,_;
    else
        local Q=a-128;
        local a=_*128+Q;
        return 162,x,J,w+2,a,_;
    end;
end,WW=function(Q,a,_,R,J,x,w,E)
    if x<=287 then
        local x=128*(E-128);
        local E,h,U=w-128+(16384*R+x),3+J,_[1];
        return 60,_[2],U,h,E;
    else
        local R=Q[28](a,J+1);
        local Q,a=not not(R>=128)and 150 or 78,_[1];
        return Q,_[2],a,J,R;
    end;
end,[66]=table.clear,[105]=buffer.readstring,[23]=string.sub,VW=function(Q,a,_,R,J,x,w,E,h)
    if x<=289 then
        local U=Q[28](h,1+J);
        local k,s=not not(128<=U)and 109 or 238,R[1];
        return k,R[2],s,J,_,U,w;elseif x<=290 then
        local x=Q[28](h,2+J);
        local U,k=not not(x>=128)and 115 or 213,R[1];
        return U,R[2],k,J,_,a,x;
    else
        local x,U,k,s=Q[28](h,J+3),(_-128)*16384,2097152*(E-128),a-128;
        local Q=128*(x%128);
        local _,E,h=s+2097152*(x-x%128)+(U+(k+Q)),J+4,R[1];
        return 305,R[2],h,E,_,a,w;
    end;
end,Hs=function(Q,Q)
    return Q%4294967296;
end,NW=function(Q,a,_,R,J,x,w,E,h)
    if J<=247 then
        if J<=246 then
            local U=_-128;
            local k,s,b=128*w+U,2+a,h[1];
            return 305,h[2],b,s,k,w;
        else
            local U=128*(w-128);
            local k,s,b=E-128+(U+16384*x),a+3,h[1];
            return 30,h[2],b,s,_,k;
        end;elseif J<=248 then
        local x=_-128;
        local U,k,s=128*w+x,2+a,h[1];
        return 284,h[2],s,k,U,w;elseif J<=249 then
        local J,x,U=w-128+128*E,a+2,h[1];
        return 114,h[2],U,x,_,J;
    else
        local J=Q[28](R,1+a);
        local Q,R=not not(J>=128)and 106 or 142,h[1];
        return Q,h[2],R,a,_,J;
    end;
end,gT=function(Q,a,_,R,J,x,w,E,h,U,k)
    if _<=213 then
        if _<=212 then
            local s=R%256;
            Q[73](J,a,(Q[22](Q[28](U,w+a),s,h)));
            local R,b=7,(E*s+k)%256;
            Q[73](J,R,(Q[22](Q[28](U,w+R),h,b)));
            R,s=Q[88](J,x),Q[88](J,4);
            if 0==s then
                return 15,R,h,U;
            else
                return 165,R,s,U;
            end;
        else
            local R,J=U-128+E*128,h+2;
            return 189,w,h,R;
        end;elseif _<=214 then
        local _=Q[28](a,h);
        return 128>_ and 107 or 82,w,h,_;
    else
        local a=Q:m(x,w);
        Q[U]=a;
        return 199,a,h,U;
    end;
end,qT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if R<=201 then
        h(a,x,s);
        local R,x=4,(b*U+J)%256;
        Q[73](a,R,(Q[22](x,_,(Q[28](k,R+E)))));
        R=5;
        local b=(J+U*x)%256;
        Q[73](a,R,(Q[22](b,Q[28](k,E+R),_)));
        return 212,E,_,U,J,a,6,U*b+J,h,s,w;
    else
        local a,R,J,x,w,h=_+1,45,79,(E+190)%256,Q[1](4),0;
        local _=(x*R+J)%256;
        Q[73](w,h,(Q[22](Q[28](k,h+a),190,_)));
        h=1;
        return 208,a,190,R,J,w,h,(J+R*_)%256,Q[73],Q[28],h+a;
    end;
end,EW=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if w<=257 then
        if w<=256 then
            local b,c=E[3],a[1];
            return 6,b,a[2],c,x,U,h,s,R;
        else
            local b=128*(s-128);
            local c,A,p=R-128+16384*J+b,3+x,a[1];
            return 320,E,a[2],p,A,U,h,c,R;
        end;elseif w<=258 then
        local J,b,c=E[1],E[2],E[5];
        local A,p=J+b,b<=0;
        local J,S,W=not p,A>=c,A<=c;
        b=p and S or J and W;
        E[1]=A;
        if b then
            S=a[1];
            return 234,E,a[2],S,x,U,A,s,R;
        else
            c=a[1];
            return 256,E,a[2],c,x,U,h,s,R;
        end;elseif w<=259 then
        local J=Q[28](_,x+2);
        local w,b=J<128 and 263 or 95,a[1];
        return w,E,a[2],b,x,U,h,s,J;
    else
        k[U]=h;
        local J=Q[28](_,x);
        local Q,_=128>J and 36 or 314,a[1];
        return Q,E,a[2],_,x,5,J,s,R;
    end;
end,Ms=function(Q,a,_,R,J,x,w,E,h)
    if J<=59 then
        local U,k=(w-128)*128,x-128;
        local s=U+(_*16384+k);
        return 191,3+R,s,x,h,a;elseif J<=60 then
        local J=128*(x-128);
        local U=_-128+(J+16384*E);
        return 105,R,w+3,U,h,a;
    else
        local _=Q[28](h,x+2);
        if not(_<128)then
            return 62,R,w,x,h,_;
        else
            return 152,R,w,x,_,a;
        end;
    end;
end,[103]=function(Q,Q,a,a,a)
    return function()
        local a=0;
        while true do
            if a<=0 then
                Q[1][7][Q[1][6]]=(282421*Q[1][7][Q[1][6]]+107231613)%268435456;
                Q[1][7][Q[1][6]],a=(121489*Q[1][7][Q[1][6]]+255046097)%268435456,1;
            else
                return;
            end;
        end;
    end;
end,_s=function(Q,a,_,R,J,x,w,E)
    if R<=108 then
        if R<=107 then
            return 142,J,1+E,a;
        else
            local h=a-128;
            local U,k=_*128+h,2+E;
            return 56,J,E,U;
        end;elseif R<=109 then
        local R,h=(a-128)*128,_-128;
        local U=x*16384+R+h;
        return 142,J,E+3,U;
    else
        local R,x,h,U=Q[28](a,3+J),(E-128)*16384,2097152*(w-128),_-128;
        local Q=R%128*128;
        local _=(R-R%128)*2097152+x+h+Q+U;
        return 50,J+4,_,a;
    end;
end,[39]=coroutine.close,As=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if E<=116 then
        if E<=115 then
            Q[73](J,x,(Q[22](a,Q[28](s,x+h),b)));
            local c,A=2,(U*a+k)%256;
            Q[73](J,c,(Q[22](b,Q[28](s,h+c),A)));
            c=3;
            return 210,h,b,U,c,(U*A+k)%256,Q[73],(Q[28](s,h+c));
        else
            local k=U-128;
            local c=128*s+k;
            return 225,h,b+2,c,x,a,R,w;
        end;elseif E<=117 then
        local E=(x+h*J)%256;
        Q[73](a,R,(Q[22](E,_,(Q[28](s,b+R)))));
        return 74,E,b,U,x,a,R,w;
    else
        local Q=1+b;
        return 56,h,b,U,x,a,R,w;
    end;
end,iW=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if R<=211 then
        if R<=210 then
            local b=Q[28](U,a+2);
            local c,A=128>b and 112 or 153,h[1];
            return c,E,h[2],A,a,s,k,b;
        else
            local b=Q[28](U,1+a);
            local U,c=not(128>b)and 306 or 45,h[1];
            return U,E,h[2],c,a,s,k,b;
        end;elseif R<=212 then
        x[s]=k;
        local U,b=Q[57](_),Q[57](_);
        x[x[16]]=U;
        x[x[8]]=b;
        b=1+0;
        local Q,x={b,1-b,nil,_+0,E},h[1];
        return 1,Q,h[2],x,a,U,k,w;elseif R<=213 then
        local Q=(k-128)*128;
        local _,R,x=J-128+(Q+16384*w),3+a,h[1];
        return 295,E,h[2],x,R,s,_,w;
    else
        local Q,_=a+1,h[1];
        return 221,E,h[2],_,Q,s,k,w;
    end;
end,[30]=string.find,[47]=string.gmatch,jT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if J<=203 then
        h(a,E,w);
        local J,w=6,(U*R+x)%256;
        Q[73](a,J,(Q[22](w,Q[28](b,s+J),_)));
        J=7;
        Q[73](a,J,(Q[22]((w*U+x)%256,_,(Q[28](b,s+J)))));
        return 15,Q[74](a,k),_,k;
    else
        local a,R,J,w=Q[28](U,3+_),16384*(k-128),2097152*(b-128),x-128;
        local Q=128*(a%128);
        local x=w+(a-a%128)*2097152+Q+(R+J);
        return 105,s,_+4,x;
    end;
end,rs=function(Q,a,_)
    local R=Q[125];
    a,_=R(a,4294967295),R(_,4294967295);
    local J,x=R(a,65535),Q[70];
    local w,E,h=x(a,16),R(_,65535),x(_,16);
    return R(J*E+Q[67](R(J*h+w*E,65535),16),4294967295)%4294967296;
end,b=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if h<=113 then
        if h<=112 then
            local b,c,A=(s-128)*128+(R-128+J*16384),w+3,U[1];
            return 215,_,U[2],A,c,x,b;
        else
            local b,c,A=s-128+R*128,2+w,U[1];
            return 30,_,U[2],A,c,x,b;
        end;elseif h<=114 then
        a[x]=s;
        local b,c=Q[57](E),Q[57](E);
        a[a[15]]=b;
        a[a[10]]=c;
        c=1+0;
        local a,A={1-c,c,E+0,_,nil},U[1];
        return 119,a,U[2],A,w,b,s;elseif h<=115 then
        local a,E,h,b=Q[28](k,w+3),16384*(s-128),(R-128)*2097152,J-128;
        local Q,R=128*(a%128),2097152*(a-a%128);
        local a,J,k=b+(h+Q)+(E+R),4+w,U[1];
        return 295,_,U[2],k,J,x,a;
    else
        local Q,a=1+w,U[1];
        return 60,_,U[2],a,Q,x,s;
    end;
end,HT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if b<=164 then
        return not(x<=31)and 233 or 87,_,J,x,h,E,R,a,U,k,w;elseif b<=165 then
        return 2147483648<=J and 72 or 134,_,J,x,h,E,R,a,U,k,w;
    else
        local a,R,x,w,E,h=1+J,45,79,(253+_)%256,Q[1](16),0;
        local _=(x+R*w)%256;
        Q[73](E,h,(Q[22](Q[28](s,a+h),_,253)));
        h=1;
        return 73,a,253,R,x,E,h,(R*_+x)%256,Q[73],Q[28],a+h;
    end;
end,[100]=coroutine.status,f=function(Q,a,_,R,J,x,w,E,h,U)
    if a<=129 then
        if a<=128 then
            h[E]=J;
            local k,s=h[3],Q[28](w,R);
            local b,c=not(s<128)and 64 or 27,x[1];
            return b,x[2],c,k,s,_,U;
        else
            local k=Q[28](w,R+2);
            local s,b=k<128 and 287 or 56,x[1];
            return s,x[2],b,E,J,_,k;
        end;elseif a<=130 then
        local k=Q[28](w,2);
        local s,b=not(128<=k)and 277 or 242,x[1];
        return s,x[2],b,E,k,_,U;elseif a<=131 then
        local a=Q[28](w,R+1);
        local k,s=not not(a>=128)and 259 or 94,x[1];
        return k,x[2],s,E,J,a,U;
    else
        h[E]=J;
        local a=Q[28](w,R);
        local Q,R=not(a>=128)and 183 or 250,x[1];
        return Q,x[2],R,3,a,_,U;
    end;
end,Ds=function(Q,a,_,R,J,x)
    if R<=93 then
        if R<=92 then
            local w=a-128;
            local E=128*J+w;
            return 1,174,x+2,E,J;
        else
            local w=Q[28](_,x+1);
            return 1,not(w>=128)and 67 or 52,x,a,w;
        end;elseif R<=94 then
        return 2;
    else
        return 1,183,x,1+a,J;
    end;
end,[102]=table.concat,uT=function(Q,a,_,R,J,x,w,E)
    if _<=188 then
        local _,h,U,k=Q[28](w,3+x),16384*(J-128),(E-128)*2097152,R-128;
        local Q,R=_%128*128,(_-_%128)*2097152;
        _=U+k+(R+h+Q);
        return 83,a,x+4,_;
    else
        local Q=1+0;
        return 168,{a,Q,nil,1-Q,E+0},0,J;
    end;
end,[71]=tonumber,mT=function(Q,a,_,R,J,x,w,E,h,U,k)
    if E<=161 then
        if E<=160 then
            Q[h]=nil;
            return 15,x,U,k,R,h,w;
        else
            return 15,x[5],J,k,R,h,w;
        end;elseif E<=162 then
        local J=h+w;
        local E=Q[28](k,J);
        if not not(128<=E)then
            return 207,x,U,k,R,J,E;
        else
            return 176,x,U,J,R,E,w;
        end;
    else
        local J,E,h,U=x[1],a(_),Q[99],k+R;
        local a=Q[28](w,U);
        return not(128>a)and 228 or 95,J,E,h,U,a,w;
    end;
end,oW="?",c=function(Q,...)
    return(...)();
end,UT=function(Q,a,_,R,J,x,w,E)
    if J<=146 then
        if J<=145 then
            local h,U=Q[57](2*E),1+0;
            local Q=1-U;
            return 96,{E+0,Q,a,nil,U},h,_;
        else
            return 205>=x and 45 or 21,a,E,_;
        end;elseif J<=147 then
        return 174,a,E,_+1;
    else
        local Q,J=128*(_-128),R-128;
        local _=w*16384+J+Q;
        return 104,a,3+E,_;
    end;
end,AW=function(Q)
    return true,15,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,is=function(Q,a,_,R,J,x,w,E,h,U)
    if a<=3 then
        return not(112<w)and 111 or 57,U,h,w,_,R,E,x;
    else
        local a,_,R,x,w,E=1+h,45,79,(176+U)%256,Q[1](8),0;
        local h=(x*_+R)%256;
        Q[73](w,E,(Q[22](h,176,(Q[28](J,a+E)))));
        return 149,a,176,_,R,w,1,(h*_+R)%256;
    end;
end,w=function(Q,a,_,R,J,x,w,E)
    if x<=2 then
        local h,U,k,s=Q[28](a,3+E),(_-128)*16384,2097152*(R-128),w-128;
        local b,c,A=h%128*128+(U+(2097152*(h-h%128)+k+s)),4+E,J[1];
        return 30,J[2],A,c,b,R;elseif x<=3 then
        local x,h,U=R-128+w*128,E+2,J[1];
        return 255,J[2],U,h,_,x;
    else
        local R=Q[28](a,2+E);
        local Q,a=not not(128<=R)and 82 or 72,J[1];
        return Q,J[2],a,E,_,R;
    end;
end,cT=function(Q,a,_,R,J,x,w,E,h,U,k)
    if x<=157 then
        if x<=156 then
            return k==21 and 202 or 143,_,h;
        else
            return not(34<k)and 4 or 78,_,h;
        end;elseif x<=158 then
        local x=Q[28](w,2+E);
        return not(128<=x)and 81 or 222,_,x;
    else
        local x=(_*h+U)%256;
        Q[73](a,R,(Q[22](Q[28](w,E+R),x,J)));
        return 140,x,h;
    end;
end,[69]=bit32.countlz,[11]=Vector2.new,sT=function(Q,a,_,R,J,x,w)
    if w<=191 then
        if w<=190 then
            return 15,R[3],J,_;
        else
            local E=Q[1](a);
            Q[42](E,0,_,J,a);
            local h=a+J;
            return 15,R,E,_;
        end;elseif w<=192 then
        local _,w=Q[57](x),1+0;
        return 124,{w,nil,R,1-w,x+0},J,_;
    else
        local _=Q[28](x,a+1);
        return not(128<=_)and 116 or 158,R,J,_;
    end;
end,W=function(Q,a,_,R,J,x,w,E)
    if J<=79 then
        local h,U,k=R-128+128*x,2+_,w[1];
        return 270,w[2],k,h,U,x,E;elseif J<=80 then
        local J=Q[28](a,_+1);
        local h,U=not(J>=128)and 138 or 26,w[1];
        return h,w[2],U,R,_,x,J;
    else
        local J=Q[28](a,1+_);
        local Q,a=not(128>J)and 181 or 79,w[1];
        return Q,w[2],a,R,_,J,E;
    end;
end,D=function(Q,a,_,R,J,x,w,E,h)
    if J<=103 then
        if J<=102 then
            local U,k=not(1~=R[R[2]])and 124 or 157,h[1];
            return U,h[2],k,w,E,_;
        else
            local R,U,k=128*(E-128)+(_-128+a*16384),w+3,h[1];
            return 255,h[2],k,U,R,_;
        end;elseif J<=104 then
        local a=Q[28](x,1+w);
        local R,U=not not(128<=a)and 300 or 53,h[1];
        return R,h[2],U,w,E,a;elseif J<=105 then
        local a,R=w+1,h[1];
        return 16,h[2],R,a,E,_;
    else
        local a=Q[28](x,w+2);
        local Q,R=a<128 and 283 or 10,h[1];
        return Q,h[2],R,w,a,_;
    end;
end,[75]=buffer.readi16,[16]=next,iT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if _<=181 then
        if _<=179 then
            return 15,Q:m(E,J),R,k,b,s,a,x;elseif _<=180 then
            local c=Q[28](h,2+J);
            return c<128 and 59 or 217,J,R,c,b,s,a,x;
        else
            local c=J-128;
            return 145,R*128+c,2,k,b,s,a,x;
        end;elseif _<=183 then
        if _<=182 then
            a(w,b,(Q[22](R,Q[28](h,b+J),s)));
            local c,A=2,(U+s*E)%256;
            Q[73](w,c,(Q[22](Q[28](h,J+c),R,A)));
            c=3;
            local w=(E*A+U)%256;
            return 114,J,R,k,c,w,Q[73],(Q[22](w,Q[28](h,c+J),R));
        else
            return 15,R(J,k,E),R,k,b,s,a,x;
        end;elseif _<=184 then
        local Q=1+R;
        return 189,J,R,k,b,s,a,x;
    else
        return 18,J,R+1,k,b,s,a,x;
    end;
end,ms=function(Q,a,_,R)
    local J,x,w,E,h,U,k,s,b,c,A,p=Q.eW,Q.oW,Q[18],Q[10],Q._W,Q.fW,Q[123],3,a,R,_;
    while true do
        if s<=3 then
            if s<=1 then
                if s<=0 then
                    c(A..p..J..b,0);
                    s=4;
                else
                    s,p=0,x;
                end;elseif s<=2 then
                w(b,1);
                s=4;
            else
                s=E(b)==h and 7 or 2;
            end;elseif s<=5 then
            if s<=4 then
                return;
            else
                a=c[A];
                if a then
                    s,c,A,p=0,w,U,a;
                else
                    s,c,A=1,w,U;
                end;
            end;elseif s<=6 then
            w(b,0);
            s=4;
        else
            s=k(b,":(%d+)[:\13\10]")and 5 or 6;
        end;
    end;
end,SW=function(Q,a,_,R,J,x,w,E)
    if _<=4 then
        local _,h,U,k=Q[28](E,a+3),(x-128)*16384,(R-128)*2097152,J-128;
        local Q=U+(128*(_%128)+(h+(_-_%128)*2097152)+k);
        return 33,E,4+a,Q;
    else
        local Q,_=128*(w-128),x-128;
        local R=16384*E+_+Q;
        return 17,a+3,R,x;
    end;
end,ks=function(Q,a,_,R,J,x,w)
    if a<=131 then
        if a<=130 then
            return not(R>164)and 171 or 170,_,w,x;
        else
            return 191,1+_,w,x;
        end;elseif a<=132 then
        local a,R=128*(w-128),x-128;
        local E=a+J*16384+R;
        return 50,_+3,E,x;
    else
        local a=w+1;
        local R=Q[28](J,a);
        return not not(R>=128)and 206 or 89,_,a,R;
    end;
end,[114]=buffer.writei32,Os=function(Q,a,_,R,J,x,w,E,h)
    if _<=30 then
        if _<=29 then
            local U=Q[28](w,a+2);
            return not(128<=U)and 21 or 4,w,a,R,J,U;
        else
            local U=J-128+E*128;
            return 33,w,a+2,R,U,h;
        end;elseif _<=31 then
        return 12,w,a+1,R,J,h;elseif _<=32 then
        return 11,w,1+a,R,J,h;
    else
        local _=Q[1](J);
        Q[42](_,0,w,a,J);
        local E=a+J;
        x[R]=_;
        _=Q[28](w,E);
        if not not(128<=_)then
            return 14,w,E,_,J,h;
        else
            return 1,E,_,R,J,h;
        end;
    end;
end,[49]=function(Q,a,_,R,R)
    local R,J,x;
    local w,E,h,U,k,s,b,c,A,p,S,W,v,D,I,z,f,o,N,i,H,d,Z,P,C,T,r,O,X,B,L,Y,F,u,q,m=Q[57],Q[115],Q[67],Q[125],Q[70],Q[22],Q[56],Q[83],Q.H,Q[68],Q[8],Q[76],Q[28],Q[73],Q[16],Q[29],Q[60],Q[54],Q.Ks,0;
    while true do
        if i<=0 then
            R=_[_[11]];
            J=_[_[14]];
            x,i,X,B,L,Y,F,u,q,m=_[_[5]],2,16,9,7,12,13,8,15,10;elseif i<=1 then
            return X;
        else
            H=_[_[X]];
            d=_[_[L]];
            Z=_[_[F]];
            P=_[_[B]];
            C=_[_[m]];
            T=_[_[q]];
            r=_[_[Y]];
            O=_[_[u]];
            i,X=1,function(...)
                local i,X,B,L,Y,F,u,q;
                local m,M,e=d;
                local d=w(J);
                local J;
                local V,n=x;
                local x=E();
                local E;
                if V==212 then
                    while true do
                        local t=Z[m];
                        if t>=29 then
                            if t<43 then
                                if t>=36 then
                                    if t<39 then
                                        if t<37 then
                                            u,n,L=P[m],H[m],T[m];
                                            e=L<16384 and 7 or(L<2097152 and 14 or 21);
                                            X,Y=U(L,h(1,e)-1),k(L,e);
                                            local y,l=H,Q:Hs(n);
                                            y[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,l)+(Q:rs(2147483648,77)+Q:rs(2147483647,(b((s(l,77)))))));
                                            y,l=P,Q:Hs(u);
                                            y[m]=Q:Hs(Q:rs(892874731,l)+Q:rs(892874731,16)+(Q:rs(2509217834,(c(l,16)))+Q:rs(892874732,(s(l,16)))));
                                            y,l=T,Q:Hs(X);
                                            y[m]=Q:Hs(Q:rs(819861791,l)+Q:rs(819861791,36)+(Q:rs(2655243714,(U(36,l)))+Q:rs(3475105506,(s(l,36)))));
                                            Z[m]=Q:Hs(s(Q:Hs(Y),112)+Q:rs(292460082,4294967295)+(Q:rs(4002507214,112)+Q:rs(4002507214,(b(112)))));
                                            m-=1;elseif t~=38 then
                                            u,n=T[m],H[m];
                                            L={[A]=n-u+1};
                                            p(d,u,n,1,L);
                                            d[P[m]]=L;
                                        else
                                            d[P[m]]=d[H[m]]-d[T[m]];
                                        end;
                                    else
                                        local y=m;
                                        if t>=41 then
                                            if t==42 then
                                                V,m=H[y],T[y]+1;
                                                break;
                                            else
                                                d[T[y]]=not d[H[y]];
                                            end;elseif t==40 then
                                            d[T[y]]=d[P[y]][H[y]];
                                        else
                                            d[P[y]]=d[H[y]]+d[T[y]];
                                        end;
                                    end;elseif t<32 then
                                    if t<30 then
                                        m=if d[P[m]]then T[m]else H[m];elseif t~=31 then
                                        u=P[m]+1;
                                        for y=1,T[m],1 do
                                            n=U(s(H[m],y),127);
                                            H[u]=s(H[u],n);
                                            P[u]=s(P[u],n);
                                            T[u]=s(T[u],n);
                                            Z[u]=s(Z[u],n);
                                            u+=1;
                                        end;
                                        Z[m]=51;
                                    else
                                        d[H[m]][d[T[m]]]=d[P[m]];
                                    end;elseif t>=34 then
                                    if t~=35 then
                                        u=d[H[m]];
                                        d[T[m]]=S(W(u,P[m],u[A]));
                                    else
                                        d[H[m]]=d[T[m]](d[P[m]]);
                                    end;elseif t==33 then
                                    d[T[m]]=a[P[m]];
                                else
                                    d[T[m]]=d[H[m]]==d[P[m]];
                                end;elseif t>=50 then
                                if t>=54 then
                                    if t>=56 then
                                        if t~=57 then
                                            d[T[m]]=d[P[m]]();
                                        else
                                            d[T[m]]=d[P[m]]%H[m];
                                        end;elseif t==55 then
                                        d[T[m]]=d[P[m]]+H[m];
                                    else
                                        d[H[m]]=d[T[m]](r[m]);
                                    end;elseif t<52 then
                                    if t~=51 then
                                        u,n,L=T[m],P[m],H[m];
                                        e=L<16384 and 7 or(L<2097152 and 14 or 21);
                                        X,Y=U(L,h(1,e)-1),k(L,e);
                                        local y,l,g=H,Q:Hs(X),Q:Hs(Y);
                                        y[m]=Q:Hs(s(l,99)+Q:rs(2147483648,g)+(Q:rs(2147483648,99)+Q:rs(2147483648,(s(99,g)))));
                                        P[m]=Q:Hs(s(Q:Hs(n),64)+Q:rs(872813586,4294967295)+(Q:rs(3422153710,64)+Q:rs(3422153710,(b(64)))));
                                        y,g=T,Q:Hs(u);
                                        y[m]=Q:Hs(Q:rs(352656522,g)+Q:rs(352656522,96)+(Q:rs(3589654252,(c(96,g)))+Q:rs(352656523,(s(g,96)))));
                                        l,g,y=Z,Q:Hs(Y),Q:Hs(u);
                                        l[m]=Q:Hs(s(g,103)+Q:rs(1203983123,4294967295)+(Q:rs(3090984173,y)+Q:rs(3090984173,(b(y)))));
                                        m-=1;
                                    end;elseif t~=53 then
                                    d[T[m]]=O[m];
                                else
                                    u=a[H[m]];
                                    u[7][u[6]][d[T[m]]]=r[m];
                                end;elseif t<46 then
                                if t<44 then
                                    u,n,L,e=T[m],q();
                                    if n then
                                        d[u+1]=L;
                                        d[u+2]=e;
                                        m=H[m];
                                    end;elseif t==45 then
                                    u,n,L=T[m],P[m],H[m];
                                    e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                    X,Y=U(n,h(1,e)-1),k(n,e);
                                    local y,l,g=H,Q:Hs(L),Q:Hs(u);
                                    y[m]=Q:Hs(Q:rs(855460825,4294967295)+Q:rs(4294967295,(b((s(l,20)))))+(Q:rs(3439506472,g)+Q:rs(3439506472,(b(g)))));
                                    g,l,y=P,Q:Hs(X),Q:Hs(e);
                                    g[m]=Q:Hs(s(l,120)+Q:rs(1311199939,4294967295)+(Q:rs(2983767357,y)+Q:rs(2983767357,(b(y)))));
                                    g,y,l=T,Q:Hs(u),Q:Hs(Y);
                                    g[m]=Q:Hs(s(y,82)+Q:rs(237870539,4294967295)+(Q:rs(4057096757,l)+Q:rs(4057096757,(b(l)))));
                                    l,y=Z,Q:Hs(Y);
                                    l[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,y)+(Q:rs(2147483648,25)+Q:rs(2147483647,(b((s(y,25)))))));
                                    m-=1;
                                else
                                    d[T[m]]=d[P[m]]<=H[m];
                                end;elseif t>=48 then
                                if t==49 then
                                    local y,l,g=_,H[m],T[m];
                                    local G=y[y[1]];
                                    y=G[6];
                                    local K=s(y[l],376724272);
                                    y[l]=K;
                                    y,l=G[5],K+1;
                                    K=v(y,l);
                                    local j,QZ;
                                    if K<128 then
                                        j,QZ=K,l+1;
                                    else
                                        G=v(y,l+1);
                                        if G<128 then
                                            j,QZ=K-128+G*128,l+2;
                                        else
                                            local aZ=v(y,l+2);
                                            if aZ<128 then
                                                j,QZ=(K-128)*128+(G-128)+aZ*16384,l+3;
                                            else
                                                local _Z=v(y,l+3);
                                                j,QZ=(K-128)*16384+(G-128)*2097152+(aZ-128)+_Z%128*128+(_Z-_Z%128)*2097152,l+4;
                                            end;
                                        end;
                                    end;
                                    for l=QZ,QZ+j-1,1 do
                                        D(y,l,(s(v(y,l),g)));
                                    end;
                                    H[m],T[m],P[m],Z[m]=126,195,214,51;
                                else
                                    if M then
                                        for y in I,M,nil do
                                            if M then
                                                local l=M[y];
                                                if l then
                                                    l[7]=l;
                                                    l[3]=d[y];
                                                    l[6]=3;
                                                    M[y]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return;
                                end;elseif t==47 then
                                u=T[m];
                                n,L,e=d[u],d[u+1],d[u+2];
                                d[u]=n(L,e);
                            else
                                u=a[T[m]];
                                u[7][u[6]]=r[m];
                            end;elseif t>=14 then
                            if t>=21 then
                                if t<25 then
                                    if t<23 then
                                        if t~=22 then
                                            d[T[m]]=P[m]*d[H[m]];
                                        else
                                            u,n={...},P[m];
                                            p(u,1,T[m],n,d);
                                        end;elseif t==24 then
                                        u=a[T[m]];
                                        u[7][u[6]][r[m]]=d[H[m]];
                                    else
                                        u=a[P[m]];
                                        u[7][u[6]][d[T[m]]]=d[H[m]];
                                    end;elseif t<27 then
                                    if t~=26 then
                                        d[H[m]]=d[T[m]];
                                    else
                                        d[H[m]]=d[T[m]]>=d[P[m]];
                                    end;elseif t==28 then
                                    m=if d[T[m]]<=P[m]then H[m]else m;
                                else
                                    d[T[m]]=Q[P[m]];
                                end;elseif t<17 then
                                if t>=15 then
                                    if t==16 then
                                        d[P[m]][H[m]]=d[T[m]];
                                    else
                                        d[T[m]]=d[P[m]]==H[m];
                                    end;
                                else
                                    u,n,L=H[m],P[m],T[m];
                                    e,X=u+L-1,u+n;
                                    Y=d[X];
                                    J=Y[A];
                                    B=n+J-1;
                                    Y[A]=B;
                                    p(Y,1,J,n,Y);
                                    p(d,u+1,X-1,1,Y);
                                    n=S(d[u](W(Y,1,Y[A])));
                                    p(n,1,L,u,d);
                                end;elseif t>=19 then
                                if t~=20 then
                                    d[T[m]]=H[m]-d[P[m]];
                                else
                                    u=O[m];
                                    local y,l=C[m],a;
                                    local g=y and#y/2 or 0;
                                    local G,K=g>0 and{};
                                    if G then
                                        K=M;
                                        for j=1,g,1 do
                                            local g=(j-1)*2;
                                            local QZ,aZ=y[g+2],y[g+1];
                                            if QZ==0 then
                                                K=if not K then{}else K;
                                                local y,g=K[aZ];
                                                if not y then
                                                    y={[7]=d,[6]=aZ};
                                                    K[aZ]=y;
                                                    g=y;
                                                else
                                                    g=y;
                                                end;
                                                G[j]=g;elseif QZ==1 then
                                                G[j]=d[aZ];elseif QZ==3 then
                                                G[j]={[6]=aZ,[7]=d};elseif QZ==2 then
                                                G[j]=l[aZ];
                                            end;
                                        end;
                                    else
                                        K=M;
                                    end;
                                    L=Q[u[u[3]]](Q,G,u,nil,nil);
                                    z(L,x);
                                    d[P[m]]=L;
                                    n,M=G,K;
                                end;elseif t~=18 then
                                d[H[m]](d[P[m]]);
                            else
                                u,n,L=P[m],{...},T[m];
                                p(n,1,u-1,L,d);
                                d[L+u-1]=S(f(u,...));
                            end;elseif t<7 then
                            if t<3 then
                                if t<1 then
                                    d[P[m]]=C[m]+O[m];elseif t==2 then
                                    d[T[m]]=w(P[m]);
                                else
                                    E,u,n={[5]=F,[6]=E,[9]=q,[8]=i},P[m],o(N);
                                    n(Q,d[u],d[u+1],d[u+2]);
                                    m,q=H[m],n;
                                end;elseif t>=5 then
                                if t~=6 then
                                    u=a[H[m]];
                                    u[7][u[6]]=d[T[m]];
                                else
                                    m=d[P[m]];
                                end;elseif t==4 then
                                d[P[m]]=d[H[m]]/T[m];
                            else
                                u=a[T[m]];
                                d[H[m]]=u[7][u[6]];
                            end;elseif t<10 then
                            if t<8 then
                                q,i,F,E=E[9],E[8],E[5],E[6];elseif t==9 then
                                d[P[m]]();
                            else
                                d[T[m]]=d[P[m]]<=d[H[m]];
                            end;elseif t>=12 then
                            if t==13 then
                                u=a[T[m]];
                                d[H[m]]=u[7][u[6]][d[P[m]]];
                            else
                                u,n,L=H[m],T[m],P[m];
                                e=d[u];
                                p(d,u+1,u+n,L+1,e);
                            end;elseif t==11 then
                            m=P[m];
                        else
                            d[P[m]]=T[m];
                        end;
                        m+=1;
                    end;
                end;
                if V==220 then
                    while true do
                        local f=H[m];
                        if f>=31 then
                            if f>=47 then
                                if f>=55 then
                                    if f<59 then
                                        if f>=57 then
                                            if f==58 then
                                                d[T[m]]=d[Z[m]]-d[P[m]];
                                            else
                                                m=T[m];
                                            end;elseif f~=56 then
                                            u=a[T[m]];
                                            d[Z[m]]=u[7][u[6]][d[P[m]]];
                                        else
                                            d[P[m]]();
                                        end;elseif f<61 then
                                        if f~=60 then
                                            d[Z[m]]=#d[P[m]];
                                        else
                                            u=a[P[m]];
                                            u[7][u[6]]=d[T[m]];
                                        end;elseif f==62 then
                                        d[Z[m]]=d[P[m]]%C[m];
                                    else
                                        d[P[m]]=s(d[Z[m]],C[m]);
                                    end;elseif f<51 then
                                    if f>=49 then
                                        if f==50 then
                                            u,n=P[m],d[Z[m]];
                                            d[u+1]=n;
                                            d[u]=n[C[m]];
                                        else
                                            m=if d[Z[m]]==P[m]then T[m]else m;
                                        end;elseif f~=48 then
                                        d[Z[m]]=P[m]*d[T[m]];
                                    else
                                        d[P[m]]=d[T[m]][Z[m]];
                                    end;elseif f<53 then
                                    if f~=52 then
                                        d[P[m]]=d[Z[m]]/T[m];
                                    else
                                        d[Z[m]]=Q[P[m]];
                                    end;elseif f==54 then
                                    u=P[m];
                                    n,L,e=d[u],d[u+1],d[u+2];
                                    d[u]=n(L,e);
                                else
                                    u=a[Z[m]];
                                    d[T[m]]=u[7][u[6]];
                                end;elseif f<39 then
                                if f<35 then
                                    if f>=33 then
                                        if f~=34 then
                                            d[Z[m]][d[T[m]]]=d[P[m]];
                                        else
                                            local t,y,l=_,P[m],T[m];
                                            local g=t[t[1]];
                                            t=g[6];
                                            local G=s(t[y],376724272);
                                            t[y]=G;
                                            y,t=g[5],G+1;
                                            G=v(y,t);
                                            local K,j;
                                            if G<128 then
                                                K,j=G,t+1;
                                            else
                                                g=v(y,t+1);
                                                if g<128 then
                                                    K,j=G-128+g*128,t+2;
                                                else
                                                    local QZ=v(y,t+2);
                                                    if QZ<128 then
                                                        K,j=(G-128)*128+(g-128)+QZ*16384,t+3;
                                                    else
                                                        local aZ=v(y,t+3);
                                                        K,j=(G-128)*16384+(g-128)*2097152+(QZ-128)+aZ%128*128+(aZ-aZ%128)*2097152,t+4;
                                                    end;
                                                end;
                                            end;
                                            for t=j,j+K-1,1 do
                                                D(y,t,(s(v(y,t),l)));
                                            end;
                                            P[m],T[m],Z[m],H[m]=72,131,217,10;
                                        end;elseif f~=32 then
                                        if M then
                                            for t in I,M,nil do
                                                if M then
                                                    local y=M[t];
                                                    if y then
                                                        y[7]=y;
                                                        y[3]=d[t];
                                                        y[6]=3;
                                                        M[t]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    else
                                        d[Z[m]]=d[P[m]]<T[m];
                                    end;elseif f>=37 then
                                    if f~=38 then
                                        d[Z[m]]=d[T[m]][r[m]];
                                    else
                                        d[T[m]](d[Z[m]],d[P[m]]);
                                    end;elseif f==36 then
                                    d[T[m]]=d[P[m]]+Z[m];
                                else
                                    u,n,L=Z[m],T[m],P[m];
                                    e,X=d[u],u+n;
                                    Y=d[X];
                                    p(d,u+1,X-1,L+1,e);
                                    p(Y,1,Y[A],L+n,e);
                                end;elseif f<43 then
                                if f>=41 then
                                    if f~=42 then
                                        d[P[m]][R[m]]=d[T[m]];
                                    else
                                        u,n,L=T[m],Z[m],P[m];
                                        e=L<16384 and 7 or(L<2097152 and 14 or 21);
                                        X,Y=U(L,h(1,e)-1),k(L,e);
                                        local t,y,l=P,Q:Hs(X),Q:Hs(n);
                                        t[m]=Q:Hs(s(y,93)+Q:rs(118481732,4294967295)+(Q:rs(4176485564,l)+Q:rs(4176485564,(b(l)))));
                                        l,y,t=Z,Q:Hs(n),Q:Hs(X);
                                        l[m]=Q:Hs(s(y,81)+Q:rs(559846642,4294967295)+(Q:rs(3735120654,t)+Q:rs(3735120654,(b(t)))));
                                        t,y,l=T,Q:Hs(u),Q:Hs(e);
                                        t[m]=Q:Hs(s(y,2)+Q:rs(579228112,4294967295)+(Q:rs(3715739184,l)+Q:rs(3715739184,(b(l)))));
                                        l,y=H,Q:Hs(Y);
                                        l[m]=Q:Hs(Q:rs(868804572,y)+Q:rs(868804572,35)+(Q:rs(2557358152,(c(y,35)))+Q:rs(868804573,(s(y,35)))));
                                        m-=1;
                                    end;elseif f==40 then
                                    d[T[m]]=w(P[m]);
                                else
                                    d[Z[m]]=d[P[m]](C[m]);
                                end;elseif f<45 then
                                if f~=44 then
                                    d[P[m]]=d[T[m]]<=d[Z[m]];
                                else
                                    if M then
                                        for t in I,M,nil do
                                            if M then
                                                local y=M[t];
                                                if y then
                                                    y[7]=y;
                                                    y[3]=d[t];
                                                    y[6]=3;
                                                    M[t]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return d[T[m]];
                                end;elseif f~=46 then
                                u,n,L=P[m],T[m],Z[m];
                                e=L<16384 and 7 or(L<2097152 and 14 or 21);
                                X,Y=U(L,h(1,e)-1),k(L,e);
                                local t,y,l=P,Q:Hs(u),Q:Hs(e);
                                t[m]=Q:Hs(s(y,100)+Q:rs(2160169278,4294967295)+(Q:rs(2134798018,l)+Q:rs(2134798018,(b(l)))));
                                l,t=Z,Q:Hs(X);
                                l[m]=Q:Hs(Q:rs(1245845071,t)+Q:rs(1245845071,1)+(Q:rs(1803277154,(U(1,t)))+Q:rs(3049122226,(s(t,1)))));
                                t,y,l=T,Q:Hs(n),Q:Hs(e);
                                t[m]=Q:Hs(s(y,120)+Q:rs(509203679,4294967295)+(Q:rs(3785763617,l)+Q:rs(3785763617,(b(l)))));
                                y,l,t=H,Q:Hs(Y),Q:Hs(L);
                                y[m]=Q:Hs(s(l,38)+Q:rs(715751788,4294967295)+(Q:rs(3579215508,t)+Q:rs(3579215508,(b(t)))));
                                m-=1;
                            else
                                d[T[m]]=d[P[m]][d[Z[m]]];
                            end;elseif f>=15 then
                            local t=m;
                            if f<23 then
                                if f<19 then
                                    if f<17 then
                                        if f==16 then
                                            V,m=T[t],Z[t]+1;
                                            break;
                                        else
                                            d[P[t]](d[T[t]]);
                                        end;elseif f==18 then
                                        d[Z[t]]=s(d[P[t]],d[T[t]]);
                                    else
                                        d[Z[t]]=d[T[t]];
                                    end;elseif f>=21 then
                                    if f==22 then
                                        d[Z[t]]=r[t]+C[t];
                                    else
                                        d[Z[t]]=d[P[t]]%T[t];
                                    end;elseif f==20 then
                                    d[Z[t]][P[t]]=d[T[t]];
                                else
                                    d[T[t]]={};
                                end;elseif f>=27 then
                                if f<29 then
                                    if f~=28 then
                                        d[T[t]]=d[P[t]]==d[Z[t]];
                                    else
                                        d[T[t]]=Z[t]-d[P[t]];
                                    end;elseif f==30 then
                                    d[T[t]]=R[t];
                                else
                                    u,n,L=T[t],P[t],Z[t];
                                    e=d[u];
                                    p(d,u+1,u+n,L+1,e);
                                end;elseif f<25 then
                                if f==24 then
                                    d[Z[t]]=d[P[t]]<=T[t];
                                else
                                    d[T[t]](d[Z[t]],r[t]);
                                end;elseif f==26 then
                                u=R[t];
                                local y,l=C[t],a;
                                local g=y and#y/2 or 0;
                                local G,K=g>0 and{};
                                if G then
                                    K=M;
                                    for j=1,g,1 do
                                        local g=(j-1)*2;
                                        local QZ,aZ=y[g+2],y[g+1];
                                        if QZ==0 then
                                            K=if not K then{}else K;
                                            local y,g=K[aZ];
                                            if not y then
                                                y={[7]=d,[6]=aZ};
                                                K[aZ]=y;
                                                g=y;
                                            else
                                                g=y;
                                            end;
                                            G[j]=g;elseif QZ==1 then
                                            G[j]=d[aZ];elseif QZ==3 then
                                            G[j]={[6]=aZ,[7]=d};elseif QZ==2 then
                                            G[j]=l[aZ];
                                        end;
                                    end;
                                else
                                    K=M;
                                end;
                                L=Q[u[u[3]]](Q,G,u,nil,nil);
                                z(L,x);
                                d[P[t]]=L;
                                n,M=G,K;
                            else
                                d[T[t]]=d[P[t]]+d[Z[t]];
                            end;elseif f<7 then
                            if f<3 then
                                if f<1 then
                                    d[Z[m]]=d[T[m]]>=d[P[m]];elseif f==2 then
                                    d[T[m]]=d[P[m]](d[Z[m]]);
                                else
                                    d[T[m]]=Z[m];
                                end;elseif f<5 then
                                if f~=4 then
                                    d[P[m]]=d[T[m]]==Z[m];
                                else
                                    m=if d[T[m]]then Z[m]else P[m];
                                end;elseif f~=6 then
                                d[T[m]]=not d[P[m]];
                            else
                                u,n,L=T[m],P[m],Z[m];
                                e,X,Y=u+L-1,u+n,S(d[u](W(d,u+1,u+n)));
                                p(Y,1,L,u,d);
                            end;elseif f<11 then
                            if f<9 then
                                if f~=8 then
                                    u=T[m]+1;
                                    for t=1,P[m],1 do
                                        n=U(s(Z[m],t),127);
                                        P[u]=s(P[u],n);
                                        Z[u]=s(Z[u],n);
                                        T[u]=s(T[u],n);
                                        H[u]=s(H[u],n);
                                        u+=1;
                                    end;
                                    H[m]=10;
                                else
                                    local t=Z[m];
                                    if M then
                                        local y=M[t];
                                        if y then
                                            y[7]=y;
                                            y[3]=d[t];
                                            y[6]=3;
                                            M[t]=nil;
                                        end;
                                    end;
                                end;elseif not(f==10)then
                                u,n,L=Z[m],P[m],T[m];
                                e=u+n;
                                d[u]=S(d[u](W(d,u+1,e)));
                            end;elseif f>=13 then
                            if f==14 then
                                m=d[Z[m]];
                            else
                                u,n,L=Z[m],T[m],P[m];
                                e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                X,Y=U(n,h(1,e)-1),k(n,e);
                                local t,y=P,Q:Hs(L);
                                t[m]=Q:Hs(s(y,5)+Q:rs(3115226700,4294967295)+(Q:rs(1179740596,y)+Q:rs(1179740596,(b(y)))));
                                local y,l,g=Z,Q:Hs(u),Q:Hs(X);
                                y[m]=Q:Hs(s(l,86)+Q:rs(211531003,4294967295)+(Q:rs(4083436293,g)+Q:rs(4083436293,(b(g)))));
                                t,y=T,Q:Hs(X);
                                t[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,y)+(Q:rs(2147483648,64)+Q:rs(2147483647,(b((s(y,64)))))));
                                g,t=H,Q:Hs(Y);
                                g[m]=Q:Hs(s(t,15)+Q:rs(1164858474,4294967295)+(Q:rs(3130108822,t)+Q:rs(3130108822,(b(t)))));
                                m-=1;
                            end;elseif f~=12 then
                            d[Z[m]]=d[T[m]]*P[m];
                        else
                            m=if d[T[m]]<=P[m]then Z[m]else m;
                        end;
                        m+=1;
                    end;
                end;
                if V==241 then
                    while true do
                        local f=H[m];
                        if f>=54 then
                            if f<81 then
                                if f<67 then
                                    if f<60 then
                                        if f>=57 then
                                            if f>=58 then
                                                if f==59 then
                                                    d[Z[m]]=-d[P[m]];
                                                else
                                                    u=a[T[m]];
                                                    d[P[m]]=u[7][u[6]];
                                                end;
                                            else
                                                d[Z[m]]=d[T[m]]+P[m];
                                            end;elseif f<55 then
                                            if M then
                                                for t in I,M,nil do
                                                    if M then
                                                        local y=M[t];
                                                        if y then
                                                            y[7]=y;
                                                            y[3]=d[t];
                                                            y[6]=3;
                                                            M[t]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return R[m];elseif f~=56 then
                                            u,n,L=Z[m],P[m],T[m];
                                            e=d[u];
                                            p(d,u+1,u+n,L+1,e);
                                        else
                                            d[P[m]]=d[T[m]]-d[Z[m]];
                                        end;elseif f<63 then
                                        if f>=61 then
                                            if f~=62 then
                                                d[T[m]]=d[Z[m]]<=P[m];
                                            else
                                                d[P[m]]=_;
                                            end;
                                        else
                                            d[T[m]]=U(d[P[m]],R[m]);
                                        end;elseif f>=65 then
                                        if f==66 then
                                            m=if d[P[m]]<Z[m]then T[m]else m;
                                        else
                                            d[P[m]]=d[T[m]];
                                        end;elseif f~=64 then
                                        d[P[m]]=d[T[m]][Z[m]];
                                    else
                                        d[T[m]]=d[P[m]](R[m]);
                                    end;elseif f<74 then
                                    if f>=70 then
                                        if f<72 then
                                            if f~=71 then
                                                d[T[m]]=d[P[m]]~=Z[m];
                                            else
                                                d[P[m]]=d[T[m]](W(d[Z[m]],1,d[Z[m]][A]));
                                            end;elseif f==73 then
                                            d[T[m]]=Q[Z[m]];
                                        else
                                            d[Z[m]]={};
                                        end;elseif f<68 then
                                        m=if d[P[m]]==Z[m]then T[m]else m;elseif f~=69 then
                                        d[P[m]]=d[Z[m]]%T[m];
                                    else
                                        d[T[m]]=d[P[m]]*Z[m];
                                        d[T[m+1]]=d[P[m+1]]+d[Z[m+1]];
                                        d[Z[m+2]]=d[T[m+2]]+P[m+2];
                                        d[P[m+3]]=Z[m+3];
                                        m+=3;
                                    end;elseif f>=77 then
                                    if f>=79 then
                                        if f==80 then
                                            d[T[m]]=s(d[P[m]],d[Z[m]]);
                                        else
                                            d[Z[m]]=k(d[P[m]],T[m]);
                                        end;elseif f==78 then
                                        u,n,L=P[m],Z[m],T[m];
                                        e=u+n;
                                        d[u]=S(d[u](W(d,u+1,e)));
                                    else
                                        d[Z[m]]=d[T[m]]<=d[P[m]];
                                    end;elseif f<75 then
                                    Q[P[m]]=d[Z[m]];elseif f==76 then
                                    d[P[m]]=not d[T[m]];
                                else
                                    d[Z[m]]=d[P[m]]*C[m];
                                end;elseif f>=94 then
                                if f<101 then
                                    if f>=97 then
                                        if f>=99 then
                                            if f~=100 then
                                                d[T[m]]=Q[Z[m]];
                                                d[Z[m+1]]=d[T[m+1]]+P[m+1];
                                                d[P[m+2]]=d[T[m+2]];
                                                m+=2;
                                            else
                                                d[P[m]]=U(d[T[m]],d[Z[m]]);
                                            end;elseif f==98 then
                                            if M then
                                                for t in I,M,nil do
                                                    if M then
                                                        local y=M[t];
                                                        if y then
                                                            y[7]=y;
                                                            y[3]=d[t];
                                                            y[6]=3;
                                                            M[t]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return d[T[m]];
                                        else
                                            d[P[m]][d[T[m]]]=Z[m];
                                        end;elseif f>=95 then
                                        if f==96 then
                                            d[P[m]]=C[m];
                                        else
                                            d[P[m]]=s(C[m],d[Z[m]]);
                                        end;
                                    else
                                        m=if d[P[m]]<=Z[m]then T[m]else m;
                                    end;elseif f>=104 then
                                    if f<106 then
                                        if f==105 then
                                            m=d[T[m]];
                                        else
                                            d[P[m]]=c(C[m],R[m]);
                                        end;elseif f==107 then
                                        d[T[m]]=d[Z[m]]>=r[m];
                                    else
                                        if M then
                                            for t in I,M,nil do
                                                if M then
                                                    local y=M[t];
                                                    if y then
                                                        y[7]=y;
                                                        y[3]=d[t];
                                                        y[6]=3;
                                                        M[t]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    end;elseif f<102 then
                                    d[P[m]]=c(T[m],d[Z[m]]);elseif f~=103 then
                                    u=a[Z[m]];
                                    u[7][u[6]]=d[P[m]];
                                else
                                    u=R[m];
                                    local t,y=r[m],a;
                                    local l=t and#t/2 or 0;
                                    local g,G=l>0 and{};
                                    if g then
                                        G=M;
                                        for K=1,l,1 do
                                            local l=(K-1)*2;
                                            local j,QZ=t[l+2],t[l+1];
                                            if j==0 then
                                                G=if not G then{}else G;
                                                local t,l=G[QZ];
                                                if not t then
                                                    t={[7]=d,[6]=QZ};
                                                    G[QZ]=t;
                                                    l=t;
                                                else
                                                    l=t;
                                                end;
                                                g[K]=l;elseif j==1 then
                                                g[K]=d[QZ];elseif j==3 then
                                                g[K]={[6]=QZ,[7]=d};elseif j==2 then
                                                g[K]=y[QZ];
                                            end;
                                        end;
                                    else
                                        G=M;
                                    end;
                                    L=Q[u[u[3]]](Q,g,u,nil,nil);
                                    z(L,x);
                                    d[T[m]]=L;
                                    M,n=G,g;
                                end;elseif f<87 then
                                if f<84 then
                                    if f>=82 then
                                        if f~=83 then
                                            u=a[P[m]];
                                            d[Z[m]]=u[7][u[6]][d[T[m]]];
                                        else
                                            d[T[m]]=d[P[m]]-R[m];
                                        end;
                                    else
                                        m=P[m];
                                    end;elseif f<85 then
                                    d[Z[m]]=d[P[m]]>T[m];elseif f~=86 then
                                    u,n,L=P[m],T[m],Z[m];
                                    e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                    X,Y=U(n,h(1,e)-1),k(n,e);
                                    local t,y=P,Q:Hs(u);
                                    t[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,y)+(Q:rs(2147483648,64)+Q:rs(2147483647,(b((s(y,64)))))));
                                    local t,y,l=Z,Q:Hs(L),Q:Hs(e);
                                    t[m]=Q:Hs(s(y,33)+Q:rs(683656169,4294967295)+(Q:rs(3611311127,l)+Q:rs(3611311127,(b(l)))));
                                    y,t=T,Q:Hs(X);
                                    y[m]=Q:Hs(Q:rs(36041407,t)+Q:rs(36041407,121)+(Q:rs(4222884482,(U(t,121)))+Q:rs(4258925890,(s(t,121)))));
                                    t,y,l=H,Q:Hs(Y),Q:Hs(m);
                                    t[m]=Q:Hs(s(y,49)+Q:rs(1791422751,4294967295)+(Q:rs(2503544545,l)+Q:rs(2503544545,(b(l)))));
                                    m-=1;
                                else
                                    d[P[m]]=c(d[Z[m]],d[T[m]]);
                                end;elseif f<90 then
                                if f>=88 then
                                    if f==89 then
                                        d[P[m]]=d[T[m]];
                                        d[P[m+1]]=d[T[m+1]];
                                        m+=1;
                                    else
                                        m=if d[T[m]]<d[P[m]]then Z[m]else m;
                                    end;
                                else
                                    m=if d[Z[m]]then T[m]else P[m];
                                end;elseif f>=92 then
                                if f==93 then
                                    d[T[m]]=c(d[P[m]],R[m]);
                                else
                                    for t=P[m],T[m],1 do
                                        d[t]=nil;
                                    end;
                                end;elseif f==91 then
                                d[T[m]]=d[P[m]]+d[Z[m]];
                            else
                                u,n,L=P[m],T[m],Z[m];
                                e,X,Y=u+L-1,u+n,S(d[u](W(d,u+1,u+n)));
                                p(Y,1,L,u,d);
                            end;elseif f<27 then
                            if f>=13 then
                                if f<20 then
                                    if f>=16 then
                                        if f<18 then
                                            if f==17 then
                                                local t=P[m];
                                                if M then
                                                    local y=M[t];
                                                    if y then
                                                        y[7]=y;
                                                        y[3]=d[t];
                                                        y[6]=3;
                                                        M[t]=nil;
                                                    end;
                                                end;
                                            else
                                                d[Z[m]][d[T[m]]]=d[P[m]];
                                            end;elseif f~=19 then
                                            d[P[m]]=Z[m];
                                            d[P[m+1]]=Z[m+1];
                                            m+=1;
                                        else
                                            u,n,L=P[m],Z[m],T[m];
                                            e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                            X,Y=U(n,h(1,e)-1),k(n,e);
                                            local t,y=P,Q:Hs(u);
                                            t[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,y)+(Q:rs(2147483648,26)+Q:rs(2147483647,(b((s(y,26)))))));
                                            local t,y,l=Z,Q:Hs(X),Q:Hs(n);
                                            t[m]=Q:Hs(s(y,83)+Q:rs(617961830,4294967295)+(Q:rs(3677005466,l)+Q:rs(3677005466,(b(l)))));
                                            t,y,l=T,Q:Hs(L),Q:Hs(e);
                                            t[m]=Q:Hs(s(y,113)+Q:rs(99821513,4294967295)+(Q:rs(4195145783,l)+Q:rs(4195145783,(b(l)))));
                                            t,y,l=H,Q:Hs(Y),Q:Hs(L);
                                            t[m]=Q:Hs(s(y,17)+Q:rs(375457571,4294967295)+(Q:rs(3919509725,l)+Q:rs(3919509725,(b(l)))));
                                            m-=1;
                                        end;elseif f<14 then
                                        local t=Z[m];
                                        d[t],d[T[m]]=d[P[m]]();elseif f==15 then
                                        d[T[m]]();
                                    else
                                        local t,y,l=T[m],d[Z[m]],r[m];
                                        local g,G=U(y,4294967295),U(l,4294967295);
                                        local y,l,K,j=U(g,65535),k(g,16),U(G,65535),k(G,16);
                                        d[t]=U(y*K+h(U(y*j+l*K,65535),16),4294967295)%4294967296;
                                    end;elseif f>=23 then
                                    if f<25 then
                                        if f==24 then
                                            d[T[m]]=d[P[m]]*Z[m];
                                        else
                                            d[Z[m]]=s(C[m],r[m]);
                                        end;elseif f~=26 then
                                        d[P[m]]=Z[m];
                                        d[P[m+1]]=d[T[m+1]];
                                        m+=1;
                                    else
                                        d[P[m]]=h(d[T[m]],Z[m]);
                                    end;elseif f<21 then
                                    u=a[P[m]];
                                    u[7][u[6]][d[Z[m]]]=T[m];elseif f~=22 then
                                    u,n,L=T[m],P[m],Z[m];
                                    e=n<2097152 and 7 or 14;
                                    X,Y=U(n,h(1,e)-1),k(n,e);
                                    local t,y,l=P,Q:Hs(X),Q:Hs(Y);
                                    t[m]=Q:Hs(Q:rs(1466005623,4294967295)+Q:rs(661977680,(b((s(y,63)))))+(Q:rs(661977681,(s(y,63)))+(Q:rs(2166983993,l)+Q:rs(2166983993,(b(l))))));
                                    Z[m]=Q:Hs(s(Q:Hs(L),101)+Q:rs(1266086244,4294967295)+(Q:rs(3028881052,101)+Q:rs(3028881052,(b(101)))));
                                    l,t,y=T,Q:Hs(u),Q:Hs(L);
                                    l[m]=Q:Hs(s(t,24)+Q:rs(26448260,4294967295)+(Q:rs(4268519036,y)+Q:rs(4268519036,(b(y)))));
                                    l,y=H,Q:Hs(Y);
                                    l[m]=Q:Hs(Q:rs(3072555106,y)+Q:rs(3072555106,108)+(Q:rs(2444824380,(c(y,108)))+Q:rs(3072555107,(s(y,108)))));
                                    m-=1;
                                else
                                    d[P[m]]=d[T[m]][d[Z[m]]];
                                end;elseif f<6 then
                                if f>=3 then
                                    if f<4 then
                                        V,m=T[m],Z[m]+1;
                                        break;elseif f~=5 then
                                        d[T[m]]=P[m]*d[Z[m]];
                                    else
                                        u,n,L=T[m],P[m],Z[m];
                                        e=u<2097152 and 7 or 14;
                                        X,Y=U(u,h(1,e)-1),k(u,e);
                                        local t,y,l=P,Q:Hs(n),Q:Hs(L);
                                        t[m]=Q:Hs(s(y,65)+Q:rs(3532072642,4294967295)+(Q:rs(762894654,l)+Q:rs(762894654,(b(l)))));
                                        y,t=Z,Q:Hs(L);
                                        y[m]=Q:Hs(Q:rs(4294967295,t)+Q:rs(192775340,83)+(Q:rs(2,(c(t,83)))+(Q:rs(4102191955,4294967295)+Q:rs(192775341,(b(83))))));
                                        t,l,y=T,Q:Hs(X),Q:Hs(u);
                                        t[m]=Q:Hs(s(l,92)+Q:rs(536122711,4294967295)+(Q:rs(3758844585,y)+Q:rs(3758844585,(b(y)))));
                                        y,l=H,Q:Hs(Y);
                                        y[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,l)+(Q:rs(2147483648,94)+Q:rs(2147483647,(b((s(l,94)))))));
                                        m-=1;
                                    end;elseif f>=1 then
                                    if f~=2 then
                                        u,n,L=Z[m],P[m],T[m];
                                        e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                        X,Y=U(n,h(1,e)-1),k(n,e);
                                        local t,y,l=P,Q:Hs(X),Q:Hs(Y);
                                        t[m]=Q:Hs(s(y,52)+Q:rs(318411957,4294967295)+(Q:rs(3976555339,l)+Q:rs(3976555339,(b(l)))));
                                        t,l,y=Z,Q:Hs(u),Q:Hs(n);
                                        t[m]=Q:Hs(s(l,96)+Q:rs(242134313,4294967295)+(Q:rs(4052832983,y)+Q:rs(4052832983,(b(y)))));
                                        y,l=T,Q:Hs(L);
                                        y[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,l)+(Q:rs(2147483648,33)+Q:rs(2147483647,(b((s(l,33)))))));
                                        l,y,t=H,Q:Hs(Y),Q:Hs(X);
                                        l[m]=Q:Hs(s(y,12)+Q:rs(246201196,4294967295)+(Q:rs(4048766100,t)+Q:rs(4048766100,(b(t)))));
                                        m-=1;
                                    else
                                        d[P[m]]=Q[R[m]];
                                    end;
                                else
                                    d[P[m]]=d[T[m]];
                                    d[P[m+1]]=Z[m+1];
                                    m+=1;
                                end;elseif f<9 then
                                if f>=7 then
                                    if f~=8 then
                                        d[Z[m]]=C[m]+r[m];
                                    else
                                        d[T[m]]=Q;
                                    end;
                                else
                                    local t,y,l=T[m],r[m],R[m];
                                    local R,g=U(y,4294967295),U(l,4294967295);
                                    local y,l,G,K=U(R,65535),k(R,16),U(g,65535),k(g,16);
                                    d[t]=U(y*G+h(U(y*K+l*G,65535),16),4294967295)%4294967296;
                                end;elseif f<11 then
                                if f==10 then
                                    d[P[m]]=d[Z[m]]>=d[T[m]];
                                else
                                    d[T[m]][P[m]]=d[Z[m]];
                                end;elseif f~=12 then
                                d[P[m]]=Z[m]-d[T[m]];
                            else
                                d[P[m]]=d[Z[m]]%d[T[m]];
                            end;elseif f<40 then
                            if f>=33 then
                                if f<36 then
                                    if f<34 then
                                        d[Z[m]]=d[P[m]]*d[T[m]];elseif f~=35 then
                                        d[Z[m]](d[P[m]]);
                                    else
                                        d[P[m]]=d[T[m]]-Z[m];
                                    end;elseif f>=38 then
                                    if not(f~=39)then
                                        d[T[m]]=d[P[m]](d[Z[m]]);
                                    end;elseif f~=37 then
                                    d[T[m]]=d[Z[m]]();
                                else
                                    d[P[m]]=Z[m];
                                end;elseif f<30 then
                                if f<28 then
                                    local R,t,y=Z[m],C[m],d[P[m]];
                                    local l,g=U(t,4294967295),U(y,4294967295);
                                    local t,y,G,K=U(l,65535),k(l,16),U(g,65535),k(g,16);
                                    d[R]=U(t*G+h(U(t*K+y*G,65535),16),4294967295)%4294967296;elseif f==29 then
                                    d[T[m]]=d[P[m]]%4294967296;
                                else
                                    d[Z[m]]=#d[P[m]];
                                end;elseif f<31 then
                                u,n,L=P[m],Z[m],T[m];
                                e=n<2097152 and 7 or 14;
                                X,Y=U(n,h(1,e)-1),k(n,e);
                                local R,t,y=P,Q:Hs(u),Q:Hs(e);
                                R[m]=Q:Hs(Q:rs(2709828149,4294967295)+Q:rs(4294967295,(b((s(t,110)))))+(Q:rs(1585139148,y)+Q:rs(1585139148,(b(y)))));
                                y,t,R=Z,Q:Hs(X),Q:Hs(L);
                                y[m]=Q:Hs(s(t,106)+Q:rs(2496954607,4294967295)+(Q:rs(1798012689,R)+Q:rs(1798012689,(b(R)))));
                                y,t,R=T,Q:Hs(L),Q:Hs(X);
                                y[m]=Q:Hs(s(t,8)+Q:rs(649174108,4294967295)+(Q:rs(3645793188,R)+Q:rs(3645793188,(b(R)))));
                                R,t,y=H,Q:Hs(Y),Q:Hs(e);
                                R[m]=Q:Hs(s(t,42)+Q:rs(592884118,4294967295)+(Q:rs(3702083178,y)+Q:rs(3702083178,(b(y)))));
                                m-=1;elseif f~=32 then
                                local R,t,y=Z[m],d[T[m]],d[P[m]];
                                local l,g=U(t,4294967295),U(y,4294967295);
                                local t,y,G,K=U(l,65535),k(l,16),U(g,65535),k(g,16);
                                d[R]=U(t*G+h(U(t*K+y*G,65535),16),4294967295)%4294967296;
                            else
                                u=P[m]+1;
                                for R=1,Z[m],1 do
                                    n=U(s(T[m],R),127);
                                    P[u]=s(P[u],n);
                                    Z[u]=s(Z[u],n);
                                    T[u]=s(T[u],n);
                                    H[u]=s(H[u],n);
                                    u+=1;
                                end;
                                H[m]=38;
                            end;elseif f>=47 then
                            if f<50 then
                                if f>=48 then
                                    if f~=49 then
                                        d[P[m]]=Z[m]+d[T[m]];
                                    else
                                        d[Z[m]]=d[T[m]]==d[P[m]];
                                    end;
                                else
                                    d[Z[m]]=w(P[m]);
                                end;elseif f<52 then
                                if f~=51 then
                                    d[T[m]]=U(d[P[m]],Z[m]);
                                else
                                    d[P[m]]=s(d[Z[m]],C[m]);
                                end;elseif f==53 then
                                local R,t,y=_,Z[m],P[m];
                                local l=R[R[1]];
                                R=l[6];
                                local g=s(R[t],376724272);
                                R[t]=g;
                                R,t=l[5],g+1;
                                g=v(R,t);
                                local G,K;
                                if g<128 then
                                    G,K=g,t+1;
                                else
                                    l=v(R,t+1);
                                    if l<128 then
                                        G,K=g-128+l*128,t+2;
                                    else
                                        local j=v(R,t+2);
                                        if j<128 then
                                            G,K=(g-128)*128+(l-128)+j*16384,t+3;
                                        else
                                            local QZ=v(R,t+3);
                                            G,K=(g-128)*16384+(l-128)*2097152+(j-128)+QZ%128*128+(QZ-QZ%128)*2097152,t+4;
                                        end;
                                    end;
                                end;
                                for t=K,K+G-1,1 do
                                    D(R,t,(s(v(R,t),y)));
                                end;
                                Z[m],P[m],T[m],H[m]=167,101,8,38;
                            else
                                d[T[m]]=b(d[Z[m]]);
                            end;elseif f>=43 then
                            if f<45 then
                                if f~=44 then
                                    d[T[m]]=d[P[m]]==Z[m];
                                else
                                    d[Z[m]]=d[T[m]]>=P[m];
                                end;elseif f~=46 then
                                u=P[m];
                                n,L,e=d[u],d[u+1],d[u+2];
                                d[u]=n(L,e);
                            else
                                d[P[m]]=Z[m]%d[T[m]];
                            end;elseif f<41 then
                            local R,t,y=Z[m],T[m],d[P[m]];
                            local l,g=U(t,4294967295),U(y,4294967295);
                            local t,y,G,K=U(l,65535),k(l,16),U(g,65535),k(g,16);
                            d[R]=U(t*G+h(U(t*K+y*G,65535),16),4294967295)%4294967296;elseif f~=42 then
                            d[T[m]]=d[Z[m]]<P[m];
                        else
                            u=a[P[m]];
                            u[7][u[6]]=C[m];
                        end;
                        m+=1;
                    end;
                end;
                if V==157 then
                    while true do
                        local R=Z[m];
                        if R<44 then
                            if R<22 then
                                if R<11 then
                                    if R<5 then
                                        if R<2 then
                                            if R==1 then
                                                d[H[m]]();
                                            else
                                                u,n,L=P[m],H[m],T[m];
                                                e=n<2097152 and 7 or 14;
                                                X,Y=U(n,h(1,e)-1),k(n,e);
                                                local f,V,t=T,Q:Hs(L),Q:Hs(Y);
                                                f[m]=Q:Hs(s(V,76)+Q:rs(468405811,4294967295)+(Q:rs(3826561485,t)+Q:rs(3826561485,(b(t)))));
                                                V,t,f=H,Q:Hs(X),Q:Hs(L);
                                                V[m]=Q:Hs(s(t,79)+Q:rs(154444678,4294967295)+(Q:rs(4140522618,f)+Q:rs(4140522618,(b(f)))));
                                                f,V=P,Q:Hs(u);
                                                f[m]=Q:Hs(Q:rs(555360268,V)+Q:rs(555360268,119)+(Q:rs(3184246760,(c(V,119)))+Q:rs(555360269,(s(V,119)))));
                                                t,f=Z,Q:Hs(Y);
                                                t[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,f)+(Q:rs(2147483648,70)+Q:rs(2147483647,(b((s(f,70)))))));
                                                m-=1;
                                            end;elseif R<3 then
                                            local f,V,t=T[m],O[m],r[m];
                                            local y,l=U(V,4294967295),U(t,4294967295);
                                            local V,t,g,G=U(y,65535),k(y,16),U(l,65535),k(l,16);
                                            d[f]=U(V*g+h(U(V*G+t*g,65535),16),4294967295)%4294967296;elseif R~=4 then
                                            local f=P[m];
                                            if M then
                                                local V=M[f];
                                                if V then
                                                    V[7]=V;
                                                    V[3]=d[f];
                                                    V[6]=3;
                                                    M[f]=nil;
                                                end;
                                            end;
                                        else
                                            d[T[m]]=d[H[m]]+P[m];
                                        end;elseif R<8 then
                                        if R>=6 then
                                            if R==7 then
                                                d[H[m]]=Q[r[m]];
                                            else
                                                u=a[H[m]];
                                                u[7][u[6]]=d[T[m]];
                                            end;
                                        else
                                            d[T[m]]=S(d[H[m]](W(d[P[m]],1,d[P[m]][A])));
                                        end;elseif R>=9 then
                                        if R==10 then
                                            d[P[m]](d[T[m]],d[H[m]]);
                                        else
                                            if M then
                                                for f in I,M,nil do
                                                    if M then
                                                        local V=M[f];
                                                        if V then
                                                            V[7]=V;
                                                            V[3]=d[f];
                                                            V[6]=3;
                                                            M[f]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;
                                    else
                                        if M then
                                            for f in I,M,nil do
                                                if M then
                                                    local V=M[f];
                                                    if V then
                                                        V[7]=V;
                                                        V[3]=d[f];
                                                        V[6]=3;
                                                        M[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return d[P[m]];
                                    end;elseif R<16 then
                                    if R>=13 then
                                        if R>=14 then
                                            if R~=15 then
                                                if M then
                                                    for f in I,M,nil do
                                                        if M then
                                                            local V=M[f];
                                                            if V then
                                                                V[7]=V;
                                                                V[3]=d[f];
                                                                V[6]=3;
                                                                M[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return W(d[T[m]],1,d[T[m]][A]);
                                            else
                                                m=d[H[m]];
                                            end;
                                        else
                                            u=H[m]+1;
                                            for f=1,T[m],1 do
                                                n=U(s(P[m],f),127);
                                                T[u]=s(T[u],n);
                                                H[u]=s(H[u],n);
                                                P[u]=s(P[u],n);
                                                Z[u]=s(Z[u],n);
                                                u+=1;
                                            end;
                                            Z[m]=78;
                                        end;elseif R~=12 then
                                        E,u,n={[5]=F,[6]=E,[9]=q,[8]=i},T[m],o(N);
                                        n(Q,d[u],d[u+1],d[u+2]);
                                        m,q=P[m],n;
                                    else
                                        u=O[m];
                                        local f,o=C[m],a;
                                        local N=f and#f/2 or 0;
                                        local V,t=N>0 and{};
                                        if V then
                                            t=M;
                                            for y=1,N,1 do
                                                local N=(y-1)*2;
                                                local l,g=f[N+2],f[N+1];
                                                if l==0 then
                                                    t=if not t then{}else t;
                                                    local f,N=t[g];
                                                    if not f then
                                                        f={[7]=d,[6]=g};
                                                        t[g]=f;
                                                        N=f;
                                                    else
                                                        N=f;
                                                    end;
                                                    V[y]=N;elseif l==1 then
                                                    V[y]=d[g];elseif l==3 then
                                                    V[y]={[6]=g,[7]=d};elseif l==2 then
                                                    V[y]=o[g];
                                                end;
                                            end;
                                        else
                                            t=M;
                                        end;
                                        L=Q[u[u[3]]](Q,V,u,nil,nil);
                                        z(L,x);
                                        d[P[m]]=L;
                                        n,M=V,t;
                                    end;elseif R<19 then
                                    if R<17 then
                                        u=H[m];
                                        n,L,e=d[u],d[u+1],d[u+2];
                                        d[u]=n(L,e);elseif R~=18 then
                                        d[T[m]]=d[P[m]]>H[m];
                                    else
                                        u,n,L=H[m],P[m],T[m];
                                        e=n<2097152 and 7 or 14;
                                        X,Y=U(n,h(1,e)-1),k(n,e);
                                        local z,f=T,Q:Hs(L);
                                        z[m]=Q:Hs(s(f,21)+Q:rs(1086769131,4294967295)+(Q:rs(3208198165,f)+Q:rs(3208198165,(b(f)))));
                                        z,f=H,Q:Hs(u);
                                        z[m]=Q:Hs(s(f,79)+Q:rs(2476893803,4294967295)+(Q:rs(1818073493,f)+Q:rs(1818073493,(b(f)))));
                                        f,z=P,Q:Hs(X);
                                        f[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,z)+(Q:rs(2147483648,29)+Q:rs(2147483647,(b((s(z,29)))))));
                                        z,f=Z,Q:Hs(Y);
                                        z[m]=Q:Hs(Q:rs(2326763527,f)+Q:rs(2326763527,50)+(Q:rs(3936407538,(c(f,50)))+Q:rs(2326763528,(s(f,50)))));
                                        m-=1;
                                    end;elseif R>=20 then
                                    if R~=21 then
                                        d[T[m]]=d[H[m]][r[m]];
                                    else
                                        d[P[m]]=not d[H[m]];
                                    end;
                                else
                                    d[P[m]]=C[m]%4294967296;
                                end;elseif R<33 then
                                if R<27 then
                                    if R>=24 then
                                        if R<25 then
                                            d[T[m]][P[m]]=H[m];elseif R~=26 then
                                            u,n,L=H[m],P[m],T[m];
                                            e=u+n;
                                            X=d[e];
                                            Y=X[A];
                                            J=n+Y-1;
                                            X[A]=J;
                                            p(X,1,Y,n,X);
                                            p(d,u+1,e-1,1,X);
                                            d[u]=S(d[u](W(X,1,X[A])));
                                        else
                                            d[P[m]]=Q;
                                        end;elseif R~=23 then
                                        d[T[m]]=Q[P[m]];
                                    else
                                        d[P[m]]=#d[H[m]];
                                    end;elseif R<30 then
                                    if R<28 then
                                        d[T[m]]=b(d[H[m]]);elseif R==29 then
                                        d[P[m]]=H[m]*d[T[m]];
                                    else
                                        d[P[m]]=d[T[m]]+d[H[m]];
                                    end;elseif R>=31 then
                                    if R==32 then
                                        u=a[H[m]];
                                        d[T[m]]=u[7][u[6]];
                                    else
                                        u,n,L=P[m],T[m],H[m];
                                        e=n<2097152 and 7 or 14;
                                        X,Y=U(n,h(1,e)-1),k(n,e);
                                        local a,z,f=T,Q:Hs(X),Q:Hs(e);
                                        a[m]=Q:Hs(s(z,63)+Q:rs(1039804592,4294967295)+(Q:rs(3255162704,f)+Q:rs(3255162704,(b(f)))));
                                        f,a=H,Q:Hs(L);
                                        f[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,a)+(Q:rs(2147483648,126)+Q:rs(2147483647,(b((s(a,126)))))));
                                        a,f,z=P,Q:Hs(u),Q:Hs(X);
                                        a[m]=Q:Hs(s(f,14)+Q:rs(706890204,4294967295)+(Q:rs(3588077092,z)+Q:rs(3588077092,(b(z)))));
                                        a,z,f=Z,Q:Hs(Y),Q:Hs(m);
                                        a[m]=Q:Hs(s(z,123)+Q:rs(1005911225,4294967295)+(Q:rs(3289056071,f)+Q:rs(3289056071,(b(f)))));
                                        m-=1;
                                    end;
                                else
                                    u,n,L=P[m],T[m],H[m];
                                    e,X=d[u],u+n;
                                    Y=d[X];
                                    p(d,u+1,X-1,L+1,e);
                                    p(Y,1,Y[A],L+n,e);
                                end;elseif R>=38 then
                                if R<41 then
                                    if R<39 then
                                        d[P[m]]=O[m]+C[m];elseif R==40 then
                                        Q[O[m]]=r[m];
                                    else
                                        m=if d[P[m]]then T[m]else H[m];
                                    end;elseif R<42 then
                                    local a,z,f=H[m],r[m],d[T[m]];
                                    local o,N=U(z,4294967295),U(f,4294967295);
                                    local z,f,V,t=U(o,65535),k(o,16),U(N,65535),k(N,16);
                                    d[a]=U(z*V+h(U(z*t+f*V,65535),16),4294967295)%4294967296;elseif R~=43 then
                                    d[H[m]]=S(d[T[m]](d[P[m]]));
                                else
                                    u,n,L=T[m],P[m],H[m];
                                    e=u+n;
                                    d[u]=S(d[u](W(d,u+1,e)));
                                end;elseif R>=35 then
                                if R>=36 then
                                    if R==37 then
                                        m=if d[P[m]]<=T[m]then H[m]else m;
                                    else
                                        d[H[m]][C[m]]=r[m];
                                    end;
                                else
                                    Q[r[m]]=d[H[m]];
                                end;elseif R~=34 then
                                u,n=P[m],d[H[m]];
                                d[u+1]=n;
                                d[u]=n[C[m]];
                            else
                                d[P[m]]=d[H[m]](d[T[m]]);
                            end;elseif R>=66 then
                            if R<77 then
                                if R<71 then
                                    if R<68 then
                                        if R==67 then
                                            u,n,L=P[m],T[m],H[m];
                                            e,X=u+L-1,u+n;
                                            Y=d[X];
                                            J=Y[A];
                                            Y[A]=n+J-1;
                                            p(Y,1,J,n,Y);
                                            p(d,u+1,X-1,1,Y);
                                            B=S(d[u](W(Y,1,Y[A])));
                                            p(B,1,L,u,d);
                                        else
                                            d[H[m]]=d[T[m]]>=d[P[m]];
                                        end;elseif R<69 then
                                        d[P[m]]=d[T[m]](O[m]);elseif R==70 then
                                        d[P[m]][O[m]]=d[T[m]];
                                    else
                                        d[P[m]]=d[H[m]][T[m]];
                                        d[T[m+1]](d[H[m+1]]);
                                        d[P[m+2]]=d[H[m+2]][T[m+2]];
                                        d[T[m+3]](d[H[m+3]]);
                                        m+=3;
                                    end;elseif R<74 then
                                    if R>=72 then
                                        if R==73 then
                                            d[H[m]]=d[T[m]]-d[P[m]];
                                        else
                                            d[P[m]][T[m]]=d[H[m]];
                                        end;
                                    else
                                        local a,J,A=_,T[m],P[m];
                                        local _=a[a[1]];
                                        a=_[6];
                                        local z=s(a[J],376724272);
                                        a[J]=z;
                                        a,J=_[5],z+1;
                                        z=v(a,J);
                                        local f,o;
                                        if z<128 then
                                            f,o=z,J+1;
                                        else
                                            _=v(a,J+1);
                                            if _<128 then
                                                f,o=z-128+_*128,J+2;
                                            else
                                                local N=v(a,J+2);
                                                if N<128 then
                                                    f,o=(z-128)*128+(_-128)+N*16384,J+3;
                                                else
                                                    local B=v(a,J+3);
                                                    f,o=(z-128)*16384+(_-128)*2097152+(N-128)+B%128*128+(B-B%128)*2097152,J+4;
                                                end;
                                            end;
                                        end;
                                        for _=o,o+f-1,1 do
                                            D(a,_,(s(v(a,_),A)));
                                        end;
                                        T[m],P[m],H[m],Z[m]=71,31,10,78;
                                    end;elseif R>=75 then
                                    if R~=76 then
                                        d[T[m]]=r[m];
                                    else
                                        d[P[m]]={};
                                    end;
                                else
                                    local a,_,J=P[m],d[T[m]],d[H[m]];
                                    local A,v=U(_,4294967295),U(J,4294967295);
                                    local _,J,D,z=U(A,65535),k(A,16),U(v,65535),k(v,16);
                                    d[a]=U(_*D+h(U(_*z+J*D,65535),16),4294967295)%4294967296;
                                end;elseif R<82 then
                                if R<79 then
                                    if R~=78 then
                                        d[T[m]]=P[m];
                                    end;elseif R<80 then
                                    u,n,L,e=H[m],q();
                                    if n then
                                        d[u+1]=L;
                                        d[u+2]=e;
                                        m=P[m];
                                    end;elseif R==81 then
                                    m=H[m];
                                else
                                    d[H[m]]=d[T[m]]%P[m];
                                end;elseif R>=85 then
                                if R<86 then
                                    d[T[m]]=d[H[m]]~=r[m];elseif R~=87 then
                                    d[T[m]]=x[O[m]];
                                else
                                    d[T[m]]=d[H[m]][d[P[m]]];
                                end;elseif R<83 then
                                d[T[m]]=d;elseif R~=84 then
                                u,n,L=T[m],H[m],P[m];
                                e,X,Y=u+L-1,u+n,S(d[u](W(d,u+1,u+n)));
                                p(Y,1,L,u,d);
                            else
                                d[P[m]]=d[H[m]][T[m]];
                            end;elseif R>=55 then
                            if R>=60 then
                                if R>=63 then
                                    if R>=64 then
                                        if R~=65 then
                                            d[H[m]][d[P[m]]]=d[T[m]];
                                        else
                                            q,i,F,E=E[9],E[8],E[5],E[6];
                                        end;
                                    else
                                        u,n,L=T[m],H[m],P[m];
                                        e=L<16384 and 7 or(L<2097152 and 14 or 21);
                                        X,Y=U(L,h(1,e)-1),k(L,e);
                                        local a,_,J=T,Q:Hs(u),Q:Hs(X);
                                        a[m]=Q:Hs(s(_,27)+Q:rs(1098301410,4294967295)+(Q:rs(3196665886,J)+Q:rs(3196665886,(b(J)))));
                                        J,_=H,Q:Hs(n);
                                        J[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,_)+(Q:rs(2147483648,125)+Q:rs(2147483647,(b((s(_,125)))))));
                                        P[m]=Q:Hs(s(Q:Hs(X),97)+Q:rs(1318588441,4294967295)+(Q:rs(2976378855,97)+Q:rs(2976378855,(b(97)))));
                                        J,a,_=Z,Q:Hs(Y),Q:Hs(u);
                                        J[m]=Q:Hs(s(a,62)+Q:rs(57004521,4294967295)+(Q:rs(4237962775,_)+Q:rs(4237962775,(b(_)))));
                                        m-=1;
                                    end;elseif R>=61 then
                                    if R~=62 then
                                        d[H[m]]=d[P[m]]%4294967296;
                                    else
                                        Q[H[m]]=d[T[m]];
                                    end;
                                else
                                    d[T[m]]=O[m]+d[P[m]];
                                end;elseif R<57 then
                                if R==56 then
                                    if M then
                                        for a in I,M,nil do
                                            if M then
                                                local _=M[a];
                                                if _ then
                                                    _[7]=_;
                                                    _[3]=d[a];
                                                    _[6]=3;
                                                    M[a]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return d[H[m]],d[P[m]];
                                else
                                    d[T[m]]=d[H[m]]<P[m];
                                end;elseif R<58 then
                                d[P[m]]=T[m]-d[H[m]];elseif R==59 then
                                d[H[m]][C[m]]=P[m];
                            else
                                u,n,L=T[m],H[m],P[m];
                                e=n<16384 and 7 or(n<2097152 and 14 or 21);
                                X,Y=U(n,h(1,e)-1),k(n,e);
                                local a,_,J=T,Q:Hs(u),Q:Hs(Y);
                                a[m]=Q:Hs(s(_,60)+Q:rs(517614747,4294967295)+(Q:rs(3777352549,J)+Q:rs(3777352549,(b(J)))));
                                a,J,_=H,Q:Hs(X),Q:Hs(m);
                                a[m]=Q:Hs(s(J,32)+Q:rs(1559175506,4294967295)+(Q:rs(2735791790,_)+Q:rs(2735791790,(b(_)))));
                                a,J=P,Q:Hs(L);
                                a[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,J)+(Q:rs(2147483648,16)+Q:rs(2147483647,(b((s(J,16)))))));
                                a,J=Z,Q:Hs(Y);
                                a[m]=Q:Hs(Q:rs(857992626,J)+Q:rs(857992626,100)+(Q:rs(2578982044,(c(100,J)))+Q:rs(857992627,(s(J,100)))));
                                m-=1;
                            end;elseif R>=49 then
                            if R>=52 then
                                if R>=53 then
                                    if R~=54 then
                                        d[T[m]]=w(P[m]);
                                    else
                                        d[P[m]]=d[T[m]];
                                    end;
                                else
                                    u,n,L=T[m],H[m],P[m];
                                    e=u<16384 and 7 or(u<2097152 and 14 or 21);
                                    X,Y=U(u,h(1,e)-1),k(u,e);
                                    local a,_,J=T,Q:Hs(X),Q:Hs(n);
                                    a[m]=Q:Hs(s(_,65)+Q:rs(4672552,4294967295)+(Q:rs(4290294744,J)+Q:rs(4290294744,(b(J)))));
                                    a,_=H,Q:Hs(n);
                                    a[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,_)+(Q:rs(2147483648,115)+Q:rs(2147483647,(b((s(_,115)))))));
                                    _,J=P,Q:Hs(L);
                                    _[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,J)+(Q:rs(2147483648,45)+Q:rs(2147483647,(b((s(J,45)))))));
                                    a,_=Z,Q:Hs(Y);
                                    a[m]=Q:Hs(Q:rs(2147483649,4294967295)+Q:rs(2147483648,_)+(Q:rs(2147483648,96)+Q:rs(2147483647,(b((s(_,96)))))));
                                    m-=1;
                                end;elseif R>=50 then
                                if R==51 then
                                    d[T[m]](d[H[m]],r[m]);
                                else
                                    d[P[m]]=d[H[m]]<=d[T[m]];
                                end;
                            else
                                if M then
                                    for Q in I,M,nil do
                                        if M then
                                            local a=M[Q];
                                            if a then
                                                a[7]=a;
                                                a[3]=d[Q];
                                                a[6]=3;
                                                M[Q]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return O[m];
                            end;elseif R<46 then
                            if R~=45 then
                                d[H[m]]=d[P[m]]<=T[m];
                            else
                                u,n,L=H[m],T[m],P[m];
                                e=d[u];
                                p(d,u+1,u+n,L+1,e);
                            end;elseif R<47 then
                            d[T[m]]=P[m];
                            d[T[m+1]]=P[m+1];
                            m+=1;elseif R~=48 then
                            d[T[m]]=d[P[m]]();
                        else
                            d[T[m]](d[H[m]]);
                        end;
                        m+=1;
                    end;
                end;
            end;
        end;
    end;
end,[98]=coroutine.running,[83]=bit32.bor,L=function(Q,a,_,R,J,x,w,E)
    if a<=84 then
        local h=Q[28](x,2+w);
        local U,k=not(128<=h)and 136 or 267,J[1];
        return U,J[2],k,R,h;elseif a<=85 then
        local a=Q[28](x,1+w);
        local Q,x=not(128<=a)and 127 or 129,J[1];
        return Q,J[2],x,a,_;
    else
        local Q,a=not(E[E[2]]~=0)and 49 or 135,J[1];
        return Q,J[2],a,R,_;
    end;
end,I=function(Q,a,_,R,J,x,w,E,h,U,k)
    if x<=57 then
        if x<=56 then
            local s,b,c,A=Q[28](_,3+a),(R-128)*16384,(J-128)*2097152,E-128;
            local E,p=s%128*128,(s-s%128)*2097152;
            local s,S,W=b+A+c+(E+p),4+a,U[1];
            return 60,U[2],W,w,h,S,k,s;
        else
            local E=R-128;
            local s,b,c=128*J+E,2+a,U[1];
            return 194,U[2],c,w,h,b,k,s;
        end;elseif x<=58 then
        local E=R-128;
        local s,b,c=J*128+E,2+a,U[1];
        return 16,U[2],c,w,h,b,k,s;elseif x<=59 then
        local J=h-128;
        local x,E,s=a*128+J,w+2,U[1];
        return 161,U[2],s,E,x,a,k,R;
    else
        w[k]=R;
        local R=Q[28](_,a);
        local Q,_=R<128 and 323 or 289,U[1];
        return Q,U[2],_,w,h,a,16,R;
    end;
end,ZW=function(Q,a,_,R,J,x,w,E,h,U)
    if _<=266 then
        J[w]=x;
        local _=Q[28](U,E);
        local J,k=not not(128<=_)and 11 or 67,R[1];
        return J,R[2],k,E,10,_;
    else
        local _,J,k,s=Q[28](U,E+3),(x-128)*16384,(h-128)*2097152,a-128;
        local Q=_%128*128;
        local a,x,h=2097152*(_-_%128)+s+J+Q+k,E+4,R[1];
        return 164,R[2],h,x,w,a;
    end;
end,[57]=table.create,zW=function(Q,a,_,R,J,x,w,E,h,U)
    if x<=326 then
        J[w]=E-E%1;
        local E=_[1];
        return 147,_[2],E,h,R,a;elseif x<=327 then
        local x=Q[28](U,2+R);
        local E,k=not not(128<=x)and 125 or 302,_[1];
        return E,_[2],k,h,R,x;
    else
        local x,E,k,s=Q[28](U,R+3),16384*(h-128),(w-128)*2097152,J-128;
        local Q=128*(x%128);
        local J,w,h=E+(s+2097152*(x-x%128)+(Q+k)),R+4,_[1];
        return 241,_[2],h,J,w,a;
    end;
end,rT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if E<=167 then
        h(a,R,(Q[22](U,b)));
        local E,h=7,(s+c*k)%256;
        Q[73](a,E,(Q[22](Q[28](J,E+x),h,_)));
        E=8;
        local U=(s+h*c)%256;
        Q[73](a,E,(Q[22](Q[28](J,x+E),U,_)));
        return 71,c,9,(c*U+s)%256;
    else
        local Q,a,_=w[4],w[2],w[5];
        local J,x=Q+a,a<=0;
        local Q,E,h=not x,J>=_,J<=_;
        a=x and E or Q and h;
        w[4]=J;
        if a then
            return 138,J,R,k;
        else
            return 11,c,R,k;
        end;
    end;
end,[60]=select,a={46010,3215995688,1010331953,3280364914,635083801,1060118949,2317654876,1005376209,576367242},zs=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c,A)
    if b<=96 then
        local b,p,S=U[2],U[5],U[1];
        local W,v=b+p,p<=0;
        local b,D,I=not v,W>=S,W<=S;
        p=v and D or b and I;
        U[2]=W;
        if p then
            return 214,R,W;
        else
            return 190,R,E;
        end;
    else
        _(x,k,(Q[22](c(w,J),a,s)));
        local _,J=2,(h+a*A)%256;
        Q[73](x,_,(Q[22](s,Q[28](w,_+R),J)));
        _=3;
        local a=(J*A+h)%256;
        Q[73](x,_,(Q[22](Q[28](w,R+_),a,s)));
        return 15,Q[53](x,E),E;
    end;
end,F=function(Q,a,_,R,J,x,w,E,h,U)
    if U<=145 then
        local k,s=1+a,J[1];
        return 161,J[2],s,k,E,R,h;elseif U<=146 then
        local U,k,s,b=Q[28](x,E+3),(h-128)*16384,2097152*(_-128),w-128;
        local Q,_=U%128*128,(U-U%128)*2097152;
        local x,w,U=k+Q+(b+s)+_,4+E,J[1];
        return 50,J[2],U,a,w,R,x;
    else
        local Q,_=1+R,J[1];
        return 318,J[2],_,a,E,Q,h;
    end;
end,[59]=getmetatable,[50]=buffer.fromstring,KT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if h<=153 then
        if h<=152 then
            local c=(E-128)*128+(J-128+16384*R);
            return 183,k,_,w+3,c,a,U,b,x;
        else
            local c,A=12,(J+a*R)%256;
            Q[73](s,c,(Q[22](_,A,(Q[28](E,k+c)))));
            c=13;
            local p=(A*R+J)%256;
            Q[73](s,c,(Q[22](p,Q[28](E,k+c),_)));
            return 169,k,_,w,E,14,(J+p*R)%256,Q[73],Q[28];
        end;elseif h<=154 then
        local J=(k*s+a)%256;
        Q[73](U,b,(Q[22](Q[28](R,_+b),J,E)));
        return 27,J,_,w,E,a,U,b,x;
    else
        local R=_+1;
        local _=Q[28](E,R);
        return 128>_ and 185 or 141,k,R,_,E,a,U,b,x;
    end;
end,E=function(Q,Q,a,_,R,J,x)
    if Q<=46 then
        local Q=_-128;
        local w,E,h=x*128+Q,R+2,J[1];
        return 77,J[2],h,E,a,w;
    else
        local Q=a-128;
        local a,x,w=_*128+Q,2+R,J[1];
        return 132,J[2],w,x,a,_;
    end;
end,Z=function(Q,a,_,R,J,x,w,E,h,U,k)
    if a<=52 then
        if a<=51 then
            local s=Q[28](E,_+1);
            local _,E=128>s and 59 or 18,k[1];
            return _,k[2],E,s,x,h;
        else
            local _=(x-128)*128;
            local E,s,b=J-128+(_+h*16384),3+w,k[1];
            return 132,k[2],b,s,E,h;
        end;elseif a<=53 then
        local _=h-128;
        local J,E,s=128*R+_,w+2,k[1];
        return 320,k[2],s,E,x,J;elseif a<=54 then
        local a=Q[28](U,1+w);
        local Q,_=not not(a>=128)and 90 or 46,k[1];
        return Q,k[2],_,w,x,a;
    else
        local Q,a=1+w,k[1];
        return 50,k[2],a,Q,x,h;
    end;
end,R=function(Q,a,_,R,J,x,w,E,h)
    if E<=97 then
        local E,U,k,s=Q[28](R,_+3),(h-128)*16384,(x-128)*2097152,w-128;
        local b,c=128*(E%128),(E-E%128)*2097152;
        local E,A,p=b+k+c+(s+U),_+4,a[1];
        return 270,a[2],p,E,A,x,w;
    else
        local x,w=J[7],Q[28](R,_);
        local Q,R=not(128>w)and 282 or 156,a[1];
        return Q,a[2],R,h,_,x,w;
    end;
end,Cs=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if k<=42 then
        local k,b,c,A,p,S=s+1,45,79,(w+23)%256,Q[1](12),0;
        local W=(c+A*b)%256;
        Q[73](p,S,(Q[22](23,Q[28](_,S+k),W)));
        return 127,k,23,b,c,p,1,(b*W+c)%256,h;
    else
        local _=(U+J*E)%256;
        Q[73](a,x,(Q[22](s,_,(Q[28](R,w+x)))));
        local J,x=7,(U+_*E)%256;
        Q[73](a,J,(Q[22](x,Q[28](R,w+J),s)));
        return 80,w,s,R,U,a,8,U+x*E,256;
    end;
end,qW=function(Q,a,_,R,J,x,w,E,h,U)
    if E<=236 then
        if E<=235 then
            local k,s=1+h,a[1];
            return 230,a[2],s,k,_,R;
        else
            local k,s,b=w[3],w[5],w[2];
            local c,A=k+s,s<=0;
            local s,p,S=not A,c>=b,c<=b;
            k=A and p or s and S;
            w[3]=c;
            if k then
                A=a[1];
                return 28,a[2],A,h,c,R;
            else
                S=a[1];
                return 152,a[2],S,h,_,R;
            end;
        end;elseif E<=237 then
        local w,k=1+h,a[1];
        return 271,a[2],k,w,_,R;elseif E<=238 then
        local w,E,k=_-128+R*128,h+2,a[1];
        return 260,a[2],k,E,w,R;
    else
        local w,E,k,s=Q[28](J,3+h),(R-128)*16384,2097152*(x-128),U-128;
        local Q,R=w%128*128,(w-w%128)*2097152;
        local J,x,w=Q+E+R+(k+s),h+4,a[1];
        return 70,a[2],w,x,_,J;
    end;
end,OW=function(Q,a,_,R,J,x,w,E,h,U,k)
    if x<=175 then
        if x<=174 then
            local s,b,c,A=Q[28](h,3+a),(J-128)*16384,(_-128)*2097152,R-128;
            local p,S,W=b+(s%128*128+(s-s%128)*2097152)+(c+A),4+a,U[1];
            return 284,U[2],W,E,k,S,p,_,R;
        else
            local s=(k-128)*128;
            local b,c,A=a-128+16384*J+s,3+E,U[1];
            return 161,U[2],A,c,b,a,J,_,R;
        end;elseif x<=176 then
        local s=Q[28](h,a+1);
        local Q,h=not(128<=s)and 113 or 66,U[1];
        return Q,U[2],h,E,k,a,J,_,s;elseif x<=177 then
        local Q,x=(_-128)*128,R-128;
        local h,s,b=16384*w+Q+x,3+a,U[1];
        return 93,U[2],b,E,k,s,J,h,R;
    else
        local Q,x=a+1,U[1];
        return 132,U[2],x,E,k,Q,J,_,R;
    end;
end,[18]=error,[97]=(0),[45]=function(Q,a,_)
    return function()
        local _,R,J,x,w,E,h,U,k,s,b,c,A=10;
        while true do
            if _<=4 then
                if _<=1 then
                    if _<=0 then
                        local p,S,W=R[1],R[5],R[3];
                        local v,D=p+S,S<=0;
                        local p,S,I=not D,v>=W,v<=W;
                        W=D and S or p and I;
                        R[1]=v;
                        if W then
                            _,J=3,v;
                        else
                            _=6;
                        end;
                    else
                        local p,S=k-1,1+0;
                        _,R=0,{c-S,nil,p+0,R,S};
                    end;elseif _<=2 then
                    return b;elseif _<=3 then
                    local p=Q[125](w+1,255);
                    local S=Q[125](E+s[p],255);
                    s[p],s[S]=s[S],s[p];
                    local W=s[Q[125](s[p]+s[S],255)];
                    Q[73](b,J,(Q[22](Q[28](h,U+J),W)));
                    _,w,E=0,p,S;
                else
                    _,R=1,R[3];
                end;elseif _<=7 then
                if _<=5 then
                    local p=Q[125](w+1,255);
                    local S=Q[125](E+s[p],255);
                    s[p],s[S]=s[S],s[p];
                    local W,v=Q[83](0,(Q[67](s[Q[125](s[p]+s[S],255)],0))),Q[125](p+1,255);
                    p=Q[125](S+s[v],255);
                    _,J,x,w,E=8,W,v,p,s[p];elseif _<=6 then
                    _,R=2,R[4];
                else
                    local p,S=Q[67](E,16),Q[125](x+1,255);
                    local W=Q[125](w+s[S],255);
                    local v,D=s[W],s[S];
                    s[S]=v;
                    s[W]=D;
                    D=Q[83](J,p,(Q[67](s[Q[125](s[S]+s[W],255)],24)));
                    Q[41](b,A,(Q[22](Q[88](h,U+A),D)));
                    _,J,x,w,E=9,S,W,S,W;
                end;elseif _<=8 then
                s[x],s[w]=E,s[x];
                local p,S=Q[83](J,(Q[67](s[Q[125](s[x]+s[w],255)],8))),Q[125](x+1,255);
                local W=Q[125](w+s[S],255);
                s[S],s[W]=s[W],s[S];
                _,J,x,w,E=7,p,S,W,s[Q[125](s[S]+s[W],255)];elseif _<=9 then
                local J,x,p=R[1],R[2],R[4];
                local S,W=J+x,x<=0;
                local J,v,D=not W,S>=p,S<=p;
                x=W and v or J and D;
                R[1]=S;
                if x then
                    _,A=5,S;
                else
                    _=4;
                end;
            else
                local J=a[1][7][a[1][6]];
                local x=a[2][7][a[2][6]];
                local A=Q[63](J)-x;
                local p,S,W=a[3][7][a[3][6]],Q[1](A),A-A%4;
                local Q,a=W-1,4+0;
                _,R,w,E,h,U,k,s,b,c=9,{0-a,a,R,Q+0,nil},0,0,J,x,A,p,S,W;
            end;
        end;
    end;
end,[104]=xpcall,g=function(Q,Q,a,_,R,J,x,w,E)
    if E<=42 then
        if E<=41 then
            local h,U=w+1,J[1];
            return 243,J[2],U,x,h,a,_,Q;
        else
            local h,U,k=_-128+128*Q,w+2,J[1];
            return 188,J[2],k,x,U,a,h,Q;
        end;elseif E<=43 then
        local h=(a-128)*128;
        local U,k,s=_-128+16384*Q+h,w+3,J[1];
        return 305,J[2],s,x,k,U,_,Q;elseif E<=44 then
        local E=J[2][7];
        if not not E then
            local h=J[1];
            return 86,J[2],h,E,w,a,_,Q;
        else
            local E=J[1];
            return 269,J[2],E,x,w,a,_,Q;
        end;
    else
        local E,h,U=Q-128+128*R,w+2,J[1];
        return 70,J[2],U,x,h,a,_,E;
    end;
end,fs=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if R<=112 then
        if R<=111 then
            return w>93 and 232 or 42,x,U,s;
        else
            return not not(w<31)and 227 or 23,x,U,s;
        end;elseif R<=113 then
        return 145,1,U,s;
    else
        h(a,U,J);
        local R,J=4,(k+_*s)%256;
        Q[73](a,R,(Q[22](Q[28](w,E+R),J,x)));
        R=5;
        local h=(J*_+k)%256;
        Q[73](a,R,(Q[22](Q[28](w,R+E),h,x)));
        return 209,x,6,k+h*_;
    end;
end,[88]=buffer.readu32,mW=function(Q,a,_,R,J,x,w,E,h,U)
    if R<=186 then
        _[a]=E;
        local k,s=Q[57](h),Q[57](h);
        _[_[13]]=k;
        _[_[11]]=s;
        s=1+0;
        local b,c={x,s,1-s,h+0,nil},w[1];
        return 198,b,w[2],c,k,a,E;elseif R<=187 then
        local R,k=0==h and 126 or 118,w[1];
        return R,x,w[2],k,h,a,E;
    else
        _[a]=E;
        local a=Q[28](U,J);
        local Q,_=128>a and 225 or 176,w[1];
        return Q,x,w[2],_,h,2,a;
    end;
end,NT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if s<=209 then
        local c=b%256;
        Q[73](J,k,(Q[22](w,Q[28](U,h+k),c)));
        local A,p=7,(E+c*_)%256;
        Q[73](J,A,(Q[22](Q[28](U,A+h),w,p)));
        return 15,Q[11](Q[87](J,x),(Q[87](J,4))),k,b;elseif s<=210 then
        a(J,k,(Q[22](w,R,b)));
        local a,R=4,(b*_+E)%256;
        Q[73](J,a,(Q[22](R,w,(Q[28](U,h+a)))));
        a=5;
        local x=(E+_*R)%256;
        Q[73](J,a,(Q[22](x,w,(Q[28](U,h+a)))));
        return 43,h,x,6;
    else
        return not(14<U)and 41 or 156,h,k,b;
    end;
end,hW=function(Q,a,_,R,J,x,w,E)
    if x<=1 then
        if x<=0 then
            local h=(E-128)*128;
            local U=J-128+(_*16384+h);
            return 11,a,3+w,U,J,_;
        else
            return 17,1+a,w,E,J,_;
        end;elseif x<=2 then
        local x=_-128+R*128;
        return 12,a,2+w,E,J,x;
    else
        local R=Q[28](a,w);
        return not(128<=R)and 13 or 7,a,w,5,R,_;
    end;
end,Q=function(Q,a,_,R,J,x)
    if x<=35 then
        local w=Q[28](J,R+2);
        local E,h=not(w>=128)and 155 or 206,a[1];
        return E,a[2],h,R,w;elseif x<=36 then
        local x,w=1+R,a[1];
        return 179,a[2],w,x,_;
    else
        local _=Q[28](J,R+2);
        local Q,J=not(_>=128)and 75 or 68,a[1];
        return Q,a[2],J,R,_;
    end;
end,t=function(Q,a,_,R,J,x,w,E)
    if E<=88 then
        if E<=87 then
            local h=Q[28](x,J);
            local U,k=not(128<=h)and 272 or 0,R[1];
            return U,R[2],k,h,a,w;
        else
            local h=Q[28](x,2+J);
            local U,k=not not(128<=h)and 185 or 123,R[1];
            return U,R[2],k,_,a,h;
        end;elseif E<=89 then
        local h=Q[28](x,J+2);
        local U,k=128>h and 312 or 274,R[1];
        return U,R[2],k,_,a,h;elseif E<=90 then
        local E=Q[28](x,2+J);
        local h,U=128>E and 325 or 63,R[1];
        return h,R[2],U,_,a,E;
    else
        local a=Q[28](x,J);
        local Q,J=not(128>a)and 180 or 264,R[1];
        return Q,R[2],J,_,a,w;
    end;
end,jW=function(Q,a,_,R,J,x,w,E)
    if R<=240 then
        local h=Q[28](_,x+1);
        local U,k=not(h>=128)and 33 or 290,a[1];
        return U,a[2],k,E,x,J,h;elseif R<=241 then
        local R=Q[28](_,x);
        local h,U=not(128>R)and 80 or 8,a[1];
        return h,a[2],U,E,x,R,w;
    else
        local R,h,U,k=Q[28](_,3),16384*(E-128),(x-128)*2097152,J-128;
        local Q=R%128*128;
        local _,x=U+(k+2097152*(R-R%128)+h+Q),a[1];
        return 187,a[2],x,_,4,J,w;
    end;
end,QW=function(Q,a,_,R,J,x,w,E,h,U)
    if w<=243 then
        E[a]=h;
        local k,s=E[4],Q[28](J,_);
        local Q,J=not(s<128)and 298 or 133,R[1];
        return Q,R[2],J,_,k,s;elseif w<=244 then
        local Q,J=(h-128)*128,x-128;
        local w,E,k=16384*U+Q+J,_+3,R[1];
        return 179,R[2],k,E,a,w;
    else
        local Q,J=128*(h-128),x-128;
        local x,w,E=16384*U+(J+Q),3+_,R[1];
        return 308,R[2],E,w,a,x;
    end;
end,[99]=string.rep,CT=function(Q,a,_,R,J,x,w,E,h)
    if E<=218 then
        local E,U,k=x[2],x[1],x[4];
        local s,b=E+U,U<=0;
        local E,U,c=not b,s>=k,s<=k;
        k=b and U or E and c;
        x[2]=s;
        if k then
            return 34,h,s;
        else
            return 161,h,R;
        end;
    else
        local x,E,U,k=Q[28](J,h+3),(a-128)*16384,(w-128)*2097152,_-128;
        local Q=x%128*128;
        local a,_=U+2097152*(x-x%128)+(E+k+Q),4+h;
        return 101,a,R;
    end;
end,os=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c,A)
    if k<=104 then
        return 15,a,Q[105](J,s,x),b,c,U,E,h,w,_,A;elseif k<=105 then
        local k,p,S,W,v=Q[95],(s+232)%256,Q[1](R),R-1,1+0;
        local R=0-v;
        return 74,{a,W+0,nil,R,v},p,232,k,45,79,S,w,_,A;
    else
        local _=h%256;
        Q[73](U,E,(Q[22](Q[28](b,s+E),_,x)));
        local R,w=5,(c+_*J)%256;
        Q[73](U,R,(Q[22](x,w,(Q[28](b,s+R)))));
        R=6;
        _=(J*w+c)%256;
        return 167,a,s,b,c,U,R,_,Q[73],Q[28](b,R+s),(Q[22](x,_));
    end;
end,[95]=buffer.tostring,[1]=buffer.create,[93]=string.byte,Y=function(Q,a,_,R,J,x,w,E,h,U,k)
    if R<=17 then
        local s=Q[28](a,U+1);
        local a,U=not(s<128)and 173 or 40,x[1];
        return a,x[2],U,k,s,w;elseif R<=18 then
        local a=Q[28](_,2+J);
        local Q,_=not not(128<=a)and 144 or 175,x[1];
        return Q,x[2],_,a,h,w;
    else
        local Q,a,_=E[4],E[3],E[5];
        local R,J=Q+a,a<=0;
        local a,U,s=not J,R>=_,R<=_;
        Q=J and U or a and s;
        E[4]=R;
        if Q then
            U=x[1];
            return 24,x[2],U,k,h,R;
        else
            _=x[1];
            return 319,x[2],_,k,h,w;
        end;
    end;
end,u=function(Q,a,_,R,J,x,w,E,h)
    if w<=12 then
        local U,k,s,b=Q[28](x,3+a),(J-128)*16384,(E-128)*2097152,R-128;
        local R=U%128*128;
        local c,A,p=k+(b+2097152*(U-U%128))+(s+R),a+4,h[1];
        return 221,h[2],p,_,A,c,E;elseif w<=13 then
        local R=Q[28](x,a+1);
        local Q,x=not(128<=R)and 201 or 99,h[1];
        return Q,h[2],x,_,a,J,R;
    else
        local Q,R=(_-128)*128,J-128;
        local _,x,w=E*16384+(Q+R),a+3,h[1];
        return 270,h[2],w,_,x,J,E;
    end;
end,[115]=getfenv,[24]=string.gsub,B=function(Q,a,_,R,J,x,w,E,h,U)
    if U<=21 then
        if U<=20 then
            local k,s,b=x-128+_*128,R+2,h[1];
            return 193,h[2],b,s,k,_,E;
        else
            local k=Q[28](w,R+2);
            local s,b=not(128<=k)and 244 or 96,h[1];
            return s,h[2],b,R,x,k,E;
        end;elseif U<=22 then
        local k,s=R+1,h[1];
        return 275,h[2],s,k,x,_,E;elseif U<=23 then
        local U=Q[28](w,2+R);
        local Q,w=not(128>U)and 148 or 103,h[1];
        return Q,h[2],w,R,x,_,U;
    else
        a[_]=J;
        local Q=h[1];
        return 19,h[2],Q,R,x,_,E;
    end;
end,ps=function(Q,a,_,R,J,x,w,E)
    if _<=18 then
        if _<=17 then
            Q[97]=E;
            local h=Q:m(x,w);
            return 24,Q[h[h[3]]](Q,Q.O,h,nil,nil),a,R,J;
        else
            local x=Q[28](E,w+2);
            if not(x>=128)then
                return 5,x,a,R,J;
            else
                return 16,E,x,R,J;
            end;
        end;elseif _<=19 then
        local _=Q[28](E,w+2);
        return not(128>_)and 6 or 27,E,a,R,_;
    else
        local _=Q[28](E,w+1);
        return not(128<=_)and 2 or 19,E,a,_,J;
    end;
end,[123]=string.match,[12]=string.format,d=function(Q,a,_,R,J,x,w,E,h)
    if _<=67 then
        if _<=66 then
            local U=Q[28](a,J+2);
            local k,s=not(128>U)and 2 or 247,R[1];
            return k,R[2],s,J,x,U;
        else
            local U,k=1+J,R[1];
            return 212,R[2],k,U,x,w;
        end;elseif _<=68 then
        local U,k,s,b=Q[28](a,J+3),16384*(x-128),(h-128)*2097152,w-128;
        local Q,a,c=128*(U%128)+(k+(U-U%128)*2097152)+(s+b),J+4,R[1];
        return 243,R[2],c,a,Q,w;elseif _<=69 then
        local Q,a=(x-128)*128,h-128;
        local _,U,k=16384*w+Q+a,J+3,R[1];
        return 275,R[2],k,U,_,w;
    else
        E[x]=h;
        local Q=R[1];
        return 219,R[2],Q,J,x,w;
    end;
end,[3]=buffer.readi8,XW=function(Q,a,_,R,J,x,w,E,h)
    if _<=215 then
        a[R]=w;
        local a=Q[28](x,J);
        local _,U=a<128 and 297 or 170,h[1];
        return _,h[2],U,J,4,a;
    else
        local a,_,U,k=Q[28](x,3+J),16384*(R-128),(w-128)*2097152,E-128;
        local Q,R,x=_+(128*(a%128)+(a-a%128)*2097152+(k+U)),4+J,h[1];
        return 132,h[2],x,R,Q,w;
    end;
end,KW=function(Q,a,_,R,J,x,w,E,h)
    if _<=180 then
        if _<=179 then
            x[R]=w;
            local x=Q[28](a,E);
            local U,k=not(x>=128)and 105 or 169,J[1];
            return U,J[2],k,E,13,x,h;
        else
            local x=Q[28](a,E+1);
            local U,k=not(x<128)and 23 or 3,J[1];
            return U,J[2],k,E,R,w,x;
        end;elseif _<=181 then
        local x=Q[28](a,E+2);
        local Q,a=not(x>=128)and 14 or 97,J[1];
        return Q,J[2],a,E,R,x,h;elseif _<=182 then
        local Q,a=1+E,J[1];
        return 164,J[2],a,Q,R,w,h;
    else
        local Q,a=1+E,J[1];
        return 307,J[2],a,Q,R,w,h;
    end;
end,T=function(Q,a,_,R,J,x,w,E,h)
    if a<=76 then
        local U=Q[28](x,h+2);
        local k,s=128>U and 280 or 146,J[1];
        return k,J[2],s,h,E,w,U;elseif a<=77 then
        _[E]=w;
        local a=Q[28](x,h);
        local Q,_=128>a and 203 or 141,J[1];
        return Q,J[2],_,h,7,a,R;
    else
        local Q,a,_=E-128+w*128,2+h,J[1];
        return 107,J[2],_,a,Q,w,R;
    end;
end,OT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c)
    if k<=149 then
        Q[73](c,w,(Q[22](Q[28](a,w+_),x,R)));
        local A,p=2,(U+R*E)%256;
        Q[73](c,A,(Q[22](p,Q[28](a,A+_),x)));
        A=3;
        return 224,h,A,(U+E*p)%256,Q[73],Q[28],_+A;elseif k<=150 then
        local a=Q[28](E,1+_);
        return not(128>a)and 178 or 47,a,w,R,b,J,s;
    else
        return not(U<=169)and 230 or 133,h,w,R,b,J,s;
    end;
end,wT=function(Q,a,_,R,J,x,w,E,h,U,k,s,b,c,A)
    if h<=172 then
        if h<=171 then
            local p,S,W,v,D,I=c+1,45,79,(101+a)%256,Q[1](8),0;
            local z=(v*S+W)%256;
            Q[73](D,I,(Q[22](101,Q[28](x,I+p),z)));
            return 182,E,p,101,S,J,x,W,D,1,(z*S+W)%256,Q[73],U,A;
        else
            return 223,E,a,c+1,w,J,x,b,s,k,R,_,U,A;
        end;elseif h<=173 then
        local R,h,k,s,b=c+1,45,79,(a+88)%256,0;
        return 19,E,R,88,w,J,h,k,Q[1](2),b,(k+h*s)%256,Q[73],Q[28],R+b;
    else
        local R,J,h,k,s=Q[95],(a+232)%256,Q[1](w),w-1,1+0;
        return 27,{E,s,0-s,k+0,nil},J,c,w,232,x,R,45,79,h,_,U,A;
    end;
end,[125]=bit32.band,yT=function(Q,a,_,R,J,x)
    if _<=134 then
        return 15,x+J*4294967296,R;elseif _<=135 then
        local _,w,E,h=J+1,(x+49)%256,Q[1](1),0;
        local J=(79+45*w)%256;
        Q[73](E,h,(Q[22](49,Q[28](a,_+h),J)));
        return 15,Q[28](E,R),R;
    else
        local _=Q[28](a,x+1);
        return not not(128<=_)and 137 or 51,x,_;
    end;
end,[48]=buffer.writebits,[113]=coroutine.resume,Gs="__index",N=function(Q,a,_,R,J,x,w,E,h)
    if h<=38 then
        local U,k,s=_-128+128*w,2+E,x[1];
        return 276,x[2],s,k,a,U;elseif h<=39 then
        local h,U,k,s=Q[28](R,E+3),(_-128)*16384,2097152*(w-128),J-128;
        local Q=h%128*128;
        local R,J,w=s+((h-h%128)*2097152+U)+Q+k,E+4,x[1];
        return 253,x[2],w,J,a,R;
    else
        local Q,R,J=a-128+128*_,2+E,x[1];
        return 221,x[2],J,R,Q,_;
    end;
end,GW=function(Q,a,_,R,J,x,w,E,h,U)
    if h<=196 then
        local k=Q[28](_,1+E);
        local s,b=not(k<128)and 209 or 311,U[1];
        return s,J,U[2],b,E,R,w,k;elseif h<=197 then
        local h={};
        x[x[6]]=h;
        local x,k,s=Q[88](_,E),4+E,1+0;
        local Q,_={nil,1-s,J,s,x+0},U[1];
        return 318,Q,U[2],_,k,1,h,a;
    else
        local Q,_,x=J[3],J[2],J[4];
        local h,k=Q+_,_<=0;
        local _,s,b=not k,h>=x,h<=x;
        Q=k and s or _ and b;
        J[3]=h;
        if Q then
            _=U[1];
            return 87,J,U[2],_,E,h,w,a;
        else
            x=U[1];
            return 32,J,U[2],x,E,R,w,a;
        end;
    end;
end,k=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if x<=150 then
        local b=Q[28](a,2+k);
        local c,A=not(b>=128)and 309 or 322,h[1];
        return c,_,h[2],A,s,w,E,k,J,b;elseif x<=151 then
        local x=J-128;
        local b,c,A=128*R+x,2+k,h[1];
        return 271,_,h[2],A,s,w,E,c,b,U;
    else
        local R,x=_[4],Q[28](a,0);
        local Q,a=not(x>=128)and 304 or 100,h[1];
        return Q,R,h[2],a,w,{},x,k,J,U;
    end;
end,[70]=bit32.rshift,v=function(Q,a,_,R,J,x,w)
    if J<=99 then
        local E=Q[28](_,R+2);
        local h,U=not(128<=E)and 200 or 268,w[1];
        return h,w[2],U,R,a,E;elseif J<=100 then
        local J=Q[28](_,1);
        local E,h=not(J>=128)and 254 or 130,w[1];
        return E,w[2],h,J,a,x;
    else
        local a=Q[28](_,R+1);
        local Q,_=not(a>=128)and 223 or 315,w[1];
        return Q,w[2],_,R,a,x;
    end;
end,[37]=string.unpack,m=function(Q,a,_)
    local R={[2]=a};
    local J,x,w,E,h,U,k,s,b,c,A,p,S=Q:r(R);
    local W,v=x,w;
    a=R[2];
    local x,D,I,z,f,o,N,i,H,d,Z,P=R[1],_,E,h,U,k,s,b,c,A,p,S;
    while J do
        if W<=163 then
            if W<=81 then
                if W<=40 then
                    if W<=19 then
                        if W<=9 then
                            if W<=4 then
                                if W<=1 then
                                    W,a,x,H,d=Q:G(W,H,d,o,i,v,R);
                                    continue;
                                else
                                    W,a,x,o,H,d=Q:w(i,H,d,R,W,Z,o);
                                    continue;
                                end;elseif W<=6 then
                                W,a,x,o,N,H=Q:J(o,i,H,R,N,z,W,d);
                                continue;
                            else
                                W,a,x,o,H=Q:i(W,Z,H,o,R,d,i);
                                continue;
                            end;elseif W<=14 then
                            if W<=11 then
                                W,a,x,o,N,d=Q:X(H,o,N,W,i,d,R);
                                continue;
                            else
                                W,a,x,f,o,N,H=Q:u(o,f,d,N,i,W,H,R);
                                continue;
                            end;elseif W<=16 then
                            W,a,x,o,N,H=Q:s(z,i,R,d,N,H,o,W);
                            continue;
                        else
                            W,a,x,N,H,Z=Q:Y(i,I,W,z,R,Z,v,H,o,N);
                            continue;
                        end;elseif W<=29 then
                        if W<=24 then
                            W,a,x,o,d,Z,P=Q:B(H,Z,o,N,d,i,P,R,W);
                            continue;
                        else
                            W,a,x,D,o,H,d=Q:q(d,i,f,H,R,W,Z,N,o,I,z,D);
                            continue;
                        end;elseif W<=34 then
                        W,v,a,x,o,N,H,d=Q:j(z,d,i,o,N,R,W,v,H);
                        continue;elseif W<=37 then
                        W,a,x,o,Z=Q:Q(R,Z,o,i,W);
                        continue;
                    else
                        W,a,x,o,N,H=Q:N(N,H,i,Z,R,d,o,W);
                        continue;
                    end;elseif W<=60 then
                    if W<=50 then
                        if W<=45 then
                            W,a,x,D,o,N,H,d=Q:g(d,N,H,Z,R,D,o,W);
                            continue;elseif W<=47 then
                            W,a,x,o,N,H=Q:E(W,N,H,o,R,d);
                            continue;
                        else
                            W,a,x,I,f,o,N,i,H,d=Q:C(z,W,P,o,d,f,R,N,Z,i,H,I);
                            continue;
                        end;elseif W<=55 then
                        W,a,x,o,N,d=Q:Z(W,z,Z,H,N,o,I,d,i,R);
                        continue;
                    else
                        W,a,x,z,f,o,N,H=Q:I(o,i,H,d,W,z,Z,f,R,N);
                        continue;
                    end;elseif W<=70 then
                    if W<=65 then
                        W,a,x,o,H,d=Q:P(Z,i,d,H,W,o,R);
                        continue;
                    else
                        W,a,x,o,H,Z=Q:d(i,W,R,o,H,Z,N,d);
                        continue;
                    end;elseif W<=75 then
                    W,a,x,o,N,H,d=Q:M(d,H,R,N,i,Z,o,W);
                    continue;elseif W<=78 then
                    W,a,x,o,N,H,Z=Q:T(W,z,Z,R,i,H,N,o);
                    continue;
                else
                    W,a,x,f,o,N,H=Q:W(i,o,f,W,N,R,H);
                    continue;
                end;elseif W<=122 then
                if W<=101 then
                    if W<=91 then
                        if W<=86 then
                            if W<=83 then
                                W,a,x,o,N,d=Q:V(H,d,o,i,N,R,W);
                                continue;
                            else
                                W,a,x,d,Z=Q:L(W,Z,d,R,i,o,z);
                                continue;
                            end;
                        else
                            W,a,x,H,d,Z=Q:t(d,H,R,o,i,Z,W);
                            continue;
                        end;elseif W<=96 then
                        if W<=93 then
                            W,a,x,d=Q:x(d,N,o,W,H,i,R,f);
                            continue;
                        else
                            W,a,x,o,H=Q:l(i,R,d,o,H,W,Z);
                            continue;
                        end;elseif W<=98 then
                        W,a,x,f,o,N,H=Q:R(R,o,i,z,N,H,W,f);
                        continue;
                    else
                        W,a,x,o,N,d=Q:v(N,i,o,W,d,R);
                        continue;
                    end;elseif W<=111 then
                    if W<=106 then
                        W,a,x,o,d,Z=Q:D(P,Z,z,W,i,o,d,R);
                        continue;
                    else
                        W,a,x,f,o,N,H,d,Z=Q:z(z,W,i,N,o,Z,d,R,H,f);
                        continue;
                    end;elseif W<=116 then
                    W,v,a,x,o,N,H=Q:b(z,v,d,Z,N,o,f,W,R,i,H);
                    continue;elseif W<=119 then
                    W,a,x,o,H=Q:e(W,v,d,f,R,H,o);
                    continue;
                else
                    W,a,x,o,H,d=Q:o(H,R,o,Z,d,i,W);
                    continue;
                end;elseif W<=142 then
                if W<=132 then
                    if W<=127 then
                        W,a,x,o,N,H=Q:_(Z,d,o,H,R,D,i,W,z,N);
                        continue;
                    else
                        W,a,x,f,N,d,Z=Q:f(W,d,o,N,R,i,f,z,Z);
                        continue;
                    end;elseif W<=137 then
                    W,a,x,o,H,Z=Q:A(H,d,o,Z,W,R,z,i);
                    continue;
                else
                    W,a,x,o,N,H,d=Q:h(Z,R,W,i,o,N,d,H);
                    continue;
                end;elseif W<=152 then
                if W<=147 then
                    if W<=144 then
                        W,a,x,z,f,o=Q:S(R,W,f,I,z,H,o,N);
                        continue;
                    else
                        W,a,x,z,o,N,H=Q:F(z,d,N,R,i,Z,o,H,W);
                        continue;
                    end;elseif W<=149 then
                    W,a,x,o,H,d=Q:n(H,Z,P,d,o,R,i,W);
                    continue;
                else
                    W,v,a,x,D,z,f,o,N,d=Q:k(i,v,H,N,W,z,f,R,d,o,D);
                    continue;
                end;elseif W<=157 then
                b,h,_,s,w,k=Q:yW(W,H,d,Z,i,R,o);
                if b==2 then
                    W,a,x,o,H=h,_,s,w,k;
                    continue;elseif b==1 then
                    return z;
                end;
            else
                W,v,a,x,D,f,o,N,i,H,d,Z=Q:pW(i,N,R,o,H,Z,P,d,v,f,W,D);
                continue;
            end;elseif W<=245 then
            if W<=204 then
                if W<=183 then
                    if W<=173 then
                        if W<=168 then
                            W,a,x,f,o,N,Z=Q:aW(N,H,z,f,Z,R,i,o,d,W);
                            continue;
                        else
                            W,a,x,d,Z=Q:UW(o,d,W,Z,R,i);
                            continue;
                        end;elseif W<=178 then
                        W,a,x,z,f,o,N,H,d=Q:OW(o,H,d,N,W,Z,z,i,R,f);
                        continue;
                    else
                        W,a,x,o,N,H,Z=Q:KW(i,W,N,R,z,H,o,Z);
                        continue;
                    end;elseif W<=193 then
                    if W<=188 then
                        if W<=185 then
                            W,a,x,o,H,Z=Q:cW(R,d,W,H,Z,i,o);
                            continue;
                        else
                            W,v,a,x,f,N,H=Q:mW(N,z,W,o,v,R,H,f,i);
                            continue;
                        end;
                    else
                        W,a,x,o,H=Q:HW(Z,H,W<=190,i,N,W,d,o,R);
                        continue;
                    end;elseif W<=198 then
                    if W<=195 then
                        W,a,x,N,H=Q:rW(i,W,N,o,R,H,z);
                        continue;
                    else
                        W,v,a,x,o,N,H,d=Q:GW(d,i,N,v,z,H,o,W,R);
                        continue;
                    end;
                else
                    W,a,x,o,N,H,d=Q:wW(N,d,H,W,i,R,o);
                    continue;
                end;elseif W<=224 then
                if W<=214 then
                    if W<=209 then
                        W,v,a,x,o,N,H,d,Z=Q:JW(W,o,Z,i,d,v,H,R,N,W<=206);
                        continue;
                    else
                        W,v,a,x,o,N,H,Z=Q:iW(o,f,W,d,z,Z,v,R,i,H,N);
                        continue;
                    end;elseif W<=219 then
                    if W<=216 then
                        W,a,x,o,N,H=Q:XW(z,W,N,o,i,H,d,R);
                        continue;
                    else
                        W,v,a,x,o,H=Q:uW(R,d,i,Z,v,W,H,o);
                        continue;
                    end;
                else
                    W,a,x,f,o,H,d=Q:sW(f,N,H,Z,o,i,W,d,R,z);
                    continue;
                end;elseif W<=234 then
                if W<=229 then
                    W,a,x,o,H,Z=Q:YW(d,z,H,i,R,o,Z,W);
                    continue;
                else
                    W,a,x,I,z,f,o,N,d,Z=Q:BW(R,W,H,D,z,o,i,Z,I,N,f,d);
                    continue;
                end;elseif W<=239 then
                W,a,x,o,H,d=Q:qW(R,H,d,i,Z,v,W,o,P);
                continue;elseif W<=242 then
                W,a,x,f,o,N,d=Q:jW(R,i,W,N,o,d,f);
                continue;
            else
                W,a,x,o,N,H=Q:QW(N,o,R,i,d,W,z,H,Z);
                continue;
            end;elseif W<=286 then
            if W<=265 then
                if W<=255 then
                    if W<=250 then
                        W,a,x,o,N,H=Q:NW(o,N,i,W,Z,H,d,R);
                        continue;
                    else
                        W,a,x,f,o,N,H,P=Q:gW(R,P,i,N,d,W,o,z,H,f);
                        continue;
                    end;elseif W<=260 then
                    W,v,a,x,o,N,H,d,Z=Q:EW(R,i,Z,P,o,W,v,H,N,z,d);
                    continue;
                else
                    W,a,x,o,H,d=Q:CW(Z,d,R,W,P,o,H);
                    continue;
                end;elseif W<=275 then
                if W<=270 then
                    if W<=267 then
                        W,a,x,o,N,H=Q:ZW(Z,W,R,z,H,N,o,d,i);
                        continue;
                    else
                        W,a,x,D,f,o,N,H=Q:IW(R,H,W,d,i,D,N,o,f);
                        continue;
                    end;
                else
                    W,v,a,x,o,N,H=Q:PW(d,H,v,Z,R,W<=272,z,i,W,N,o);
                    continue;
                end;elseif W<=280 then
                if W<=277 then
                    W,a,x,f,o,N,H=Q:dW(f,H,R,i,o,W,N,z);
                    continue;
                else
                    W,v,a,x,o,N,H,d=Q:MW(P,z,i,o,f,N,Z,v,W,R,d,H);
                    continue;
                end;
            else
                W,v,a,x,f,o,N,d=Q:TW(I,v,d,i,H,f,o,N,W,D,z,R);
                continue;
            end;elseif W<=307 then
            if W<=296 then
                if W<=291 then
                    if W<=288 then
                        W,a,x,o,H=Q:WW(i,R,Z,o,W,d,H);
                        continue;
                    else
                        W,a,x,o,N,d,Z=Q:VW(d,N,R,o,W,Z,H,i);
                        continue;
                    end;
                else
                    W,a,x,o,N,H,d,Z=Q:LW(Z,d,R,o,N,z,W,H,i,f);
                    continue;
                end;elseif W<=301 then
                W,a,x,o,N,d,P=Q:tW(i,W,R,P,N,d,o,H);
                continue;
            else
                W,a,x,f,o,N,H,P=Q:xW(d,H,z,Z,o,R,N,f,i,W,P);
                continue;
            end;elseif W<=317 then
            if W<=312 then
                W,a,x,o,N,H=Q:lW(I,Z,W,z,d,i,H,D,N,R,o,f);
                continue;
            else
                W,v,a,x,o,N,H,d=Q:RW(W,i,o,R,v,N,d,H);
                continue;
            end;elseif W<=322 then
            W,v,a,x,o,N,d=Q:vW(W,v,o,W<=319,i,R,d,H,N);
            continue;elseif W<=325 then
            W,a,x,o,H=Q:DW(d,o,H,W,R,Z,i);
            continue;
        else
            W,a,x,f,o,Z=Q:zW(Z,R,o,H,W,N,d,f,i);
            continue;
        end;
        p=R[1];
        a,x=R[2],p;
    end;
    R[2]=a;
    R[1]=x;
end,l=function(Q,a,_,R,J,x,w,E)
    if w<=94 then
        local h=x-128;
        local U,k,s=128*R+h,J+2,_[1];
        return 266,_[2],s,k,U;elseif w<=95 then
        local w,h,U,k=Q[28](a,3+J),(x-128)*16384,(R-128)*2097152,E-128;
        local s=128*(w%128);
        local b,c,A=h+(w-w%128)*2097152+(k+U)+s,J+4,_[1];
        return 266,_[2],A,c,b;
    else
        local w,h,U,k=Q[28](a,3+J),16384*(x-128),2097152*(R-128),E-128;
        local Q,a=128*(w%128),2097152*(w-w%128);
        local R,x,w=Q+(k+(U+h+a)),J+4,_[1];
        return 179,_[2],w,x,R;
    end;
end,as=function(Q,a,_,R,J,x,w,E)
    if w<=22 then
        if w<=21 then
            local h,U=128*(J-128),a-128;
            local k=16384*E+h+U;
            return 1,33,x+3,_,k,a;
        else
            local E=_-128+128*J;
            return 1,11,2+x,E,J,a;
        end;elseif w<=23 then
        local a=Q[28](R,x);
        return 1,not(128<=a)and 31 or 20,x,_,J,a;
    else
        return 2;
    end;
end,J=function(Q,a,_,R,J,x,w,E,h)
    if E<=5 then
        local E=R-128;
        local R,U,k=128*h+E,2+a,J[1];
        return 308,J[2],k,U,x,R;
    else
        local R,x=w[5],Q[28](_,a);
        local Q,_=x<128 and 293 or 54,J[1];
        return Q,J[2],_,a,R,x;
    end;
end,BT=function(Q,a,_,R,J,x,w,E,h,U)
    if x then
        if w<=197 then
            local x,k,s,b=Q[28](J,3+U),16384*(E-128),2097152*(R-128),_-128;
            local c=128*(x%128);
            local A=s+2097152*(x-x%128)+c+b+k;
            return 104,a,4+U,A,R;
        else
            local x=a[3];
            E[R]=J;
            return 91,x,U,E,R;
        end;elseif w<=199 then
        local x=U[U[4]]-1;
        U[U[4]]=x;
        return x==0 and 160 or 15,a,U,E,R;
    else
        local x,w,k,s=Q[28](J,E+3),16384*(R-128),(_-128)*2097152,h-128;
        local Q,_=x%128*128,2097152*(x-x%128);
        x=Q+s+(k+(_+w));
        return 174,a,U,E+4,x;
    end;
end,M=function(Q,a,_,R,J,x,w,E,h)
    if h<=72 then
        if h<=71 then
            local U=Q[28](x,E+1);
            local k,s=U<128 and 151 or 4,R[1];
            return k,R[2],s,E,J,U,a;
        else
            local U=128*(J-128);
            local k,s,b=_-128+(U+16384*a),E+3,R[1];
            return 271,R[2],b,s,k,_,a;
        end;elseif h<=73 then
        local U=Q[28](x,E+1);
        local Q,x=not(128>U)and 76 or 224,R[1];
        return Q,R[2],x,E,J,_,U;elseif h<=74 then
        local Q=128*(J-128);
        local x,h,U=_-128+(16384*a+Q),E+3,R[1];
        return 284,R[2],U,h,x,_,a;
    else
        local Q,x=(_-128)*128,a-128;
        local _,h,U=Q+(16384*w+x),3+E,R[1];
        return 243,R[2],U,h,J,_,a;
    end;
end,[33]=buffer.writei8,[28]=buffer.readu8,[17]=rawget,FW=function(Q,a,_,R,J,x,w)
    if _<=6 then
        local _,E,h,U=Q[28](x,3+w),16384*(a-128),2097152*(R-128),J-128;
        local a,R=_%128*128,2097152*(_-_%128);
        _=U+E+R+(a+h);
        return 12,4+w,_;
    else
        local a=Q[28](x,1+w);
        return not(128<=a)and 30 or 29,w,a;
    end;
end,JT=function(Q,a,_,R,J,x,w,E)
    if R<=176 then
        if R<=175 then
            local h,U=128*(w-128),x-128;
            local k,s=16384*a+U+h,E+3;
            return 101,a,_,k;
        else
            local h=1+a;
            return 101,a,_,E;
        end;elseif R<=177 then
        local R,h=128*(_-128),E-128;
        local U=x*16384+(R+h);
        return 174,3+a,U,E;
    else
        local R=Q[28](w,J+2);
        return not not(128<=R)and 197 or 148,a,_,R;
    end;
end,hs=function(Q,a,_,R,J,x,w,E,h,U,k)
    if R<=119 then
        local s,b,c,A,p,S=1+_,45,79,(U+41)%256,Q[1](12),0;
        local W=(b*A+c)%256;
        Q[73](p,S,(Q[22](41,W,(Q[28](x,s+S)))));
        return 115,a,s,41,b,c,p,1,(c+W*b)%256;elseif R<=120 then
        local R=Q[28](x,1+_);
        return not(R>=128)and 58 or 63,a,U,_,E,R,w,J,h;
    else
        return 15,a[2],x(J),_,E,k,w,J,h;
    end;
end,xW=function(Q,a,_,R,J,x,w,E,h,U,k,s)
    if k<=304 then
        if k<=302 then
            local b,c=(_-128)*128,a-128;
            local A,p,S=b+(J*16384+c),x+3,w[1];
            return 114,w[2],S,h,p,E,A,s;elseif k<=303 then
            local J=_-128;
            local b,c,A=a*128+J,x+2,w[1];
            return 186,w[2],A,h,c,E,b,s;
        else
            local a=w[1];
            return 187,w[2],a,h,1,E,_,s;
        end;elseif k<=305 then
        R[h]=E;
        local a=w[1];
        return 252,w[2],a,h,x,E,_,s;elseif k<=306 then
        local a=Q[28](U,x+2);
        local J,k=not(a<128)and 239 or 262,w[1];
        return J,w[2],k,h,x,E,_,a;
    else
        R[h]=E;
        local a,J=R[14],Q[28](U,x);
        local Q,R=not(128>J)and 288 or 313,w[1];
        return Q,w[2],R,a,x,J,_,s;
    end;
end,Ks=function(Q,a,_,R)
    local J=Q[90];
    J();
    local x=Q.bW;
    for Q,w in a,_,R do
        J(x,Q,w);
    end;
end,[68]=table.move,[74]=buffer.readf64,[64]=string.pack,[92]=Vector3.new,TW=function(Q,a,_,R,J,x,w,E,h,U,k,s,b)
    if U<=283 then
        if U<=281 then
            w[J]=s[x];
            E[0]=s[s[9]];
            h[0]=s[s[13]];
            Q[94](a,k);
            Q[94](w,k);
            Q[94](E,k);
            Q[94](h,k);
            local a=b[1];
            return 157,_,b[2],a,w,E,h,R;elseif U<=282 then
            local a=Q[28](J,E+1);
            local k,c=not(128>a)and 210 or 117,b[1];
            return k,_,b[2],c,w,E,h,a;
        else
            local a,k=128*(h-128),x-128;
            local x,c,A=a+(R*16384+k),3+E,b[1];
            return 307,_,b[2],A,w,c,x,R;
        end;elseif U<=284 then
        s[w]=h;
        local a=Q[28](J,E);
        local Q,J=a<128 and 178 or 122,b[1];
        return Q,_,b[2],J,14,E,a,R;elseif U<=285 then
        local Q,a=_[5],b[1];
        return 197,Q,b[2],a,w,E,h,R;
    else
        local Q,a=E+1,b[1];
        return 128,_,b[2],a,w,Q,h,R;
    end;
end,A=function(Q,a,_,R,J,x,w,E,h)
    if x<=134 then
        if x<=133 then
            local U,k=R+1,w[1];
            return 188,w[2],k,U,a,J;
        else
            local U=a-128;
            local k,s,b=_*128+U,R+2,w[1];
            return 212,w[2],b,s,k,J;
        end;elseif x<=135 then
        local U,k=not(2~=E[E[2]])and 29 or 102,w[1];
        return U,w[2],k,R,a,J;elseif x<=136 then
        local x=128*(a-128);
        local E,U,k=_-128+(x+16384*J),R+3,w[1];
        return 164,w[2],k,U,E,J;
    else
        local _=Q[28](h,R+2);
        local Q,J=not(128<=_)and 245 or 9,w[1];
        return Q,w[2],J,R,a,_;
    end;
end,[107]=buffer.writef32,o=function(Q,a,_,R,J,x,w,E)
    if E<=120 then
        local h=Q[28](w,R+1);
        local U,k=128>h and 158 or 171,_[1];
        return U,_[2],k,R,a,h;elseif E<=121 then
        local E,h,U=128*(a-128)+(x-128+J*16384),R+3,_[1];
        return 260,_[2],U,h,E,x;
    else
        local a=Q[28](w,R+1);
        local Q,J=not(128<=a)and 47 or 172,_[1];
        return Q,_[2],J,R,a,x;
    end;
end,i=function(Q,a,_,R,J,x,w,E)
    if a<=7 then
        local h,U,k,s=Q[28](E,J+3),16384*(R-128),(w-128)*2097152,_-128;
        local b,c=h%128*128,2097152*(h-h%128);
        local h,A,p=U+s+b+(c+k),4+J,x[1];
        return 188,x[2],p,A,h;elseif a<=8 then
        local a,h=1+J,x[1];
        return 310,x[2],h,a,R;
    else
        local a,h,U,k=Q[28](E,3+J),16384*(R-128),2097152*(w-128),_-128;
        local Q=a%128*128;
        local _,R,w=k+(a-a%128)*2097152+(h+Q+U),4+J,x[1];
        return 308,x[2],w,R,_;
    end;
end,e=function(Q,Q,a,_,R,J,x,w)
    if Q<=117 then
        local E,h,U=x-128+128*_,2+w,J[1];
        return 215,J[2],U,h,E;elseif Q<=118 then
        local Q,_=not not(R~=1)and 252 or 195,J[1];
        return Q,J[2],_,w,x;
    else
        local Q,_,R=a[1],a[2],a[3];
        local E,h=Q+_,_<=0;
        local Q,U,k=not h,E>=R,E<=R;
        _=h and U or Q and k;
        a[1]=E;
        if _ then
            R=J[1];
            return 34,J[2],R,w,E;
        else
            Q=J[1];
            return 218,J[2],Q,w,x;
        end;
    end;
end},{}):TT(...);