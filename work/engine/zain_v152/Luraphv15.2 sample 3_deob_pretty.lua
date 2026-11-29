return setmetatable({lE=function(l,A,H,J)
    local r,y,p=1,H,J;
    while true do
        if r<=0 then
            return 1,y;
        else
            H=y[-2][p];
            J=l:CE(A[1][H],A[2],H,y[-1]);
            y[p]=J;
            r,y=0,J;
        end;
    end;
    return 0;
end,mx=function(l,A,H,J,r,y,p,z,V)
    if V<=144 then
        local E,Q,Z=A[3],A[1],A[4];
        local f,k=E+Q,Q<=0;
        Q,E=f>=Z,f<=Z;
        Z=k and Q or not k and E;
        A[3]=f;
        if Z then
            return 33,H,J,y,f;
        else
            return 43,H,J,y,r;
        end;elseif V<=145 then
        local A=l[45](p,1+H);
        return 128>A and 73 or 98,H,J,A,r;
    else
        local l=z+128*(J-128);
        return 0,2+H,l,y,r;
    end;
end,w=function(l,A,H,J,r,y,p,z,V)
    if H<=33 then
        if H<=32 then
            local E,Q,Z=l[118](p),l[118](p),1+0;
            return 36,{Z,1-Z,nil,p+0,A},J,E,Q,r;
        else
            return 232,A,J,1,V,r;
        end;elseif H<=34 then
        local H=l[45](y,z);
        return H<128 and 74 or 43,A,J,p,V,H;
    else
        return 49,A,1+J,p,V,r;
    end;
end,[26]=xpcall,Pd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if f<=191 then
        if f<=190 then
            local k=128*(Z-128)+E;
            return 66,z+2,y,Q,k,V,r,J;
        else
            local E=l[45](A,1+y);
            return 128<=E and 236 or 160,z,y,Q,Z,V,E,J;
        end;elseif f<=192 then
        local E=p+(J-128)*128;
        return 154,z,y+2,Q,Z,V,r,E;elseif f<=193 then
        local p=l[45](A,2);
        return p<128 and 89 or 104,z,y,p,Z,V,r,J;
    else
        local l=H+(V-128)*128;
        return 244,z+2,y,Q,Z,l,r,J;
    end;
end,[111]=buffer.create,Td=function(l,A,H,J,r,y,p,z)
    if z<=6 then
        local V,E=16384*(A-128),p-128;
        local Q=128*r+(V+E);
        return 85,J+3,Q,y;elseif z<=7 then
        local z,V,E,Q=l[45](H,A+3),128*(y-128),(p-128)*16384,r-128;
        local l=2097152*(z%128)+(Q+2097152*(z-z%128))+(E+V);
        return 57,J,A+4,l;
    else
        local l=(A-128)*128+y;
        return 67,2+J,l,y;
    end;
end,[0]=bit32.bxor,gx=function(l,A,H,J,r,y,p,z,V,E)
    if H<=122 then
        if H<=120 then
            local Q=E+1;
            local Z=l[45](p,Q);
            return 2,Z<128 and 160 or 162,A,Q,Z,r,V;elseif H<=121 then
            return 2,123,A,z,l:PE(z,r,158),r,V;
        else
            local l,Q=E-1,1+0;
            local Z=y-Q;
            return 2,153,{l+0,Z,A,nil,Q},z,E,r,V;
        end;elseif H<=123 then
        return 1;elseif H<=124 then
        return 2,62,A,1+z,E,r,V;
    else
        local l=16384*(V-128);
        local H=J-128+(128*p+l);
        return 2,72,A,z,E,r+3,H;
    end;
end,[9]=bit32.bor,ex=function(l,A,H,J,r,y,p)
    if p<=22 then
        local p,z=16384*(r-128),y-128;
        local y=H*128+p+z;
        return 17,J+3,y,H;
    else
        local H=l[45](A,J);
        return H<128 and 2 or 30,J,r,H;
    end;
end,bx=function(l,A,H,J,r,y,p,z,V,E,Q)
    if J<=80 then
        if J<=78 then
            local Z=l[45](Q,H+2);
            return Z>=128 and 20 or 170,E,A,H,p,z,Z;elseif J<=79 then
            local Z,f,k=(A-128)*16384,H-128,128*V;
            return 94,E,f+Z+k,3,p,z,y;
        else
            local Z=l[45](p,2+H);
            if 128>Z then
                return 26,E,A,H,Z,z,y;
            else
                return 134,E,A,H,p,z,Z;
            end;
        end;elseif J<=81 then
        local Z=l[45](p,1+V);
        if Z<128 then
            return 19,E,A,H,Z,z,y;
        else
            return 59,E,A,H,p,Z,y;
        end;elseif J<=82 then
        local J;
        V[r],J=l[107](Q,p),p+4;
        return 63,E,A,J,p,z,y;
    else
        return 39,E[4],A,H,p,z,y;
    end;
end,[81]=buffer.writef64,[43]=buffer.writebits,CE=function(l,A,H,J,r)
    local y,p,z,V,E,Q,Z,f,k,b,X,v,a=l:vd();
    local g,U,i,t,D,O,C,c,e,_,Y,N,u,I,T,j=p,z,H,A,J,r,V,E,Q,Z,f,k,b,X,v,a;
    while y do
        if g<=95 then
            if g<=47 then
                if g<=23 then
                    if g<=11 then
                        if g<=5 then
                            p=g<=2;
                            r,z,H,Z,Q=l:pd(Y,t,N,C,p,g,i,O,D);
                            g,i,t,D,N=r,z,H,Z,Q;elseif g<=8 then
                            g,i,t,D=l:Td(t,C,i,c,D,O,g);
                        else
                            g,U,i,t,C,N=l:Yd(u,g,i,t,N,c,e,C,I,U);
                        end;elseif g<=17 then
                        if g<=14 then
                            g,U,i,t,c=l:ad(u,g,t,U,O,i,c);
                        else
                            g,I=l:kd(c,I,t,g,U);
                        end;elseif g<=20 then
                        g,t,D,O,C=l:Fd(c,e,O,C,t,D,Y,g);
                    else
                        g,t=l:ed(t,C,g,D,i,c);
                    end;elseif g<=35 then
                    if g<=29 then
                        g,i,t,O,C,e=l:Dd(c,g,i,O,_,C,t,e);elseif g<=32 then
                        g,t,D,O,c,e,_,Y,N,u=l:Nd(c,t,N,_,D,g,O,u,e,Y,C,i);
                    else
                        g,i,t,D=l:rd(O,t,Y,C,I,u,c,g,D,i,N,e,_);
                    end;elseif g<=41 then
                    g,U,i,t,D,O,c,e,_,Y,N,u,I=l:Hd(j,u,c,D,N,t,U,I,C,e,g,O,i,Y,_);
                else
                    g,U,i,t,D,O=l:Qd(D,t,g,C,c,U,O,i);
                end;elseif g<=71 then
                if g<=59 then
                    if g<=53 then
                        g,U,i,t,D,O,e=l:Xd(t,D,Y,I,C,N,c,e,O,U,i,g);elseif g<=56 then
                        g,i,t,D,O,c,e,_,Y,N,u,I=l:od(e,D,u,i,t,C,N,I,O,c,_,Y,g);
                    else
                        g,O,C,e=l:yd(O,D,c,t,C,g,e);
                    end;elseif g<=65 then
                    if g<=62 then
                        g,U,c,e,_,Y,N,u,I,T=l:xd(N,Y,e,I,T,g,U,c,t,u,_,D);
                    else
                        g,O,I=l:Kx(c,O,U,g,I);
                    end;
                else
                    g,t,C,c,u=l:Rx(i,c,g,Y,C,D,u,t,O);
                end;elseif g<=83 then
                if g<=77 then
                    g,U,i,t,D=l:Ux(i,g,Y,D,C,t,O,U);
                else
                    g,U,i,t,C,c,e=l:bx(i,t,g,O,e,C,c,D,U,Y);
                end;elseif g<=89 then
                if g<=86 then
                    g,U,D,O,c,e,_,Y,N,u=l:tx(N,u,U,g,_,O,e,i,Y,D,c,C,t);
                else
                    g,U,D,O=l:Cx(C,e,U,g,D,O,c,t,T);
                end;elseif g<=92 then
                g,U,i,t,D,c,I=l:lx(O,t,I,u,U,D,Y,c,g,i,_,C);
            else
                g,U,t,D,O=l:cx(i,U,g,D,c,e,t,O);
            end;elseif g<=143 then
            if g<=119 then
                if g<=107 then
                    if g<=101 then
                        if g<=98 then
                            g,i,t,c=l:Px(e,i,Y,C,N,D,t,c,_,O,u,g);
                        else
                            g,i,t,O=l:dx(C,O,Y,g,t,i,D);
                        end;elseif g<=104 then
                        g,t,e,_,N,j=l:Vx(U,t,N,_,D,e,C,j,g,O);
                    else
                        g,U,i,t,D=l:Gx(C,t,U,g,i,c,D);
                    end;elseif g<=113 then
                    if g<=110 then
                        g,t,D,c,e=l:fx(g,U,c,D,Y,N,_,t,e);
                    else
                        g,t,D=l:Ox(O,C,g,t,c,D);
                    end;elseif g<=116 then
                    g,t,N=l:jx(g,D,Y,c,N,t);
                else
                    g,i,t,C=l:Mx(N,O,i,C,t,e,g,_,c,D);
                end;elseif g<=131 then
                if g<=125 then
                    b,f,k,V,E,A,a=l:gx(U,g,c,D,u,C,i,O,t);
                    if b==2 then
                        g,U,i,t,D,O=f,k,V,E,A,a;elseif b==1 then
                        return t;
                    end;elseif g<=128 then
                    g,U,t,D,c,e,_,Y,N,u=l:Lx(_,O,u,U,e,N,D,t,i,C,g,Y,c);
                else
                    g,U,i,e,N=l:wx(C,t,g,i,e,U,Y,N);
                end;elseif g<=137 then
                if g<=134 then
                    g,U,i,t,O,C=l:zx(U,i,c,e,g,D,t,C,O);
                else
                    g,U,i,t,D,O=l:_x(O,D,Y,c,i,g,U,C,t);
                end;elseif g<=140 then
                g,O=l:Jx(c,O,i,g,C);
            else
                g,i,t,D=l:qx(D,e,t,c,i,Y,C,g);
            end;elseif g<=167 then
            if g<=155 then
                if g<=149 then
                    if g<=146 then
                        g,i,t,O,c=l:mx(U,i,t,c,O,C,D,g);
                    else
                        g,U,D,O=l:Ex(e,t,_,g,N,U,C,Y,O,i,D);
                    end;elseif g<=152 then
                    g,t,C,c=l:sx(U,Y,c,C,t,g);
                else
                    g,i,t,D,O,c,N=l:Ix(O,U,t,C,N,i,D,c,g);
                end;elseif g<=161 then
                g,i,t,O=l:Sx(c,t,i,g,O,D,C);elseif g<=164 then
                g,i,t,D,N=l:hx(i,u,g,C,t,N,D,I,Y);
            else
                g,i,t,N=l:nx(D,N,g,u,C,i,t,O);
            end;elseif g<=179 then
            if g<=173 then
                g,i,t,D,C=l:Bx(D,C,O,c,g,t,i,e);elseif g<=176 then
                g,i,t,O=l:Wx(c,e,O,g,C,i,t);
            else
                g,i,t,O,C,c=l:ux(O,C,g,t,i,c,D);
            end;elseif g<=185 then
            g,t,D,c=l:Ax(c,_,e,i,t,g,Y,O,C,D);elseif g<=188 then
            g,t,D,e=l:ix(e,N,t,g,D,i,O,c,C,_);
        else
            g,t,c=l:Zx(Y,i,_,u,t,D,C,N,O,e,g,I,c);
        end;
    end;
end,fd=function(l,A,H,J,r,y,p)
    if H<=205 then
        local H=l[45](y,A+2);
        return H<128 and 209 or 203,J,H;
    else
        local A=l[45](y,2+r);
        return 128>A and 228 or 210,A,p;
    end;
end,A=function(l,A,H,J,r,y,p,z,V,E)
    if y<=90 then
        if y<=89 then
            local Q,Z,f=(J-128)*16384,A-128,128*V;
            return 232,z,f+(Z+Q),3,E,r;
        else
            local V,Q,Z=H[1],H[5],H[3];
            local f,k=V+Q,Q<=0;
            Q,V=f>=Z,f<=Z;
            Z=k and Q or not k and V;
            H[1]=f;
            if Z then
                return 243,z,J,A,f,r;
            else
                return 201,z,J,A,E,r;
            end;
        end;elseif y<=91 then
        return 182,1+z,J,A,E,r;
    else
        local H=l[45](p,J+1);
        return H>=128 and 78 or 168,z,J,A,E,H;
    end;
end,[27]=string.format,fx=function(l,A,H,J,r,y,p,z,V,E)
    if A<=108 then
        local Q,Z,f,k=l[45](y,3+V),(E-128)*128,16384*(z-128),p-128;
        local p=f+(Q%128*2097152+(2097152*(Q-Q%128)+k))+Z;
        return 104,4+V,r,J,p;elseif A<=109 then
        local A,p,z=H[2],H[5],H[1];
        local Q,Z=A+p,p<=0;
        p,A=Q>=z,Q<=z;
        z=Z and p or not Z and A;
        H[2]=Q;
        if z then
            return 133,V,Q,J,E;
        else
            return 37,V,r,J,E;
        end;
    else
        local A,H=(J-1)*3,l[45](y,V);
        return 128>H and 190 or 61,V,r,A,H;
    end;
end,r=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if y<=135 then
        if y<=134 then
            local f=l[45](Z,Q+3);
            local k,b,X,v,a=128*(J-128),(E-128)*16384,z-128,2097152*(f%128),f%128;
            local z=2097152*(f-a);
            a=b+v+(X+k+z);
            return 66,Q+4,H,p,a,V;
        else
            local z=A+(V-128)*128;
            return 49,Q+2,H,p,J,z;
        end;elseif y<=136 then
        local A,y,z,f=l[45](Z,3+Q),128*(p-128),16384*(J-128),E-128;
        local l=z+(2097152*(A%128)+2097152*(A-A%128)+(f+y));
        return 38,4+Q,H,l,J,V;
    else
        local l=(H-128)*128+r;
        return 32,2+Q,l,p,J,V;
    end;
end,tx=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if r<=84 then
        local b=l[45](f,V+2);
        return b>=128 and 141 or 50,J,Q,p,Z,b,y,E,A,H;elseif r<=85 then
        local r,V,f,b=l[61],(66+Q)%256,l[111](k),k-k%4;
        local l,k=b-1,4+0;
        local X=0-k;
        return 16,{nil,k,J,l+0,X},V,66,r,49,33,f,1111638594,b;
    else
        return 168>=Z and 17 or 140,J,Q,p,Z,z,y,E,A,H;
    end;
end,xx=function(l,A,H,J)
    local r=l[7];
    r();
    for l,y in A,H,J do
        r(true,l,y);
    end;
end,[14125]=Vector3.new,jd=function(l,A,H,J,r,y,p,z,V,E)
    if z<=212 then
        if z<=211 then
            local Q=l[45](J,E+2);
            return Q<128 and 125 or 122,Q,V,A,p;
        else
            local E,Q,Z=y[1],y[4],y[5];
            local f,k=E+Q,Q<=0;
            Q,E=f>=Z,f<=Z;
            Z=k and Q or not k and E;
            y[1]=f;
            if Z then
                return 72,r,f,A,p;
            else
                return 240,r,V,A,p;
            end;
        end;elseif z<=213 then
        local y=l[45](J,2+H);
        return 128<=y and 110 or 185,r,V,y,p;
    else
        local y=l[45](J,H+2);
        return y<128 and 117 or 61,r,V,A,y;
    end;
end,[16]=function(l,A,A,A)
    return function(A,A,A,H)
        local H=A[1];
        return function(A,J)
            local r=A[13];
            for r=1,J,2 do
                for J=1,32,4 do
                    r=J-1;
                    local y,p=l:Xx(H,r),J+1-1;
                    local r,z=l:Xx(H,p),J+2-1;
                    local V,E=l:Xx(H,z),J+3-1;
                    local J,z,Q,Z=l:Xx(H,E),A[y],A[r],A[V];
                    p=A[J];
                    z=(z+Q)%4294967296;
                    E=l[0](p,z);
                    p=l[9](l[62](E,16),(l[5](E,16)))%4294967296;
                    Z=(Z+p)%4294967296;
                    E=l[0](Q,Z);
                    Q=l[9](l[62](E,12),(l[5](E,20)))%4294967296;
                    z=l[95](z+Q,4294967295);
                    E=l[0](p,z);
                    p=l[9](l[62](E,8),(l[5](E,24)))%4294967296;
                    Z=(Z+p)%4294967296;
                    E=l[0](Q,Z);
                    Q=l[9](l[62](E,7),(l[5](E,25)))%4294967296;
                    A[y]=z;
                    A[r]=Q;
                    A[V]=Z;
                    A[J]=p;
                end;
            end;
        end;
    end;
end,[57]=function(l,A,A,A,A,H,J,J,r,r,r,y,y,p,p,p,p)
    local p,z,V,E,Q,Z,f=l[118],l[115],l[82],l[93],l[36],l[4],l.KE;
    return function(k)
        local k,b,X,v,a,g,U=p,z,V,E,Q,Z,f;
        return function(...)
            local p=k;
            local z,V,E,Q=p(A),H;
            local A,H,Z=X,v,a;
            local f,k,X,v,a=b(function(...)
                while true do
                    local b=r[V];
                    if E then
                        for r in A,E,nil do
                            local b=E[r];
                            if b then
                                b[4]=b;
                                b[5]=z[r];
                                b[6]=5;
                                E[r]=nil;
                            end;
                        end;
                    end;
                    if Q then
                        for r,b in A,Q,nil do
                            local i=b[5];
                            if Q then
                                b=Q[r];
                                if b then
                                    local t,D=r+i-1,p(i);
                                    H(z,r,t,1,D);
                                    b[4]=D;
                                    b[6]=1;
                                    Q[r]=nil;
                                end;
                            end;
                        end;
                    end;
                    return false,true,Z(y[V]);
                end;
            end,...);
            if f then
                if k then
                    if X then
                        return z[v](g(a,1,a.n));
                    else
                        return z[v](g(z,v+1,a));
                    end;elseif v then
                    if X then
                        return g(v,1,v.n);
                    else
                        return g(z,v,a);
                    end;
                end;
            else
                if E then
                    for r in A,E,nil do
                        local y=E[r];
                        if y then
                            y[4]=y;
                            y[5]=z[r];
                            y[6]=5;
                            E[r]=nil;
                        end;
                    end;
                end;
                if Q then
                    for r,y in A,Q,nil do
                        local A=y[5];
                        if Q then
                            y=Q[r];
                            if y then
                                local E,Z=r+A-1,p(A);
                                H(z,r,E,1,Z);
                                y[4]=Z;
                                y[6]=1;
                                Q[r]=nil;
                            end;
                        end;
                    end;
                end;
                U(l,k,V,J);
            end;
        end;
    end;
end,k=function(l,A,H,J,r,y,p,z,V,E,Q)
    if H<=114 then
        if H<=113 then
            local Z=Q+128*(p-128);
            return 158,E,2+z,Z,y,A;
        else
            local Q=p+128*(z-128);
            return 2,E+2,Q,p,y,A;
        end;elseif H<=115 then
        local H=l[45](V,E+2);
        return H<128 and 252 or 22,E,z,p,y,H;
    else
        local l,H=16384*(y-128),r-128;
        local r=J*128+(H+l);
        return 244,E+3,z,p,r,A;
    end;
end,g=function(l,A,H,J,r,y,p,z,V,E)
    if J<=25 then
        if J<=24 then
            local Q,Z,f=V[2],V[5],V[3];
            local k,b=Q+Z,Z<=0;
            Z,Q=k>=f,k<=f;
            f=b and Z or not b and Q;
            V[2]=k;
            if f then
                return 169,V,r,z,k,y;
            else
                return 64,V,r,z,A,y;
            end;
        else
            return 244,V,1+r,z,A,y;
        end;elseif J<=26 then
        local J,Q,Z=l[45](H,z+3),(y-128)*128,(p-128)*16384;
        local l=E-128+(2097152*(J%128)+2097152*(J-J%128))+Q+Z;
        return 183,V,r,z+4,A,l;
    else
        return 34,V[2],r,z,A,y;
    end;
end,[104]=function(l,l,l)
    return function(l,A,A,A)
        local A=l[1];
        local H=l[2];
        local J=l[3];
        return function()
            local l=0;
            while true do
                if l<=0 then
                    A[4][A[6]]=true;
                    H[4][H[6]]=H[4][H[6]]-H[4][H[6]]%2+1;
                    J[4][J[6]],l=(485251*J[4][J[6]]+259082943)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[49]=assert,[48]=type,Ux=function(l,A,H,J,r,y,p,z,V)
    if H<=74 then
        if H<=72 then
            return 114,V,A,p,(p(A,z,r));elseif H<=73 then
            local E=z+(p-128)*128;
            return 85,V,A+2,E,r;
        else
            local E,Q=(p-128)*16384,r-128;
            local Z=z*128+(Q+E);
            return 183,V,A+3,Z,r;
        end;elseif H<=75 then
        local E=l[45](y,1+A);
        return 128<=E and 176 or 146,V,A,p,E;elseif H<=76 then
        local H;
        r[z],H=l[107](J,y),4+y;
        return 63,V,A,H,r;
    else
        local l=V[4];
        r[-2]=A;
        return 114,l,A,p,r;
    end;
end,KE=function(l,A,H,J)
    local r,y,p,z,V,E,Q,Z=l[92],l[48],l[94],5,A,J,H;
    while true do
        if z<=3 then
            if z<=1 then
                if z<=0 then
                    return;
                else
                    r(V,0);
                    z=0;
                end;elseif z<=2 then
                r(V,1);
                z=0;
            else
                J=E[Q];
                if J then
                    z,E,Q,Z=4,r,"LPH:",J;
                else
                    z,E,Q=7,r,"LPH:";
                end;
            end;elseif z<=5 then
            if z<=4 then
                E(Q..Z..": "..V,0);
                z=0;
            else
                z=y(V)=="string"and 6 or 2;
            end;elseif z<=6 then
            z=p(V,":[^%u%U]*([%d]+)[^%u%U]*[%:\13\10][^%s%S]*")and 3 or 1;
        else
            z,Z=4,"?";
        end;
    end;
end,Od=function(l,A,H,J,r,y,p,z,V,E,Q)
    if z<=208 then
        if z<=207 then
            local Z=l[45](J,y);
            return 1,Z<128 and 165 or 70,y,Z,A,p;
        else
            return 2;
        end;elseif z<=209 then
        local z,Z,f=(p-128)*16384,Q-128,128*V;
        local V=Z+z+f;
        return 1,250,y,r+3,A,V;
    else
        local z=l[45](J,y+3);
        local l,J,V,Q=128*(A-128),(E-128)*16384,H-128,2097152*(z%128);
        local A=(z-z%128)*2097152+(Q+(J+l)+V);
        return 1,53,y+4,r,A,p;
    end;
end,[33]=Rect.new,gd=function(l,l,A,H,J)
    if l<=220 then
        if l<=219 then
            return 31,1+H,J;
        else
            return 230,H+1,J;
        end;elseif l<=221 then
        local l,r,y=A[4],A[1],A[2];
        local p,z=l+r,r<=0;
        r,l=p>=y,p<=y;
        y=z and r or not z and l;
        A[4]=p;
        if y then
            return 88,H,p;
        else
            return 67,H,J;
        end;
    else
        return 101,1+H,J;
    end;
end,Zx=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if Z<=190 then
        if Z<=189 then
            local b=l[45](z,y+1);
            return b>=128 and 129 or 28,y,b;
        else
            return 104,1+y,k;
        end;elseif Z<=191 then
        A(V,Q,(f(y,J,r)));
        local A=1;
        l[52](l.cE,A,(l[0]((k+p*J)%256,l[45](z,H+A),y)));
        return 123,l[78](l.cE,E),k;
    else
        return 94,1,k;
    end;
end,hd=function(l,l,A,H,J,r,y,p,z)
    if z<=4 then
        if z<=3 then
            local V=16384*(r-128);
            local E=y-128+128*A+V;
            return 17,3+J,p,E,l;
        else
            return 17,J+2,p,r,l;
        end;elseif z<=5 then
        local A,z,V=H[4],H[1],H[2];
        local E,Q=A+z,z<=0;
        z,A=E>=V,E<=V;
        V=Q and z or not Q and A;
        H[4]=E;
        if V then
            return 22,J,p,r,E;
        else
            return 29,J,p,r,l;
        end;
    else
        local A=y+(r-128)*128;
        return 7,J,p+2,A,l;
    end;
end,[103]=getmetatable,[114]=string.rep,[67]=function(l,l,l,l)
    return function(l)
        return function()
            return{};
        end;
    end;
end,[14]=buffer.readi16,px=function(l,A,H,J,r,y,p,z,V)
    if J<=1 then
        if J<=0 then
            local E=128*(z-128)+r;
            return 27,H+2,E,A;
        else
            local r,E,Q,Z=l[45](V,H+3),128*(A-128),(p-128)*16384,y-128;
            local l=2097152*(r%128)+(Q+(r-r%128)*2097152+(Z+E));
            return 29,H+4,z,l;
        end;elseif J<=2 then
        return 16,1+H,z,A;
    else
        local l,J=16384*(A-128),p-128;
        local A=128*y+l+J;
        return 29,3+H,z,A;
    end;
end,[25]=table.insert,Kx=function(l,l,A,H,J,r)
    if J<=63 then
        local y,p,z=H[2],H[5],H[3];
        local V,E=y+p,p<=0;
        y,p=V>=z,V<=z;
        z=E and y or not E and p;
        H[2]=V;
        if z then
            return 18,V,r;
        else
            return 77,A,r;
        end;elseif J<=64 then
        local J,y,p=H[4],H[1],H[5];
        local z,V=J+y,y<=0;
        J,y=z>=p,z<=p;
        p=V and J or not V and y;
        H[4]=z;
        if p then
            return 49,A,z;
        else
            return 147,A,r;
        end;
    else
        return l~=95 and 121 or 126,A,r;
    end;
end,hx=function(l,A,H,J,r,y,p,z,V,E)
    if J<=162 then
        local Q=l[45](r,1+A);
        return Q>=128 and 135 or 45,A,y,Q,p;elseif J<=163 then
        local J=l[45](E,y+3);
        local l,r,E,Q,Z=128*(p-128),(H-128)*16384,V-128,J%128*2097152,J%128;
        local H=(J-Z)*2097152;
        Z=E+(Q+(l+r)+H);
        return 130,A,y+4,z,Z;
    else
        return 67,1+A,y,z,p;
    end;
end,D=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if Z<=126 then
        if Z<=125 then
            local b=16384*(r-128);
            local X=J-128+f*128+b;
            return 99,E,V+3,X,H,p,k;
        else
            return 2,E,V+1,r,H,p,k;
        end;elseif Z<=127 then
        local J=(k-128)*16384+(A-128+y*128);
        return 146,E,V+3,r,H,p,J;elseif Z<=128 then
        local A,J=l[107](E,r),4+r;
        local l=A/2;
        if 0~=A%2 then
            return 12,E,V,J,l,p,k;
        else
            return 216,E,V,J,H,l,k;
        end;
    else
        local l,A,J=16384*(Q-128),z-128,128*E;
        return 101,A+l+J,V,r+3,H,p,k;
    end;
end,_x=function(l,A,H,J,r,y,p,z,V,E)
    if p<=135 then
        local Q=l[45](V,2+y);
        return 128<=Q and 167 or 74,z,y,E,H,Q;elseif p<=136 then
        local p,Q,Z,f=z[3],r(J),l[114],y+E;
        local J=l[45](V,f);
        return J<128 and 87 or 81,p,Q,Z,f,J;
    else
        return r<=3 and 42 or 168,z,y,E,H,A;
    end;
end,[107]=buffer.readu32,sx=function(l,A,H,J,r,y,p)
    if p<=150 then
        local z=l[45](H,y);
        return z<128 and 48 or 184,y,z,J;elseif p<=151 then
        local H=l[45](r,2+y);
        return H>=128 and 7 or 171,y,r,H;
    else
        local l,H,p=A[2],A[5],A[4];
        local z,V=l+H,H<=0;
        l,H=z>=p,z<=p;
        p=V and l or not V and H;
        A[2]=z;
        if p then
            return 127,z,r,J;
        else
            return 90,y,r,J;
        end;
    end;
end,[40]=tostring,Ad=function(l,A,H,J,r,y,p,z,V,E,Q)
    if z<=24 then
        if z<=23 then
            local Z,f=(Q-128)*16384,p-128;
            local p=128*A+(Z+f);
            return 7,H,r,y,V,3+J,p,A;
        else
            local p=l[45](E,2+V);
            return 128<=p and 30 or 3,H,r,y,V,J,Q,p;
        end;elseif z<=25 then
        local p=H[2];
        r[6]=l:tE(r);
        local z,Z,f=l:Qx(r,E);
        local k=l[45](E,f);
        return 128>k and 26 or 21,p,z,Z,f,J,k,A;
    else
        return 17,H,r,y,1+V,J,Q,A;
    end;
end,md=function(l,A,H,J,r,y,p,z,V)
    if y<=248 then
        if y<=247 then
            return 38,H,A+1,J,z,p,V;
        else
            local E,Q=l[107](r,A),A+4;
            local Z=E/2;
            if E%2==0 then
                return 1,H,Q,J,Z,p,V;
            else
                return 130,H,Q,Z,z,p,V;
            end;
        end;elseif y<=249 then
        local y=l[45](r,0);
        return y>=128 and 94 or 33,H,nil,y,z,p,V;
    else
        local r=p-42184;
        local y,p,V=l[118](r),l[118](r),1+0;
        local l=1-V;
        return 221,{V,r+0,nil,l,H},A,J,z,y,p;
    end;
end,O=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if z<=13 then
        if z<=12 then
            local k,b=l[107](Z,f),4+f;
            local X,v,a,g=l[107](Z,b),b+4,Q-Q%1,1+0;
            return 24,{nil,a-g,k+0,p,g},J,k,X,v,H,r;
        else
            return 60,p,1+J,f,Q,E,H,r;
        end;elseif z<=14 then
        local l,z=(r-128)*16384,V-128;
        local V=128*y+(z+l);
        return 196,p,J,3+f,Q,E,H,V;
    else
        local l=(H-128)*128+A;
        return 53,p,J+2,f,Q,E,l,r;
    end;
end,[10]=buffer.copy,[100]=coroutine.wrap,Id=function(l)
    return true,14,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,f=function(l,l,A,H,J,r,y,p,z,V)
    if y<=9 then
        if y<=8 then
            return 154,p,J+3,A,z;
        else
            local E=(A-128)*16384;
            local Q=l-128+128*V+E;
            return 32,p+3,J,Q,z;
        end;elseif y<=10 then
        local y,V=(z-128)*16384,r-128;
        local r=128*H+(V+y);
        return 46,p,J+3,A,r;
    else
        local H=(J-128)*128+l;
        return 99,2+p,H,A,z;
    end;
end,[86]=buffer.writeu32,[101]=string.pack,F=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if J<=118 then
        if J<=117 then
            local f=16384*(r-128)+(p-128+128*Z);
            return 161,V,E,Q+3,z,H,f;
        else
            return 254,V[5],E,Q,z,H,r;
        end;elseif J<=119 then
        local J=A+128*(H-128);
        return 38,V,E+2,Q,z,J,r;
    else
        local A=l[45](y,1+Q);
        return 128>A and 113 or 151,V,E,Q,A,H,r;
    end;
end,[89]=string.byte,d=function(l)
    return true,249,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,J=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if r<=45 then
        if r<=44 then
            local f=l[45](y,z);
            return 128>f and 202 or 102,J,Q,p,E,f;
        else
            local z=l[45](y,J+3);
            local f,k,b,X=(Q-128)*128,16384*(Z-128),V-128,2097152*(z%128);
            local V=(z-z%128)*2097152+(f+X)+(k+b);
            return 259,4+J,V,p,E,H;
        end;elseif r<=46 then
        local r=l[45](y,J);
        return 128<=r and 191 or 96,J,Q,r,E,H;
    else
        local l=128*(E-128)+A;
        return 250,J+2,Q,p,l,H;
    end;
end,lx=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if E<=90 then
        local k,b=y[1],Z(r);
        A[p]=b;
        return 114,k,Q,H,b,V,J;elseif E<=91 then
        local A,r,E,Z=H+1,(33+p)%256,555819297,0;
        local k,b,X=l[86],l.cE,l[107](f,A+Z);
        k(b,Z,(l[0](l.UE[r],E,X)));
        return 186,y,A,E,l.bE[r],4,J;
    else
        local A=l[45](z,2+H);
        return 128>A and 9 or 163,y,Q,H,p,V,A;
    end;
end,Vx=function(l,A,H,J,r,y,p,z,V,E,Q)
    if E<=102 then
        local Z,f,k=H+1,(y+31)%256,0;
        l[86](l.cE,0,(l[0](l[107](z,Z+0),522133279,l.UE[f])));
        Z=l.bE[f];
        return 123,l[107](l.cE,Q),p,r,J,V;elseif E<=103 then
        local y,z,E=A[1],A[3],A[5];
        local Q,Z=y+z,z<=0;
        y,z=Q>=E,Q<=E;
        E=Z and y or not Z and z;
        A[1]=Q;
        if E then
            return 36,H,p,r,J,Q;
        else
            return 51,H,p,r,J,V;
        end;
    else
        local A,r,y=l[95](3,p),l[5](p,2),3633;
        if A==2 then
            return 116,H,A,r,J,V;
        else
            return 119,H,A,r,y,V;
        end;
    end;
end,qx=function(l,A,H,J,r,y,p,z,V)
    if V<=141 then
        local E,Q,Z,f=l[45](z,y+3),(J-128)*128,16384*(r-128),H-128;
        local H=E%128*2097152+(2097152*(E-E%128)+Z)+(f+Q);
        return 62,4+y,H,A;elseif V<=142 then
        local H=l[45](p,2);
        return 128<=H and 3 or 79,y,J,H;
    else
        local l=(J-128)*128+r;
        return 2,y+2,l,A;
    end;
end,[95]=bit32.band,[52]=buffer.writeu8,Rd=function(l,A,H,J,r,y,p,z)
    if y<=164 then
        local y,V,E,Q=l[45](p,3+A),128*(r-128),16384*(z-128),H-128;
        local l=2097152*(y%128)+2097152*(y-y%128)+(E+(V+Q));
        return 46,J,4+A,l;
    else
        return 99,1+J,A,r;
    end;
end,cx=function(l,A,H,J,r,y,p,z,V)
    if J<=93 then
        return y==234 and 172 or 41,H,z,r,V;elseif J<=94 then
        local J,E=l[118](A),1+0;
        return 63,{nil,1-E,A+0,H,E},z,J,V;
    else
        local l,A=(V-128)*16384,y-128;
        local J=l+128*p+A;
        return 128,H,3+z,r,J;
    end;
end,ed=function(l,A,H,J,r,y,p)
    if J<=21 then
        return 128,1+A;elseif J<=22 then
        return 52<p and 174 or 179,A;
    else
        local J,p,p=A+1,0,(49*((r+29)%256)+33)%256;
        l[52](l.cE,0,(l[0](p,l[45](H,J+0),29)));
        return 123,250~=l[45](l.cE,y);
    end;
end,vx=function(l)
    return true,31,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[53]=function(l,A)
    return function(A,H,H)
        local H=A[1];
        local J=A[2];
        local r=A[3];
        return function()
            local A,y,p,z,V,E,Q,Z,f,k,b,X,v,a,g=5;
            while true do
                local U,i;
                if A<=5 then
                    if A<=2 then
                        if A<=0 then
                            local t=l[95](z+k[a],255);
                            k[a],k[t]=k[t],k[a];
                            local D;
                            z,A,D=l[62](k[l[95](k[a]+k[t],255)],16),8,l[95](a+1,255);
                            a,g=D,t+k[D];elseif A<=1 then
                            return b;
                        else
                            local t,D,O=y[2],y[1],y[5];
                            local C,c=t+D,D<=0;
                            D,t=C>=O,C<=O;
                            O=c and D or not c and t;
                            y[2]=C;
                            if O then
                                A,p=9,C;
                            else
                                A=11;
                            end;
                        end;elseif A<=3 then
                        local t=y[1];
                        A,y=4,t;elseif A<=4 then
                        local t,D=f-1,1+0;
                        local O={D,X-D,y,nil,t+0};
                        A,y=2,O;
                    else
                        local t,D=H[4][H[6]],J[4][J[6]];
                        local H,J,O,C=l[60](t)-D;
                        J,U,i,O,C=r[4][r[6]],0,0,l[111](H),H-H%4;
                        local r,c=C-1,4+0;
                        local e,_=0-c;
                        _,A={y,e,nil,c,r+0},7;
                        y,V,E,Q,Z,f,k,b,X=_,0,0,t,D,H,J,O,C;
                    end;elseif A<=8 then
                    if A<=6 then
                        local H,J=0,l[95](V+1,255);
                        local r=l[95](E+k[J],255);
                        k[J],k[r]=k[r],k[J];
                        A,p,z,V,E=10,H,r,l[62](k[l[95](k[J]+k[r],255)],0),J+1;elseif A<=7 then
                        local H,J,r=y[2],y[4],y[5];
                        local f,X=H+J,J<=0;
                        J,H=f>=r,f<=r;
                        r=X and J or not X and H;
                        y[2]=f;
                        if r then
                            A,v=6,f;
                        else
                            A=3;
                        end;
                    else
                        local H=l[95](g,255);
                        k[a],k[H]=k[H],k[a];
                        local J=l[9](p,V,E,z,(l[62](k[l[95](k[a]+k[H],255)],24)));
                        l[86](b,v,(l[0](l[107](Q,Z+v),J)));
                        A,p,z,V,E=7,a,H,a,H;
                    end;elseif A<=9 then
                    U=l[95](V+1,255);
                    i=l[95](E+k[U],255);
                    k[U],k[i]=k[i],k[U];
                    local H=k[l[95](k[U]+k[i],255)];
                    l[52](b,p,(l[0](l[45](Q,Z+p),H)));
                    A,V,E=2,U,i;elseif A<=10 then
                    local H=l[95](E,255);
                    local J=l[95](z+k[H],255);
                    k[H],k[J]=k[J],k[H];
                    local r;
                    E,A,z,r=l[62](k[l[95](k[H]+k[J],255)],8),0,J,l[95](H+1,255);
                    a=r;
                else
                    local l=y[3];
                    A,y=1,l;
                end;
            end;
        end;
    end;
end,[80]=rawget,[124]=buffer.readbits,od=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if k<=54 then
        local b=l[45](p,y+3);
        local X,v,a,g=128*(E-128),(Q-128)*16384,A-128,2097152*(b%128);
        local U=(b-b%128)*2097152+g+v+(X+a);
        return 128,r,y+4,H,U,Q,A,Z,f,z,J,V;elseif k<=55 then
        local k,b=l[86],l[107](p,r+V);
        k(f,V,(l[0](l.UE[H],z,b)));
        return 16,r,y,l.bE[H],E,Q,A,Z,f,z,J,V;
    else
        local A,J,r=1+y,49,33;
        local y,z=0,(r+(H+97)%256*J)%256;
        return 191,A,97,J,E,r,y,z,l[52],l.cE,l[45](p,y+A),l[0];
    end;
end,Fx=function(l,A,H,J,r,y,p)
    if A<=19 then
        if A<=18 then
            local z=p+128*(y-128);
            return 29,2+H,z,p,r;
        else
            local z=l[45](J,2+H);
            return z>=128 and 1 or 3,H,y,p,z;
        end;elseif A<=20 then
        local l=128*(p-128)+r;
        return 16,2+H,y,l,r;
    else
        return 29,1+H,y,p,r;
    end;
end,vd=function(l)
    return true,178,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Ld=function(l,A,H,J,r,y,p,z,V)
    if H<=224 then
        if H<=223 then
            return 76,128*(p-128)+r,2+V,J,z;
        else
            local E=l[45](y,1+V);
            return E<128 and 223 or 106,p,E,J,z;
        end;elseif H<=225 then
        local H=l[45](y,r);
        return 128>H and 256 or 112,p,r,J,H;
    else
        local l=128*(J-128)+A;
        return 75,p,2+r,l,z;
    end;
end,[6]=buffer.writestring,[50]=coroutine.isyieldable,[60]=buffer.len,C=function(l,...)
    return(...)();
end,[5]=bit32.rshift,Zd=function(l,A)
    local H,J,r,y=4,A[2];
    while true do
        if H<=1 then
            if H<=0 then
                local p=A[2][6];
                if p then
                    H,r,J,y=3,A[1],A[2],p;
                else
                    H,r,J=1,A[1],A[2];
                end;
            else
                A[1]=A[2][5];
                local p={__index=function(z,V)
                    local E,Q=l:lE(A,z,V);
                    if E==1 then
                        return Q;
                    end;
                end};
                A[2][6]=p;
                H,r,J,y=3,A[1],A[2],p;
            end;elseif H<=2 then
            return 1,(l[84](A[2]));elseif H<=3 then
            return 1,y;
        else
            H,r,J=A[2][7]and 2 or 0,A[1],A[2];
        end;
    end;
    A[2]=J;
    A[1]=r;
    return 0;
end,T=function(l,A,H,J,r,y,p)
    if H<=105 then
        local H,z,V=J[4],J[1],J[5];
        local E,Q=H+z,z<=0;
        H,z=E>=V,E<=V;
        V=Q and H or not Q and z;
        J[4]=E;
        if V then
            return 44,y,E;
        else
            return 147,y,r;
        end;
    else
        local H=l[45](A,2+p);
        return 128>H and 139 or 179,H,r;
    end;
end,[3]=buffer.writei16,Hx=function(l,A)
    return l[4](A,1,A.n);
end,zx=function(l,A,H,J,r,y,p,z,V,E)
    if y<=132 then
        local Q=l[45](V,3+H);
        local Z,f,k,b,X=(z-128)*128,16384*(p-128),E-128,2097152*(Q%128),Q%128;
        local p=(Q-X)*2097152;
        X=f+k+b+p+Z;
        return 0,A,4+H,X,E,V;elseif y<=133 then
        local y,p=l[118](E),1+0;
        return 144,{p,A,1-p,E+0,nil},H,z,E,y;
    else
        local y=l[45](V,3+z);
        local l,p,Q,Z,f=128*(E-128),16384*(J-128),r-128,2097152*(y%128),y%128;
        local J=(y-f)*2097152;
        y,f=l+p+Q+(J+Z),4+z;
        return 106,A,H,z,y,V;
    end;
end,[37]=string.find,Kd=function(l,A,H,J,r,y,p,z)
    if p<=162 then
        local p,V,E,Q=l[45](A,3+J),(y-128)*128,(r-128)*16384,H-128;
        local l=p%128*2097152+((p-p%128)*2097152+Q+(V+E));
        return 32,J+4,l,H;
    else
        local l,A,r=z[2],z[5],z[1];
        local p,V=l+A,A<=0;
        l,A=p>=r,p<=r;
        r=V and l or not V and A;
        z[2]=p;
        if r then
            return 200,J,y,p;
        else
            return 29,J,y,H;
        end;
    end;
end,e=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if r then
        if H<=121 then
            local r,k,b=f[4],f[2],f[5];
            local X,v=r+k,k<=0;
            k,r=X>=b,X<=b;
            b=v and k or not v and r;
            f[4]=X;
            if b then
                return 248,J,y,z,X,Z,p;
            else
                return 85,J,y,z,A,Z,p;
            end;
        else
            local r=l[45](J,y+3);
            local f,k,b,X=128*(z-128),16384*(A-128),E-128,r%128*2097152;
            local E=(r-r%128)*2097152+(k+(b+(f+X)));
            return 99,J,4+y,E,A,Z,p;
        end;elseif H<=123 then
        local H,r,E=(Z-128)*16384,V-128,128*Q;
        local V=r+H+E;
        return 227,J,y,3+z,A,V,p;
    else
        local H=l[45](J,z+1);
        if 128<=H then
            return 86,J,y,z,A,Z,H;
        else
            return 233,H,y,z,A,Z,p;
        end;
    end;
end,[79]=buffer.readi8,P={},[116]=ipairs,[41]=pairs,h=function(l,A,H,J,r,y,p,z,V,E,Q)
    if y<=70 then
        if y<=69 then
            local Z,f=16384*(p-128),z-128;
            local z=Z+128*r+f;
            return 237,H,3+V,A,z,J;
        else
            local r=l[45](Q,1+H);
            return r>=128 and 211 or 11,H,V,r,p,J;
        end;elseif y<=71 then
        local r,y=16384*(A-128),E-128;
        local z=r+(p*128+y);
        return 75,3+H,V,z,p,J;
    else
        local J=l[45](Q,H);
        return J<128 and 195 or 153,H,V,A,p,J;
    end;
end,u=function(l,A,H,J,r,y,p,z)
    if A<=86 then
        if A<=85 then
            return 207,y[1],r,p,J,H;
        else
            local V=l[45](r,z+2);
            if V<128 then
                return 129,y,V,p,J,H;
            else
                return 0,y,r,p,J,V;
            end;
        end;elseif A<=87 then
        local A=l[45](r,2+z);
        return 128>A and 238 or 107,y,r,p,A,H;
    else
        local A=l[45](r,z);
        return 128>A and 77 or 19,y,r,A,J,H;
    end;
end,[105]=coroutine.running,j=function(l,A,H,J,r,y,p,z,V)
    if p<=17 then
        if p<=16 then
            local E=l[45](r,z+2);
            if E>=128 then
                return 204,r,J,y,E,A;
            else
                return 257,E,J,y,V,A;
            end;
        else
            return 172,r,l[45](r,z+1),y,V,A;
        end;elseif p<=18 then
        local p=l[45](r,1+H);
        return p>=128 and 21 or 156,r,J,p,V,A;
    else
        local A=l[45](r,1+H);
        return 128>A and 57 or 214,r,J,y,V,A;
    end;
end,[98]=string.char,X=function(l,A,H,J,r,y,p,z,V)
    if z<=147 then
        if z<=146 then
            local E=H-42184;
            local Q,Z,f=l[118](E),l[118](E),1+0;
            return 105,{f,nil,A,1-f,E+0},p,r,Q,Z;
        else
            return 65,A[3],p,r,H,V;
        end;elseif z<=148 then
        local z,E,Q=A[3],A[4],A[5];
        local Z,f=z+E,E<=0;
        E,z=Z>=Q,Z<=Q;
        Q=f and E or not f and z;
        A[3]=Z;
        if Q then
            return 128,A,Z,r,H,V;
        else
            return 6,A,p,r,H,V;
        end;
    else
        local r=l[45](y,J);
        return r<128 and 178 or 189,A,p,r,H,V;
    end;
end,[61]=buffer.tostring,L=function(l,A,H,J,r,y,p,z,V,E,Q)
    if r<=29 then
        if r<=28 then
            local Z,f,k,b=l[45](J,3+V),(Q-128)*128,(A-128)*16384,p-128;
            local A=Z%128*2097152+(b+(k+2097152*(Z-Z%128))+f);
            return 158,z,H,4+V,A,y;
        else
            return 55,z[4],E,H,Q,y;
        end;elseif r<=30 then
        return 0==V and 141 or 41,z,H,V,Q,y;
    else
        local A=l[45](J,V);
        return 128<=A and 187 or 255,z,H,V,Q,A;
    end;
end,[76]=rawset,[38]=bit32.countlz,PE=function(l,A,H,J)
    local r,y,p,z,V,E,Q,Z,f,k,b,X=l:Id();
    local v,a,g,U,i,t,D,O,C,c,e,_,Y,N=y,p,A,H,J,z,V,E,Q,Z,f,k,b,X;
    while r do
        if v<=14 then
            if v<=6 then
                if v<=2 then
                    Z,z,y,X=l:Sd(v,D,c,e,i,t,_,C);
                    if Z==2 then
                        return g,U;elseif Z==1 then
                        v,i,C=z,y,X;
                    end;
                else
                    v,i,D,O,N=l:hd(N,c,a,i,O,C,D,v);
                end;elseif v<=10 then
                v,a,U,i,D,C,c,e,_,Y=l:nd(v,a,e,D,t,c,i,_,O,U,Y,C);
            else
                v,U,i,t,D,O,C,c=l:Bd(v,e,C,D,U,O,t,g,i,c);
            end;elseif v<=22 then
            if v<=18 then
                v,a,i,D,O,C=l:Wd(v,a,C,c,i,t,Y,D,O,e);
            else
                v,U,O,C=l:ud(e,v,C,U,N,t,O,_,D,i);
            end;elseif v<=26 then
            v,a,g,U,i,D,O,c=l:Ad(c,a,D,g,U,C,v,i,e,O);
        else
            v,a,i,O,_=l:id(O,v,a,_,i,C,c,e);
        end;
    end;
end,[119]=buffer.readstring,B=function(l,A,H,J,r,y,p)
    if A<=81 then
        local A=l[45](J,r);
        return 128<=A and 138 or 219,r,p,A;
    else
        local A=l[45](J,3+r);
        local l,J,z,V=128*(p-128),(H-128)*16384,y-128,A%128*2097152;
        local y=l+2097152*(A-A%128)+V+J+z;
        return 230,4+r,y,H;
    end;
end,[97]=tonumber,td=function(l,A,H,J,r,y,p,z)
    if p<=175 then
        if p<=174 then
            local V=l[45](J,y+2);
            return 128<=V and 229 or 103,y,V,A;
        else
            return 146,1+y,r,A;
        end;elseif p<=176 then
        return 76,z+1,r,A;
    else
        local A=l[45](J,H);
        return A>=128 and 18 or 218,y,r,A;
    end;
end,z=function(l,A,H,J,r,y,p,z,V,E,Q)
    if V<=37 then
        if V<=36 then
            local Z,f,k=Q[2],Q[1],Q[4];
            local b,X=Z+f,f<=0;
            Z,f=b>=k,b<=k;
            k=X and Z or not X and f;
            Q[2]=b;
            if k then
                return 225,H,y,b,E,J;
            else
                return 118,H,y,r,E,J;
            end;
        else
            return 60,(z-128)*128+H,2+y,r,E,J;
        end;elseif V<=38 then
        local z=l[45](H,y);
        return 128<=z and 20 or 184,H,y,r,z,J;
    else
        local l,z=16384*(J-128),p-128;
        local J=128*A+l+z;
        return 58,H,y+3,r,E,J;
    end;
end,[82]=next,G=function(l,l,A,H,J,r,y,p,z)
    if l<=5 then
        if l<=4 then
            local V,E,Q=A[3],A[4],A[1];
            local Z,f=V+E,E<=0;
            V,E=Z>=Q,Z<=Q;
            Q=f and V or not f and E;
            A[3]=Z;
            if Q then
                return 177,A,r,p,Z;
            else
                return 27,A,r,p,H;
            end;
        else
            local V=(p-128)*16384+(z-128+y*128);
            return 66,A,r+3,V,H;
        end;elseif l<=6 then
        return 159,A[2],r,p,H;
    else
        p[y]=J;
        return 212,A,r,p,H;
    end;
end,_=function(l,A,H,J,r,y,p,z)
    if p<=41 then
        if p<=40 then
            local V=l[45](y,J+1);
            return V>=128 and 132 or 50,y,z,J,H,V,A;elseif 2==J then
            return 62,y,z,J,H,r,A;
        else
            return 208,z,H,J,H,r,A;
        end;elseif p<=42 then
        return 232,y,z,H+128*(J-128),2,r,A;
    else
        local A=l[45](y,1+J);
        return A>=128 and 205 or 47,y,z,J,H,r,A;
    end;
end,[17]=buffer.writeu16,Ex=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if r<=147 then
        return 12,p[2],Z,E;elseif r<=148 then
        local r=(A*Z+J)%256;
        l[52](V,y,(l[0](r,E,(l[45](z,y+Q)))));
        return 153,p,r,E;
    else
        local l,A=128*(E-128)+z,H+2;
        return 106,p,Z,l;
    end;
end,Nd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if p<=30 then
        return A<45 and 161 or 66,H,y,z,A,E,r,Q,J,V;elseif p<=31 then
        local A,p,k,b=H+1,(y+247)%256,4160223223,0;
        local X,v,a=l[86],l.cE,l[107](Z,b+A);
        X(v,b,(l[0](l.UE[p],k,a)));
        X=l.bE[p];
        b=4;
        return 97,A,k,X,b,l[86],l.cE,l[107](Z,b+A),l.UE[X],l[0];
    else
        local A=l[45](Z,f+1);
        return A<128 and 143 or 53,H,y,z,A,E,r,Q,J,V;
    end;
end,dd=function(l,A,H,J,r,y,p,z,V,E)
    if z<=196 then
        if z<=195 then
            return 7,r+1,p;
        else
            y[J]=H;
            return 4,r,p;
        end;elseif z<=197 then
        return 75,1+r,p;
    else
        local H=l[45](E,3+r);
        local l,J,y,z,E=(p-128)*128,16384*(A-128),V-128,H%128*2097152,H%128;
        local A=2097152*(H-E);
        E=y+l+(z+(J+A));
        return 75,r+4,E;
    end;
end,M=function(l,A,H,J,r,y,p,z,V,E)
    if V<=21 then
        if V<=20 then
            local Q=l[45](p,E+1);
            return Q<128 and 15 or 206,E,Q,z,y;
        else
            local Q=l[45](p,r+2);
            return Q>=128 and 171 or 14,E,H,z,Q;
        end;elseif V<=22 then
        local V=l[45](p,3+E);
        local Q,Z,f,k,b=(z-128)*128,(J-128)*16384,A-128,V%128*2097152,V%128;
        local A=2097152*(V-b);
        V=k+(f+Q+Z+A);
        return 182,4+E,H,V,y;
    else
        local A=l[45](p,1+r);
        return A<128 and 192 or 87,E,H,z,A;
    end;
end,n=function(l,A,H,J,r,y,p,z)
    if z<=76 then
        if z<=74 then
            if z<=73 then
                return 154,r,1+J,y,A;
            else
                return 250,r,J+1,y,A;
            end;elseif z<=75 then
            local V=l[45](H,r);
            return 128<=V and 131 or 247,r,J,V,A;
        else
            local V=l[45](H,r);
            return 128<=V and 150 or 126,r,V,y,A;
        end;elseif z<=78 then
        if z<=77 then
            return 161,r,1+J,y,A;
        else
            local V=l[45](H,J+2);
            return 128>V and 188 or 82,r,J,y,V;
        end;elseif z<=79 then
        local l=p+(A-128)*128;
        return 182,r+2,J,y,l;
    else
        return 237,r,1+J,y,A;
    end;
end,[4]=unpack,[74]=Color3.new,Md=function(l,A,H,J,r,y,p,z,V,E)
    if r<=216 then
        if r<=215 then
            local Q=J+128*(A-128);
            return 31,z+2,Q;
        else
            p[H]=V-V%1;
            return 98,z,A;
        end;elseif r<=217 then
        local H=l[45](y,E+2);
        return 128<=H and 134 or 5,z,H;
    else
        return 196,z+1,A;
    end;
end,pd=function(l,A,H,J,r,y,p,z,V,E)
    if y then
        if p<=0 then
            local y,Q,Q=l[45](r,z),1+z,l[111](H);
            l[23](Q,0,y);
            return 114,z,H,Q,J;elseif p<=1 then
            local y=H+1;
            local Q=l[45](r,y);
            return Q<128 and 47 or 32,y,Q,E,J;
        else
            local y=l[119](r,z,H);
            V[E]=y;
            return 114,z,H,y,J;
        end;elseif p<=3 then
        local r=l[45](A,3);
        local y,V,Q,Z,f=128*(z-128),(H-128)*16384,E-128,2097152*(r%128),r%128;
        local k,b=(r-f)*2097152,Q+V+(Z+y);
        return 94,k+b,4,E,J;elseif p<=4 then
        return 0,z+1,H,E,J;
    else
        local J=l[45](A,H+2);
        return 128<=J and 108 or 187,z,H,E,J;
    end;
end,ad=function(l,l,A,H,J,r,y,p)
    if A<=12 then
        local z,V=r-1,1+0;
        local r=l-V;
        return 46,{nil,z+0,V,r,J},y,H,p;elseif A<=13 then
        local l,A,r=J[5],J[1],J[2];
        local z,V=l+A,A<=0;
        l,A=z>=r,z<=r;
        r=V and l or not V and A;
        J[5]=z;
        if r then
            return 110,J,y,H,z;
        else
            return 83,J,y,H,p;
        end;
    else
        local l=128*(H-128)+p;
        return 62,J,y+2,l,p;
    end;
end,[77]=bit32.countrz,[118]=table.create,[39]=function(l,l)
    return function(l,A)
        local A=l[1];
        local H=l[2];
        return function()
            local l=1;
            while true do
                if l<=0 then
                    return;
                else
                    A[4][A[6]](H[4][H[6]]);
                    l=0;
                end;
            end;
        end;
    end;
end,[54]=typeof,[85]=buffer.writei32,wd=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if Z<=228 then
        if Z<=227 then
            A[H]=J;
            return 83,y,E,A;
        else
            local J,f=(A-128)*16384,r-128;
            local k=J+(H*128+f);
            return 53,y+3,E,k;
        end;elseif Z<=229 then
        local H,J,Z,f=l[45](V,3+y),128*(E-128),(p-128)*16384,z-128;
        local l=2097152*(H%128)+((H-H%128)*2097152+f+Z+J);
        return 2,4+y,l,A;
    else
        Q[A]=r;
        return 90,y,E,A;
    end;
end,s=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k,b,X,v,a,g)
    if v<=60 then
        local v={};
        X[-2]=H;
        p[-2]=Z;
        X[-1]=v;
        p[-1]=v;
        l[19](X,a);
        l[19](p,a);
        return 208,V,b,l[g](l,E,f,y,H,X,b,r,Z,A,nil,p,nil,Q),z;
    else
        local A=l[45](f,3+b);
        local l,H,r,p=(z-128)*128,16384*(k-128),J-128,2097152*(A%128);
        local J=2097152*(A-A%128)+(H+r)+l+p;
        return 161,f,4+b,y,J;
    end;
end,ax=function(l,A,H,J,r,y,p)
    if r<=11 then
        local r,z,V=y[3],y[2],y[5];
        local E,Q=r+z,z<=0;
        z,r=E>=V,E<=V;
        V=Q and z or not Q and r;
        y[3]=E;
        if V then
            return 24,E,H;
        else
            return 35,J,H;
        end;
    else
        local H=l[45](p,A+2);
        return 128<=H and 34 or 36,J,H;
    end;
end,ox=getfenv(),[62]=bit32.lshift,a=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if z<=110 then
        if z<=109 then
            local k,b,X=l[107](V,Q),Q+4,1+0;
            return 148,{nil,r,1-X,X,k+0},b,1,{},p,Z,A;
        else
            local k=l[45](V,3+H);
            local b,X,v,a,g=128*(Z-128),(J-128)*16384,E-128,k%128*2097152,k%128;
            local J=(k-g)*2097152;
            g=a+b+(J+X+v);
            return 31,r,4+H,Q,y,p,g,A;
        end;elseif z<=111 then
        local J=l[45](V,f+2);
        return J<128 and 39 or 48,r,H,Q,y,p,Z,J;
    else
        local J=l[45](V,f+1);
        return 128<=J and 217 or 190,r,H,Q,y,J,Z,A;
    end;
end,q=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if Q<=49 then
        if Q<=48 then
            local f=l[45](Z,r+3);
            local k,b,X,v,a=128*(J-128),(z-128)*16384,p-128,2097152*(f%128),f%128;
            local p=(f-a)*2097152;
            a=k+b+(v+(p+X));
            return 58,4+r,H,E,A,V,a;
        else
            local p=l[45](Z,r);
            return p>=128 and 235 or 175,r,H,E,A,p,J;
        end;elseif Q<=50 then
        local p=y+(A-128)*128;
        return 259,r,H+2,E,p,V,J;
    else
        local y=l[45](Z,1+r);
        return 128>y and 137 or 157,r,H,y,A,V,J;
    end;
end,Bx=function(l,A,H,J,r,y,p,z,V)
    if y<=170 then
        if y<=168 then
            return r<=26 and 91 or 30,z,p,A,H;elseif y<=169 then
            return 234>=r and 138 or 111,z,p,A,H;
        else
            local E,Q=(H-128)*16384,r-128;
            local Z=E+128*V+Q;
            return 118,z,p+3,A,Z;
        end;elseif y<=171 then
        local V,E=16384*(A-128),J-128;
        local J=V+(r*128+E);
        return 57,z,3+p,J,H;elseif y<=172 then
        local J=p+1;
        local r=l[45](H,J);
        return r<128 and 4 or 75,J,r,A,H;
    else
        return 2147483648>p and 157 or 70,z,p,A,H;
    end;
end,Fd=function(l,A,H,J,r,y,p,z,V)
    if V<=18 then
        local E,Q=l[45](z,y),y+1;
        if 16<E then
            return 15,E,p,J,Q;
        else
            return 150,Q,p,J,r;
        end;elseif V<=19 then
        local V=r+128*(J-128);
        return 72,y,2+p,V,r;
    else
        local V=l[45](z,3+y);
        local l,z,E,Q=(r-128)*128,16384*(A-128),H-128,2097152*(V%128);
        local A=E+(2097152*(V-V%128)+z)+l+Q;
        return 118,4+y,p,J,A;
    end;
end,[109]=function(l,l)
    return function(l,l,l)
        local A=l[1];
        local H=l[2];
        return function()
            local l,J,r=3;
            while true do
                if l<=1 then
                    if l<=0 then
                        return;
                    else
                        A[4][A[6]]=J%r;
                        A[4][A[6]]=(72299*A[4][A[6]]+71887593)%268435456;
                        A[4][A[6]]=(1033595*A[4][A[6]]+265877947)%268435456;
                        A[4][A[6]]=(769113*A[4][A[6]]+161398863)%268435456;
                        l,J=2,24259*A[4][A[6]];
                    end;elseif l<=2 then
                    A[4][A[6]]=(J+65977281)%268435456;
                    A[4][A[6]]=(196321*A[4][A[6]]+96273163)%268435456;
                    H[4][H[6]]=(1*H[4][H[6]]+97449034)%268435456;
                    A[4][A[6]],l=(775031*A[4][A[6]]+58896031)%268435456,0;
                else
                    A[4][A[6]]=(93101*A[4][A[6]]+198386861)%268435456;
                    A[4][A[6]]=(245977*A[4][A[6]]+79668303)%268435456;
                    A[4][A[6]]=(383863*A[4][A[6]]+95600469)%268435456;
                    l,J,r=1,1010807*A[4][A[6]]+236763139,268435456;
                end;
            end;
        end;
    end;
end,E=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if A<=57 then
        if A<=56 then
            local f=l[45](E,2+p);
            return f>=128 and 198 or 71,J,f,V;
        else
            local l=128*(V-128)+z;
            return 161,J+2,r,l;
        end;elseif A<=58 then
        y[Q]=Z;
        return 105,J,r,V;
    else
        local l=(r-128)*128+H;
        return 237,J+2,l,V;
    end;
end,[71]=2.967677272E9,R=function(l,...)
    (...)[...]=nil;
end,W=function(l,A,H,J,r,y,p)
    if H<=83 then
        local H,z,V=p[4],p[1],p[5];
        local E,Q=H+z,z<=0;
        H,z=E>=V,E<=V;
        V=Q and H or not Q and z;
        p[4]=E;
        if V then
            return 149,E,A;
        else
            return 239,r,A;
        end;
    else
        local A=l[45](J,y+2);
        return A>=128 and 199 or 95,r,A;
    end;
end,[99]=2.810589866E9,[31]=string.sub,[30]=string.unpack,[64]=string.gsub,kx=function(l,A,H,J,r,y,p,z,V,E)
    if p<=14 then
        if p<=13 then
            local Q,Z,f=J[2],J[1],J[5];
            local k,b=Q+Z,Z<=0;
            Z,Q=k>=f,k<=f;
            f=b and Z or not b and Q;
            J[2]=k;
            if f then
                return 23,J,z,y,H,k;
            else
                return 28,J,z,y,H,E;
            end;
        else
            local Q=E+(H-128)*128;
            return 17,J,z+2,y,Q,E;
        end;elseif p<=15 then
        return 27,J,1+z,y,H,E;elseif p<=16 then
        y[E]=A;
        return 13,J,z,y,H,E;
    else
        local A,p=l[45](V,z),z+1;
        r[7]=0~=A;
        A=l[118](y);
        r[5]=A;
        local l=1+0;
        return 13,{l,1-l,nil,J,y+0},p,A,H,E;
    end;
end,Rx=function(l,A,H,J,r,y,p,z,V,E)
    if J<=68 then
        if J<=66 then
            local Q,Z,f=1+V,(p+140)%256,0;
            l[86](l.cE,0,(l[0](l[107](y,Q+0),2358021260,l.UE[Z])));
            Q=l.bE[Z];
            return 123,l[21](l.cE,E),y,H,z;elseif J<=67 then
            local p=l[111](V);
            l[10](p,0,y,A,V);
            local E=V+A;
            return 123,p,y,H,z;
        else
            local A=l[45](y,1+V);
            if 128>A then
                return 149,V,A,H,z;
            else
                return 80,V,y,A,z;
            end;
        end;elseif J<=69 then
        local A=l[45](r,1+V);
        return A<128 and 166 or 92,V,y,H,A;elseif J<=70 then
        return 157,V-4294967296,y,H,z;
    else
        return 57,V+1,y,H,z;
    end;
end,[102]=7.19529562E8,Qx=function(l,A,H)
    local J,r,y,p,z,V,E,Q,Z,f,k,b,X,v,a,g,U,i,t,D,O=l:d();
    local C,c,e,_,Y,N,u,I,T,j,d,m,L,n,x,K,W,R,B,P,G,F=r,y,H,A,p,z,V,E,Q,Z,f,k,b,X,v,a,g,U,i,t,D,O;
    while J do
        if C<=129 then
            if C<=64 then
                if C<=31 then
                    if C<=15 then
                        if C<=7 then
                            if C<=3 then
                                C,e,N,u,m=l:V(m,G,I,F,e,N,C,u,P,Y);
                            else
                                C,c,Y,d,W=l:G(C,c,W,n,Y,L,d,m);
                            end;elseif C<=11 then
                            C,Y,N,u,n=l:f(I,u,K,N,x,C,Y,n,j);
                        else
                            C,c,Y,N,u,T,d,R=l:O(m,d,Y,R,P,c,C,B,T,u,e,N);
                        end;elseif C<=23 then
                        if C<=19 then
                            C,e,K,B,P,G=l:j(G,N,K,e,B,C,Y,P);
                        else
                            C,Y,m,n,P=l:M(K,m,x,N,P,e,n,C,Y);
                        end;elseif C<=27 then
                        C,c,Y,N,j,x=l:g(j,e,C,Y,x,K,N,c,W);
                    else
                        C,c,Y,N,u,n=l:L(T,Y,e,C,n,j,c,N,I,u);
                    end;elseif C<=47 then
                    if C<=39 then
                        if C<=35 then
                            C,c,Y,u,I,W=l:w(c,C,Y,W,e,u,N,I);
                        else
                            C,e,Y,j,d,B=l:z(G,e,B,j,Y,P,R,C,d,c);
                        end;elseif C<=43 then
                        C,e,Y,N,u,j,R=l:_(R,u,N,j,e,C,Y);
                    else
                        C,N,T,x,W,B=l:J(R,B,N,C,e,x,Y,d,W,T,j);
                    end;elseif C<=55 then
                    if C<=51 then
                        C,Y,N,I,T,K,B=l:q(T,N,B,Y,j,G,P,K,I,C,e);
                    else
                        C,c,Y,N,T,j,d,m=l:m(d,C,Y,j,c,m,T,N);
                    end;elseif C<=59 then
                    C,N,d,P=l:E(C,m,N,d,K,Y,G,P,e,R,B);elseif C<=61 then
                    C,e,N,I,P=l:s(n,d,F,_,I,W,P,x,j,u,K,e,G,N,m,C,T,L);
                else
                    C,c,e,Y,N,u,B=l:I(T,c,N,u,C,Y,B,e);
                end;elseif C<=96 then
                if C<=80 then
                    if C<=72 then
                        if C<=68 then
                            C,c,e,Y,n,R=l:S(u,Y,c,R,n,d,j,e,C,x);
                        else
                            C,Y,N,I,d,n=l:h(I,Y,n,L,C,d,m,N,j,e);
                        end;
                    else
                        C,Y,N,j,n=l:n(n,e,N,Y,j,x,C);
                    end;elseif C<=88 then
                    if C<=84 then
                        if C<=82 then
                            C,N,m,L=l:B(C,L,e,N,n,m);
                        else
                            C,L,K=l:W(K,C,e,L,Y,c);
                        end;
                    else
                        C,c,e,P,G,F=l:u(C,F,G,e,c,P,N);
                    end;elseif C<=92 then
                    C,Y,N,u,d,L=l:A(u,c,N,L,C,e,Y,I,d);
                else
                    C,Y,N,u,n=l:i(u,C,Y,e,K,N,x,n);
                end;elseif C<=112 then
                if C<=104 then
                    if C<=100 then
                        C,u,I,x,R=l:Z(e,u,I,R,Y,x,C);elseif C<=102 then
                        C,Y,I,P=l:v(x,P,_,e,u,I,L,d,N,C,R,Y,T,n,B,K,W,m,j);
                    else
                        C,Y,N,u=l:p(Y,u,C,e,I,N);
                    end;elseif C<=108 then
                    if C<=106 then
                        C,N,R=l:T(e,C,c,R,N,u);
                    else
                        C,N,u,B=l:Y(C,j,u,e,T,G,B,N,P);
                    end;
                else
                    C,c,N,u,I,m,L,G=l:a(G,N,n,c,I,m,C,e,x,u,L,Y);
                end;elseif C<=120 then
                if C<=116 then
                    C,Y,N,u,L,K=l:k(K,C,x,n,L,u,N,e,Y,T);
                else
                    C,c,Y,N,T,j,P=l:F(d,j,C,P,e,G,T,c,Y,N,F);
                end;elseif C<=124 then
                p=C<=122;
                i,Z,O,X,D,H,z=l:e(I,C,e,p,Y,G,N,x,j,K,n,c);
                C,e,Y,N,I,n,G=i,Z,O,X,D,H,z;
            else
                C,e,Y,N,u,T,K=l:D(W,u,I,N,R,T,G,Y,e,P,C,j,K);
            end;elseif C<=194 then
            if C<=161 then
                if C<=145 then
                    if C<=137 then
                        if C<=133 then
                            C,c,Y,N,I,d,L=l:N(Y,I,c,L,d,C,e,N);
                        else
                            C,Y,u,j,d,x=l:r(K,u,d,I,C,j,L,x,m,Y,e);
                        end;elseif C<=141 then
                        C,_,Y,N,d,n=l:H(d,_,N,C,u,L,m,Y,e,n);
                    else
                        C,Y,m,L,K,B=l:Q(W,e,m,P,K,B,Y,L,C);
                    end;elseif C<=153 then
                    if C<=149 then
                        C,c,T,n,K,W=l:X(c,K,N,n,e,T,C,W);
                    else
                        C,Y,u,j,x=l:o(W,j,x,e,K,u,C,Y,N);
                    end;elseif C<=157 then
                    C,e,N,j,K,R,P=l:y(e,K,B,j,N,P,C,Y,R);
                else
                    C,N,u,T,x=l:x(x,K,T,W,N,u,B,e,C,P);
                end;elseif C<=177 then
                if C<=169 then
                    if C<=165 then
                        if C<=163 then
                            C,Y,u,j=l:Kd(e,j,Y,I,u,C,c);
                        else
                            C,Y,N,n=l:Rd(N,K,Y,n,C,e,x);
                        end;
                    else
                        C,Y,N,m,x=l:Ud(W,C,j,Y,u,L,I,m,K,x,N);
                    end;elseif C<=173 then
                    C,N,j,R,B=l:bd(K,e,Y,j,R,N,P,B,C);
                else
                    C,Y,I,R=l:td(R,N,e,I,Y,C,u);
                end;elseif C<=185 then
                if C<=181 then
                    C,_,Y,N,n,K=l:Cd(x,u,C,K,n,Y,_,N,e);
                else
                    C,c,Y,N,L,x,K=l:ld(K,C,n,x,Y,e,c,N,L);
                end;elseif C<=189 then
                C,N,m,x,W=l:cd(C,Y,x,L,n,m,e,W,N);
            else
                C,Y,N,I,d,L,K,B=l:Pd(e,n,B,K,N,P,Y,L,m,I,d,C);
            end;elseif C<=226 then
            if C<=210 then
                if C<=202 then
                    if C<=198 then
                        C,Y,I=l:dd(j,R,W,Y,x,I,C,d,e);
                    else
                        C,c,Y,n=l:Vd(c,Y,j,N,C,K,n,e,x,u);
                    end;elseif C<=206 then
                    if C<=204 then
                        C,e,Y,N,W=l:Gd(B,N,e,R,Y,C,P,W);
                    else
                        C,L,B=l:fd(N,C,L,Y,e,B);
                    end;
                else
                    f,k,g,U,a,Q=l:Od(d,L,e,N,Y,W,C,B,m,R);
                    if f==1 then
                        C,Y,N,d,W=k,g,U,a,Q;elseif f==2 then
                        return I,e,Y;
                    end;
                end;elseif C<=218 then
                if C<=214 then
                    C,j,L,x,F=l:jd(x,N,e,j,c,F,C,L,Y);
                else
                    C,N,L=l:Md(L,u,n,C,e,I,N,T,Y);
                end;elseif C<=222 then
                C,N,B=l:gd(C,c,N,B);
            else
                C,_,Y,I,d=l:Ld(j,C,I,Y,e,_,d,u);
            end;elseif C<=242 then
            if C<=234 then
                if C<=230 then
                    C,Y,N,d=l:wd(d,L,n,m,Y,u,I,e,N,T,C);
                else
                    C,e,Y,N,I,T,n=l:zd(n,Y,_,N,I,C,x,e,T,P);
                end;elseif C<=238 then
                C,c,d,m,W,B=l:_d(P,G,c,C,d,W,N,Y,B,e,m);
            else
                C,c,N,d,x=l:Jd(x,N,d,c,K,C,e,W);
            end;elseif C<=250 then
            if C<=246 then
                C,Y,m,n,K=l:qd(N,W,K,C,m,R,n,e,Y);
            else
                C,c,Y,N,I,W,R=l:md(Y,c,N,e,C,W,I,R);
            end;elseif C<=254 then
            C,e,Y,N,I,n,x=l:Ed(Y,x,u,_,n,N,e,K,C,T,I);
        else
            C,c,e,Y,N,T,j,L=l:sd(Y,N,B,x,n,R,j,C,T,e,L,c);
        end;
    end;
end,Cx=function(l,A,H,J,r,y,p,z,V,E)
    if r<=87 then
        return 72,J,y+1,p;elseif r<=88 then
        local r=l[45](A,3+y);
        local l,A,Q,Z=128*(p-128),16384*(z-128),H-128,r%128*2097152;
        local H=l+2097152*(r-r%128)+(Z+A+Q);
        return 72,J,4+y,H;
    else
        local l,A=V-1,1+0;
        return 152,{J,E-A,nil,l+0,A},y,p;
    end;
end,i=function(l,A,H,J,r,y,p,z,V)
    if H<=94 then
        if H<=93 then
            local E,Q,Z=l[45](r,p+3),(V-128)*128,(z-128)*16384;
            local f=y-128+(E%128*2097152+(E-E%128)*2097152+Q+Z);
            return 227,J,4+p,A,f;
        else
            local E=l[45](r,1);
            return E>=128 and 193 or 42,J,p,E,V;
        end;elseif H<=95 then
        local l,H,r=16384*(V-128),z-128,y*128;
        local y=H+l+r;
        return 7,J+3,p,A,y;
    else
        return 183,J,1+p,A,V;
    end;
end,[46]=function(l,A)
    return function(A,H,H,H)
        local H=A[1];
        local J=A[2];
        return function(A,r,y)
            local p,z=1;
            local V,E,Q,Z,f,k,b,X,v,a,g,U=A,r,y;
            while true do
                r=nil;
                if p<=14 then
                    if p<=6 then
                        if p<=2 then
                            if p<=0 then
                                p,Q=7,Q+1;elseif p<=1 then
                                y,A=V[5][E],V[4];
                                local i=y+1;
                                local y=l[45](A,i);
                                p,Z,f,k=y<128 and 9 or 13,A,i,y;
                            else
                                local A,y=249,149;
                                r=(Q+E)%256;
                                local i,t,D=l[111](k),Q*16843009,k-k%4;
                                local O,C=D-1,4+0;
                                local c=0-C;
                                local e={C,nil,z,O+0,c};
                                p,z,E,b,X,v,a,g=22,e,r,A,y,i,t,D;
                            end;elseif p<=4 then
                            if p<=3 then
                                p,Q=21,Q+1;
                            else
                                r=(b*E+X)%256;
                                l[52](v,k,(l[0](l[45](Z,f+k),Q,r)));
                                p,E=24,r;
                            end;elseif p<=5 then
                            local A=l[45](Z,f+2);
                            p,X=A<128 and 6 or 12,A;
                        else
                            p,k,f=2,(k-128)*16384+(b-128)+X*128,f+3;
                        end;elseif p<=10 then
                        if p<=8 then
                            if p<=7 then
                                local A=l[45](v,Q);
                                p,b=A<128 and 3 or 18,A;
                            else
                                p,b,Q=21,(b-128)*128+X,Q+2;
                            end;elseif p<=9 then
                            p,f=2,f+1;
                        else
                            local A=l[45](v,Q+1);
                            p,b=A<128 and 14 or 29,A;
                        end;elseif p<=12 then
                        if p<=11 then
                            local A=l[45](v,Q+2);
                            p,a=A<128 and 19 or 20,A;
                        else
                            local A=l[45](Z,f+3);
                            p,k,f=2,(k-128)*128+(b-128)*16384+(X-128)+A%128*2097152+(A-A%128)*2097152,f+4;
                        end;elseif p<=13 then
                        local A=l[45](Z,f+1);
                        p,b=A<128 and 17 or 5,A;
                    else
                        p,k,Q=7,(k-128)*128+b,Q+2;
                    end;elseif p<=22 then
                    if p<=18 then
                        if p<=16 then
                            if p<=15 then
                                local A=z[5];
                                V[6]=l[84](V);
                                local y,i,t=l:Qx(V,v);
                                local D=l[45](v,t);
                                p,z,V,E,Q,k=D<128 and 0 or 10,A,y,i,t,D;
                            else
                                local A=l[45](v,Q+3);
                                p,k,Q=7,(k-128)*128+(b-128)*16384+(X-128)+A%128*2097152+(A-A%128)*2097152,Q+4;
                            end;elseif p<=17 then
                            p,k=25,(k-128)*128+b;
                        else
                            local A=l[45](v,Q+1);
                            p,X=A<128 and 8 or 11,A;
                        end;elseif p<=20 then
                        if p<=19 then
                            p,b,Q=21,(b-128)*16384+(X-128)+a*128,Q+3;
                        else
                            local A=l[45](v,Q+3);
                            p,b,Q=21,(b-128)*128+(X-128)*16384+(a-128)+A%128*2097152+(A-A%128)*2097152,Q+4;
                        end;elseif p<=21 then
                        local A,y=l[45](v,Q),Q+1;
                        l[23](Z,f+k,A,b);
                        p=23;
                    else
                        local A,y,i=z[5],z[1],z[4];
                        local t,D=A+y,y<=0;
                        A,y=t>=i,t<=i;
                        i=D and A or not D and y;
                        z[5]=t;
                        if i then
                            p,U=27,t;
                        else
                            p=30;
                        end;
                    end;elseif p<=26 then
                    if p<=24 then
                        if p<=23 then
                            return V,E;
                        else
                            local A,y,V=z[2],z[3],z[1];
                            local i,t=A+y,y<=0;
                            A,y=i>=V,i<=V;
                            V=t and A or not t and y;
                            z[2]=i;
                            if V then
                                p,k=4,i;
                            else
                                p=15;
                            end;
                        end;elseif p<=25 then
                        p,f=2,f+2;
                    else
                        local A,y=k-1,1+0;
                        local V=g-y;
                        local g={A+0,V,y,nil,z};
                        p,z=24,g;
                    end;elseif p<=28 then
                    if p<=27 then
                        local A,y,V=l[86],l[107](Z,f+U),H[4][H[6]][E];
                        A(v,U,(l[0](y,V,a)));
                        r=J[4][J[6]][E];
                        p,E=22,r;
                    else
                        p,k,Q=7,(k-128)*16384+(b-128)+X*128,Q+3;
                    end;elseif p<=29 then
                    local A=l[45](v,Q+2);
                    p,X=A<128 and 28 or 16,A;
                else
                    local l=z[3];
                    p,z=26,l;
                end;
            end;
        end;
    end;
end,Cd=function(l,A,H,J,r,y,p,z,V,E)
    if J<=179 then
        if J<=178 then
            return 227,z,p,1+V,y,r;
        else
            local Q=l[45](E,3+H);
            local Z,f,k,b,X=(z-128)*128,16384*(p-128),V-128,2097152*(Q%128),(Q-Q%128)*2097152;
            return 76,f+k+Z+(X+b),4+H,V,y,r;
        end;elseif J<=180 then
        local H=l[45](E,2+V);
        return 128>H and 123 or 93,z,p,V,y,H;
    else
        local l=A+128*(y-128);
        return 227,z,p,V+2,l,r;
    end;
end,Xx=function(l,l,A)
    return l[4][l[6]+A];
end,[19]=setmetatable,N=function(l,A,H,J,r,y,p,z,V)
    if p<=131 then
        if p<=130 then
            local E,Q=l[107](z,A),A+4;
            local Z,f,k,b=l[107](z,Q),Q+4,V-V%1,1+0;
            Q=k-b;
            return 163,{E+0,Q,nil,J,b},E,Z,f,y,r;
        else
            local E=l[45](z,A+1);
            return 128>E and 119 or 144,J,A,V,H,E,r;
        end;elseif p<=132 then
        local p=l[45](z,V+2);
        return 128<=p and 45 or 52,J,A,V,H,p,r;
    else
        local r=l[45](z,V+2);
        return 128>r and 69 or 140,J,A,V,H,y,r;
    end;
end,RE=function(l,A,H,J)
    local r=l[7];
    r();
    for l,y,p,z,V,E,Q,Z,f,k in A,H,J do
        r(true,{l,y,p,z,V,E,Q,Z,f,k});
    end;
end,Sx=function(l,A,H,J,r,y,p,z)
    if r<=158 then
        if r<=156 then
            local V=H+1;
            local E=l[45](z,V);
            return E<128 and 21 or 189,J,V,E;elseif r<=157 then
            return 123,J,H*4294967296+J,y;
        else
            return A~=248 and 182 or 156,J,H,y;
        end;elseif r<=159 then
        local A,V,E=H+1,(240+p)%256,0;
        l[86](l.cE,0,(l[0](4042322160,l[107](z,0+A),l.UE[V])));
        A=l.bE[V];
        return 123,J,l[65](l.cE,y),y;elseif r<=160 then
        return 183,J+1,H,y;
    else
        local A=1+H;
        local H=l[45](z,A);
        return 128<=H and 188 or 164,A,H,y;
    end;
end,Yx=function(l,A,H,J,r,y,p)
    if H<=9 then
        local H=l[45](A,2+r);
        return 128>H and 22 or 10,r,y,H;
    else
        local H=l[45](A,r+3);
        local l,A,z,V=128*(y-128),(J-128)*16384,p-128,2097152*(H%128);
        local J=l+(z+(A+(H-H%128)*2097152)+V);
        return 17,4+r,J,p;
    end;
end,[68]=function(l,A,H,J,r,y,p,z,V,E,E,E,Q,Q,Q)
    local Q,Z,f,k,b,X,v,a,g,U,i,t,D,O,C,c,e,_=l[118],l[0],l[95],l[5],l[45],l[86],l[107],l[52],l[93],l[36],l[4],l[24],l[62],l.ox,l[9],l[82],l[100],l.RE;
    return function(Y,N,u,I,I)
        local T,j,d,m,L,n,x,K,W,R,B,P,G,F,o,S,M,s=Q,Z,f,k,b,X,v,a,g,U,i,t,D,O,C,c,e,_;
        return function(...)
            local Q,Z,f,k,b,X,v,a,g;
            local U=T(A);
            local A,i,t,D,O,C;
            if p==82 then
                A,i,t,D,O,C=J,H,p,Y,u,N;
                while true do
                    local c=r[A];
                    if c<47 then
                        if c>=23 then
                            if c>=35 then
                                if c<41 then
                                    if c>=38 then
                                        if c<39 then
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i=i-1;
                                        else
                                            if c~=40 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]~=f;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]%f;
                                            end;
                                        end;
                                    else
                                        if c>=36 then
                                            if c==37 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                i+=1;
                                                U[i]=l[j(V[A],(d(j(t,r[A],A),127)))];
                                            end;
                                        else
                                            f=j(V[A],(d(j(D,(d(m(D,29),7))),536870911)));
                                            local e,_,w=m(f,8),d(f,255),z[5];
                                            local h=j(w[e],203489886);
                                            w[e]=h;
                                            e,w=z[4],h+1;
                                            h=L(e,w);
                                            local q,l8;
                                            if h<128 then
                                                q,l8=h,w+1;
                                            else
                                                local A8=L(e,w+1);
                                                if A8<128 then
                                                    q,l8=(h-128)*128+A8,w+2;
                                                else
                                                    local H8=L(e,w+2);
                                                    if H8<128 then
                                                        q,l8=(h-128)*16384+(A8-128)+H8*128,w+3;
                                                    else
                                                        local J8=L(e,w+3);
                                                        q,l8=(h-128)*128+(A8-128)*16384+(H8-128)+J8%128*2097152+(J8-J8%128)*2097152,w+4;
                                                    end;
                                                end;
                                            end;
                                            w,h=_*16843009,l8+q;
                                            local A8=h-q%4;
                                            for q=l8,A8-1,4 do
                                                n(e,q,(j(x(e,q),w)));
                                            end;
                                            for w=A8,h-1,1 do
                                                K(e,w,(j(L(e,w),_)));
                                            end;
                                            V[A]=79;
                                            r[A]=72;
                                        end;
                                    end;
                                else
                                    if c<44 then
                                        if c<42 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>f;
                                        else
                                            if c==43 then
                                                f=i-j(V[A],(d(j(A,86),127)));
                                                k=U[f];
                                                U[f]=U[i];
                                                U[i]=k;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]-f;
                                            end;
                                        end;
                                    else
                                        if c<45 then
                                            i+=1;
                                            U[i]=z;
                                        else
                                            if c==46 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]//f;
                                            else
                                                f=V[A];
                                                local e,_,w=m(f,8),d(f,255),z[5];
                                                local h=j(w[e],203489886);
                                                w[e]=h;
                                                w,e=z[4],h+1;
                                                h=L(w,e);
                                                local q,l8;
                                                if h<128 then
                                                    q,l8=h,e+1;
                                                else
                                                    local A8=L(w,e+1);
                                                    if A8<128 then
                                                        q,l8=(h-128)*128+A8,e+2;
                                                    else
                                                        local H8=L(w,e+2);
                                                        if H8<128 then
                                                            q,l8=(h-128)*16384+(A8-128)+H8*128,e+3;
                                                        else
                                                            local J8=L(w,e+3);
                                                            q,l8=(h-128)*128+(A8-128)*16384+(H8-128)+J8%128*2097152+(J8-J8%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                e,h=_*16843009,l8+q;
                                                local A8=h-q%4;
                                                for q=l8,A8-1,4 do
                                                    n(w,q,(j(x(w,q),e)));
                                                end;
                                                for e=A8,h-1,1 do
                                                    K(w,e,(j(L(w,e),_)));
                                                end;
                                                V[A]=194;
                                                r[A]=72;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if c>=29 then
                                    if c<32 then
                                        if c>=30 then
                                            if c~=31 then
                                                f,k=j(V[A],(d(j(t,A,r[A]),127))),U[i];
                                                i-=1;
                                                g,a=i-f,U[i];
                                                v=a.n;
                                                X=f-1+v;
                                                a.n=X;
                                                W(a,1,v,f,a);
                                                W(U,g+1,i-1,1,a);
                                                Q,i=R(U[g](B(a,1,a.n))),g+k-1;
                                                W(Q,1,k,g,U);
                                            else
                                                if Z then
                                                    local e=j(V[A],(d(j(r[A],t),127)));
                                                    local _=Z[e];
                                                    if _ then
                                                        _[4]=_;
                                                        _[5]=U[e];
                                                        _[6]=5;
                                                        Z[e]=nil;
                                                    end;
                                                end;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]..f;
                                        end;
                                    else
                                        if c>=33 then
                                            if c~=34 then
                                                i+=1;
                                                U[i]=E[A];
                                                A+=1;
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                A,i=if U[i]then A else j(V[A],(d(j(79,t,r[A]),127))),i-1;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>=f;
                                        end;
                                    end;
                                else
                                    if c<26 then
                                        if c>=24 then
                                            if c~=25 then
                                                U[i]=not U[i];
                                            else
                                                if U[i]then
                                                    i-=1;
                                                    A=j(V[A],(d(t,127)));
                                                else
                                                end;
                                            end;
                                        else
                                            f=j(V[A],(d(j(O,(d(m(O,29),7))),536870911)));
                                            local e,_,w=m(f,8),d(f,255),z[5];
                                            local h=j(w[e],203489886);
                                            w[e]=h;
                                            e,w=z[4],h+1;
                                            h=L(e,w);
                                            local q,l8;
                                            if h<128 then
                                                q,l8=h,w+1;
                                            else
                                                local A8=L(e,w+1);
                                                if A8<128 then
                                                    q,l8=(h-128)*128+A8,w+2;
                                                else
                                                    local H8=L(e,w+2);
                                                    if H8<128 then
                                                        q,l8=(h-128)*16384+(A8-128)+H8*128,w+3;
                                                    else
                                                        local J8=L(e,w+3);
                                                        q,l8=(h-128)*128+(A8-128)*16384+(H8-128)+J8%128*2097152+(J8-J8%128)*2097152,w+4;
                                                    end;
                                                end;
                                            end;
                                            h,w=_*16843009,l8+q;
                                            local A8=w-q%4;
                                            for q=l8,A8-1,4 do
                                                n(e,q,(j(x(e,q),h)));
                                            end;
                                            for h=A8,w-1,1 do
                                                K(e,h,(j(L(e,h),_)));
                                            end;
                                            V[A]=230;
                                            r[A]=72;
                                        end;
                                    else
                                        if c<27 then
                                            i+=1;
                                            U[i]=E[A];
                                            A+=1;
                                            f=U[i-V[A]];
                                            i+=1;
                                            U[i]=f;
                                        else
                                            if c==28 then
                                                i+=1;
                                                U[i]=j(V[A],(d(j(A,r[A],108),127)));
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]+f;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if c>=11 then
                                if c>=17 then
                                    if c>=20 then
                                        if c>=21 then
                                            if c==22 then
                                                A,i=if U[i]then j(V[A],(d(r[A],127)))else A,i-1;
                                            else
                                                i+=1;
                                                U[i]={};
                                            end;
                                        else
                                            U[i]=#U[i];
                                        end;
                                    else
                                        if c>=18 then
                                            if c==19 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i][f];
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=d(U[i],f);
                                            end;
                                        else
                                            U[j(V[A],(d(j(r[A],61),127)))]=U[i];
                                            i=i-1;
                                        end;
                                    end;
                                else
                                    local e=A;
                                    if c>=14 then
                                        if c<15 then
                                            i+=1;
                                            U[i]=V;
                                        else
                                            if c~=16 then
                                                f,k=j(V[e],(d(j(120,r[e],e),127))),U[i];
                                                i-=1;
                                                g=U[i-k];
                                                W(U,i-k+1,i,f+1,g);
                                                i=i-k;
                                            else
                                                i+=1;
                                                U[i]=C;
                                            end;
                                        end;
                                    else
                                        if c>=12 then
                                            i=if c==13 then i-j(V[e],(d(t,127)))else i-1;
                                        else
                                            t=U[i];
                                            i-=1;
                                            A=j(V[e],(d(r[e],127)))+1;
                                            break;
                                        end;
                                    end;
                                    A=e;
                                end;
                            else
                                if c<5 then
                                    if c<2 then
                                        if c==1 then
                                            i+=1;
                                            U[i]=U[j(V[A],(d(j(26,A),127)))];
                                        else
                                            i+=1;
                                            U[i]=V[A];
                                        end;
                                    else
                                        if c<3 then
                                            A=j(V[A],(d(r[A],127)));
                                        else
                                            if c~=4 then
                                                D=U[i];
                                                i=i-1;
                                            else
                                                i+=1;
                                                U[i]=nil;
                                            end;
                                        end;
                                    end;
                                else
                                    if c<8 then
                                        if c<6 then
                                            local e,_=U[i];
                                            repeat
                                                local w=e%4294967296;
                                                if w~=w then
                                                    _=0;
                                                    break;
                                                end;
                                                _=w-w%1;
                                            until true;
                                            U[i]=_;
                                        else
                                            if c==7 then
                                                f=i-1;
                                                k=U[f];
                                                U[f]=U[i];
                                                U[i]=k;
                                            else
                                                U[i]=P(U[i]);
                                            end;
                                        end;
                                    else
                                        if c<9 then
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=2;
                                            g[k]=f;
                                        else
                                            if c~=10 then
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(D,(d(m(D,29),7))),536870911))),V[A+2];
                                                for e=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=72;
                                                A=A+2;
                                            else
                                                f,k=V[A],j(O,d(m(O,14),262143),(d(m(O,28),15)));
                                                g=f<16384 and 7 or(f<2097152 and 14 or 21);
                                                a,v=d(f,G(1,g)-1),m(f,g);
                                                V[A]=j(a,103,(d(k,127)));
                                                r[A]=j(v,45,(d(m(k,7),127)));
                                                A=A-1;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if c<71 then
                            if c>=59 then
                                if c>=65 then
                                    if c<68 then
                                        if c<66 then
                                            for e=1,j(V[A],(d(j(r[A],A,103),127))),1 do
                                                U[i+e]=nil;
                                            end;
                                            i=i+j(V[A],(d(j(r[A],A,103),127)));
                                        else
                                            if c~=67 then
                                                f,k=j(V[A],52),U[i];
                                                i-=1;
                                                g,a=i-f,U[i];
                                                v=a.n;
                                                X=f-1+v;
                                                a.n=X;
                                                W(a,1,v,f,a);
                                                W(U,g+1,i-1,1,a);
                                                U[g]=R(U[g](B(a,1,a.n)));
                                                i=g;
                                            else
                                                f,k=I[j(V[A],(d(j(r[A],12),127)))],U[i];
                                                i-=1;
                                                f[4][f[6]]=k;
                                            end;
                                        end;
                                    else
                                        if c>=69 then
                                            if c==70 then
                                                i+=1;
                                                U[i]=F[E[A]];
                                            else
                                                f=U[i-V[A]];
                                                i+=1;
                                                U[i]=f;
                                                A+=1;
                                                f=U[i-V[A]];
                                                i+=1;
                                                U[i]=f;
                                            end;
                                        else
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=3;
                                            g[k]=f;
                                        end;
                                    end;
                                else
                                    if c<62 then
                                        if c<60 then
                                            f=I[j(V[A],(d(r[A],127)))];
                                            i+=1;
                                            U[i]=f[4][f[6]];
                                        else
                                            if c~=61 then
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(C,(d(m(C,29),7))),536870911))),V[A+2];
                                                for e=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=72;
                                                A=A+2;
                                            else
                                                f=U[i];
                                                A,i=f,i-1;
                                            end;
                                        end;
                                    else
                                        if c<63 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]^f;
                                        else
                                            if c~=64 then
                                                f,k=j(V[A],(d(j(91,A),127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                U[g]=R(U[g](B(U,g+1,i)));
                                                i=g;
                                            else
                                                f,k,g=i-1,i-2,U[i];
                                                a,v=U[f],U[k];
                                                U[i]=a;
                                                U[f]=v;
                                                U[k]=g;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if c>=53 then
                                    if c<56 then
                                        if c>=54 then
                                            if c==55 then
                                                local e;
                                                local _,w=U[i],E[A];
                                                local h=w[-1];
                                                if h then
                                                    local q=#h/3;
                                                    if q>0 then
                                                        e={};
                                                        local l8,A8=Z,b;
                                                        for H8=1,q,1 do
                                                            local q=(H8-1)*3;
                                                            local J8,r8=h[q+1],h[q+3];
                                                            if J8==3 then
                                                                l8=l8 or{};
                                                                local y8=l8[r8];
                                                                if y8 then
                                                                 else
                                                                    y8={[6]=r8,[4]=U};
                                                                    l8[r8]=y8;
                                                                end;
                                                                e[H8]=y8;
                                                            else
                                                                if J8==1 then
                                                                    e[H8]=U[r8];
                                                                else
                                                                    if J8==0 then
                                                                        e[H8]=I[r8];
                                                                    else
                                                                        if J8==2 then
                                                                            A8=A8 or{};
                                                                            local J8=A8[r8];
                                                                            if J8 then
                                                                             else
                                                                                J8={[5]=h[q+2],[6]=r8,[4]=U};
                                                                                A8[r8]=J8;
                                                                            end;
                                                                            e[H8]=J8;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Z,b=l8,A8;
                                                    else
                                                    end;
                                                else
                                                end;
                                                h=w[0];
                                                w[h]=e;
                                                local e=_(B(w,1,w[-2]));
                                                w[h]=nil;
                                                U[i]=e;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]/f;
                                            end;
                                        else
                                            f=U[i];
                                            A,i=f,i-1;
                                        end;
                                    else
                                        if c>=57 then
                                            if c~=58 then
                                                f=j(V[A],(d(j(t,r[A]),127)));
                                                k={n=f};
                                                W(U,i-f+1,i,1,k);
                                                i=i-f+1;
                                                U[i]=k;
                                            else
                                                i+=1;
                                                U[i]=D;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            local e,_=d(U[i],4294967295),d(f,4294967295);
                                            local w,h,q,l8=d(e,65535),m(e,16),d(_,65535),m(_,16);
                                            e=d(w*q+G(d(w*l8+h*q,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                _=e%4294967296;
                                                if _~=_ then
                                                    q=0;
                                                    break;
                                                end;
                                                q=_-_%1;
                                            until true;
                                            U[i]=q;
                                        end;
                                    end;
                                else
                                    if c>=50 then
                                        if c>=51 then
                                            if c~=52 then
                                                i+=1;
                                                U[i]=U[V[A]];
                                                A+=1;
                                                i+=1;
                                                U[i]=E[A];
                                            else
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(O,(d(m(O,29),7))),536870911))),V[A+2];
                                                for e=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=72;
                                                A=A+2;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=o(U[i],f);
                                        end;
                                    else
                                        if c>=48 then
                                            if c~=49 then
                                                C=U[i];
                                                i=i-1;
                                            else
                                                i+=1;
                                                U[i]=E[A];
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]*f;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if c<83 then
                                if c<77 then
                                    if c>=74 then
                                        if c<75 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=j(U[i],f);
                                        else
                                            if c==76 then
                                                i+=1;
                                                U[i]=I[j(V[A],25)];
                                            else
                                                f,k,g=V[A]+1,V[A+1],V[A+2];
                                                for e=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=72;
                                                A=A+2;
                                            end;
                                        end;
                                    else
                                        if c>=72 then
                                            if c~=73 then
                                             else
                                                f,k=j(V[A],89),U[i];
                                                i-=1;
                                                g=i-f;
                                                a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                                W(a,1,k,g,U);
                                            end;
                                        else
                                            f={...};
                                            W(f,1,j(V[A],(d(r[A],127))),1,U);
                                        end;
                                    end;
                                else
                                    if c>=80 then
                                        if c<81 then
                                            f=U[i-j(V[A],(d(j(18,r[A],t),127)))];
                                            i+=1;
                                            U[i]=f;
                                        else
                                            if c~=82 then
                                                f=U[i];
                                                i+=1;
                                                U[i]=f;
                                            else
                                                f=j(V[A],33);
                                                k=i-f+1;
                                                W(U,k,i,H+1,U);
                                                i=H+f;
                                            end;
                                        end;
                                    else
                                        if c>=78 then
                                            if c==79 then
                                                A=if U[i]then j(V[A],(d(j(t,22,r[A]),127)))else A;
                                            else
                                                f=j(V[A],(d(j(C,(d(m(C,29),7))),536870911)));
                                                local e,_,w=m(f,8),d(f,255),z[5];
                                                local h=j(w[e],203489886);
                                                w[e]=h;
                                                w,e=z[4],h+1;
                                                h=L(w,e);
                                                local q,l8;
                                                if h<128 then
                                                    q,l8=h,e+1;
                                                else
                                                    local A8=L(w,e+1);
                                                    if A8<128 then
                                                        q,l8=(h-128)*128+A8,e+2;
                                                    else
                                                        local H8=L(w,e+2);
                                                        if H8<128 then
                                                            q,l8=(h-128)*16384+(A8-128)+H8*128,e+3;
                                                        else
                                                            local J8=L(w,e+3);
                                                            q,l8=(h-128)*128+(A8-128)*16384+(H8-128)+J8%128*2097152+(J8-J8%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                h,e=_*16843009,l8+q;
                                                local A8=e-q%4;
                                                for q=l8,A8-1,4 do
                                                    n(w,q,(j(x(w,q),h)));
                                                end;
                                                for h=A8,e-1,1 do
                                                    K(w,h,(j(L(w,h),_)));
                                                end;
                                                V[A]=9;
                                                r[A]=72;
                                            end;
                                        else
                                            U[i-j(V[A],(d(j(A,r[A],95),127)))]=U[i];
                                            i=i-1;
                                        end;
                                    end;
                                end;
                            else
                                if c<89 then
                                    if c<86 then
                                        if c>=84 then
                                            if c~=85 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]==f;
                                            else
                                                f,i=U[i],H+1;
                                                U[H+1]=f;
                                            end;
                                        else
                                            if U[i]then
                                                i=i-1;
                                            else
                                                A=j(V[A],(d(j(r[A],t),127)));
                                            end;
                                        end;
                                    else
                                        if c>=87 then
                                            if c~=88 then
                                                i+=1;
                                                U[i]=O;
                                            else
                                                if U[i]then
                                                 else
                                                    i-=1;
                                                    A=j(V[A],(d(j(31,r[A]),127)));
                                                end;
                                            end;
                                        else
                                            O=U[i];
                                            i=i-1;
                                        end;
                                    end;
                                else
                                    if c>=92 then
                                        if c<93 then
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i=i-1;
                                        else
                                            if c==94 then
                                                i+=1;
                                                U[i]=r;
                                            else
                                                f=U[i];
                                                i+=1;
                                                U[i]=f;
                                                A+=1;
                                                i+=1;
                                                U[i]=E[A];
                                            end;
                                        end;
                                    else
                                        if c<90 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]<f;
                                        else
                                            if c~=91 then
                                                f,k=U[i],U[i-1];
                                                U[i-1]=k[f];
                                                U[i]=k;
                                            else
                                                f,k=V[A],j(O,d(m(O,14),262143),(d(m(O,28),15)));
                                                g=f<2097152 and 7 or 14;
                                                a,v=m(f,g),d(f,G(1,g)-1);
                                                r[A]=j(a,58,(d(m(k,7),127)));
                                                V[A]=j(v,97,(d(k,127)));
                                                A=A-1;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    A=A+1;
                end;
            else
                D,O,C,i,A,t=Y,u,N,H,J,p;
            end;
            if t==159 then
                while true do
                    local J=r[A];
                    if J>=46 then
                        if J>=69 then
                            if J>=80 then
                                if J<86 then
                                    if J<83 then
                                        if J>=81 then
                                            if J~=82 then
                                                f=i-j(V[A],(d(j(t,r[A]),127)));
                                                k=U[f];
                                                U[f]=U[i];
                                                U[i]=k;
                                            else
                                                f,k=I[j(V[A],(d(t,127)))],U[i];
                                                i-=1;
                                                f[4][f[6]]=k;
                                            end;
                                        else
                                            if Z then
                                                local p=j(V[A],(d(j(38,A),127)));
                                                local c=Z[p];
                                                if c then
                                                    c[4]=c;
                                                    c[5]=U[p];
                                                    c[6]=5;
                                                    Z[p]=nil;
                                                end;
                                            end;
                                        end;
                                    else
                                        if J>=84 then
                                            if J~=85 then
                                                i+=1;
                                                U[i]={};
                                            else
                                                f=j(V[A],(d(A,127)));
                                                k=i-f+1;
                                                W(U,k,i,H+1,U);
                                                i=H+f;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]==f;
                                        end;
                                    end;
                                else
                                    local p=k;
                                    if J<89 then
                                        if J<87 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]~=f;
                                        else
                                            local c=f;
                                            if J==88 then
                                                if Z then
                                                    for e in S,Z,nil do
                                                        local _=Z[e];
                                                        if _ then
                                                            _[4]=_;
                                                            _[5]=U[e];
                                                            _[6]=5;
                                                            Z[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if b then
                                                    for e,_ in S,b,nil do
                                                        local Y=_[5];
                                                        if b then
                                                            _=b[e];
                                                            if _ then
                                                                local N,u=e+Y-1,T(Y);
                                                                W(U,e,N,1,u);
                                                                _[4]=u;
                                                                _[6]=1;
                                                                b[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                f=j(V[A],(d(j(81,t,r[A]),127)));
                                                if f==0 then
                                                    return;
                                                end;
                                                return B(U,i-f+1,i);
                                            else
                                                i+=1;
                                                U[i]=I[j(V[A],(d(j(r[A],A),127)))];
                                            end;
                                            f=c;
                                        end;
                                    else
                                        if J<90 then
                                            D=U[i];
                                            i=i-1;
                                        else
                                            if J==91 then
                                                i+=1;
                                                U[i]=r;
                                            else
                                                i-=j(V[A],(d(r[A],127)));
                                            end;
                                        end;
                                    end;
                                    k=p;
                                end;
                            else
                                if J>=74 then
                                    if J<77 then
                                        if J>=75 then
                                            if J~=76 then
                                                f,k=j(V[A],(d(j(A,r[A]),127))),U[i];
                                                i-=1;
                                                g,a=i-f,U[i];
                                                v=a.n;
                                                X=f-1+v;
                                                a.n=X;
                                                W(a,1,v,f,a);
                                                W(U,g+1,i-1,1,a);
                                                Q,i=R(U[g](B(a,1,a.n))),g+k-1;
                                                W(Q,1,k,g,U);
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]^f;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]%f;
                                        end;
                                    else
                                        if J>=78 then
                                            if J~=79 then
                                                f,k,g,a,v=U[i],U[i-1],U[i-2],U[i-3],M(s);
                                                v(l,a,g,k);
                                                k,g=nil,nil;
                                                local p=v;
                                                v=i-3;
                                                U[v]=p;
                                                U[v+1]=g;
                                                U[v+2]=k;
                                                U[v+3]=f;
                                                U[v+4]=j(V[A],58);
                                                i,a=v+4,p;
                                            else
                                                for p=1,j(V[A],(d(j(r[A],t,A),127))),1 do
                                                    U[i+p]=nil;
                                                end;
                                                i=i+j(V[A],(d(j(r[A],t,A),127)));
                                            end;
                                        else
                                            i+=1;
                                            U[i]=U;
                                        end;
                                    end;
                                else
                                    if J<71 then
                                        if J==70 then
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=3;
                                            g[k]=f;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i][f];
                                        end;
                                    else
                                        if J>=72 then
                                            if J~=73 then
                                                if U[i]then
                                                 else
                                                    i-=1;
                                                    A=j(V[A],(d(j(r[A],t),127)));
                                                end;
                                            else
                                                f,k,g,a,v=U[i-4],U[i-3],U[i-2],U[i-1],U[i];
                                                local p,c=f();
                                                if p then
                                                    U[i-2]=g;
                                                    if v~=0 then
                                                        for e=1,a,1 do
                                                            U[v+e-1]=c[e];
                                                        end;
                                                    else
                                                        W(c,1,a,i+1,U);
                                                        i+=a;
                                                    end;
                                                    A=j(V[A],(d(t,127)));
                                                else
                                                    i=i-5;
                                                end;
                                                X,Q=p,c;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=V[A];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J>=57 then
                                if J>=63 then
                                    if J<66 then
                                        if J>=64 then
                                            if J==65 then
                                                U[i]=#U[i];
                                            else
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(O,(d(m(O,29),7))),536870911))),V[A+2];
                                                for p=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=19;
                                                A=A+2;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=C;
                                        end;
                                    else
                                        if J<67 then
                                            i+=1;
                                            U[i]=nil;
                                        else
                                            if J==68 then
                                                f=I[j(V[A],(d(j(r[A],t,A),127)))];
                                                i+=1;
                                                U[i]=f[4][f[6]];
                                            else
                                                i+=1;
                                                U[i]=V;
                                            end;
                                        end;
                                    end;
                                else
                                    if J>=60 then
                                        if J>=61 then
                                            if J==62 then
                                                f=U[i];
                                                i+=1;
                                                U[i]=f;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]/f;
                                            end;
                                        else
                                            O=U[i];
                                            i=i-1;
                                        end;
                                    else
                                        if J<58 then
                                            f=U[i];
                                            A,i=f,i-1;
                                        else
                                            if J~=59 then
                                                A=if U[i]then A else j(V[A],(d(j(r[A],12,t),127)));
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]..f;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J>=51 then
                                    if J<54 then
                                        if J<52 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>=f;
                                        else
                                            if J==53 then
                                                i+=1;
                                                U[i]=j(V[A],(d(j(t,40),127)));
                                            else
                                                A=if U[i]then j(V[A],(d(r[A],127)))else A;
                                            end;
                                        end;
                                    else
                                        if J>=55 then
                                            if J==56 then
                                                A,i=if U[i]then j(V[A],(d(j(r[A],83,t),127)))else A,i-1;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=j(U[i],f);
                                            end;
                                        else
                                            f=U[i-V[A]];
                                            i+=1;
                                            U[i]=f;
                                            A+=1;
                                            f=U[i-V[A]];
                                            i+=1;
                                            U[i]=f;
                                            A+=1;
                                            f=U[i-V[A]];
                                            i+=1;
                                            U[i]=f;
                                        end;
                                    end;
                                else
                                    if J>=48 then
                                        if J<49 then
                                            f,k,g=V[A]+1,j(V[A+1],(d(j(C,(d(m(C,29),7))),536870911))),V[A+2];
                                            for p=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                V[f]=j(V[f],(d(m(k,0),127)));
                                                r[f]=j(r[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            r[A]=19;
                                            A=A+2;
                                        else
                                            if J~=50 then
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(D,(d(m(D,29),7))),536870911))),V[A+2];
                                                for p=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=19;
                                                A=A+2;
                                            else
                                                A,i=if U[i]then A else j(V[A],(d(r[A],127))),i-1;
                                            end;
                                        end;
                                    else
                                        if J~=47 then
                                            f=j(V[A],(d(j(C,(d(m(C,29),7))),536870911)));
                                            local p,c,e=m(f,8),d(f,255),z[5];
                                            local _=j(e[p],203489886);
                                            e[p]=_;
                                            e,p=z[4],_+1;
                                            _=L(e,p);
                                            local Y,N;
                                            if _<128 then
                                                Y,N=_,p+1;
                                            else
                                                local u=L(e,p+1);
                                                if u<128 then
                                                    Y,N=(_-128)*128+u,p+2;
                                                else
                                                    local w=L(e,p+2);
                                                    if w<128 then
                                                        Y,N=(_-128)*16384+(u-128)+w*128,p+3;
                                                    else
                                                        local h=L(e,p+3);
                                                        Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            _,p=c*16843009,N+Y;
                                            local u=p-Y%4;
                                            for Y=N,u-1,4 do
                                                n(e,Y,(j(x(e,Y),_)));
                                            end;
                                            for _=u,p-1,1 do
                                                K(e,_,(j(L(e,_),c)));
                                            end;
                                            V[A]=130;
                                            r[A]=19;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]-f;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if J<23 then
                            if J<11 then
                                if J<5 then
                                    if J<2 then
                                        if J~=1 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]*f;
                                        else
                                            U[i-j(V[A],(d(j(A,t),127)))]=U[i];
                                            i=i-1;
                                        end;
                                    else
                                        if J>=3 then
                                            if J==4 then
                                                local p;
                                                local c,e=U[i],E[A];
                                                local _=e[-1];
                                                if _ then
                                                    local Y=#_/3;
                                                    if Y>0 then
                                                        p={};
                                                        local N,u=Z,b;
                                                        for w=1,Y,1 do
                                                            local Y=(w-1)*3;
                                                            local h,q=_[Y+1],_[Y+3];
                                                            if h==3 then
                                                                N=N or{};
                                                                local l8=N[q];
                                                                if l8 then
                                                                 else
                                                                    l8={[6]=q,[4]=U};
                                                                    N[q]=l8;
                                                                end;
                                                                p[w]=l8;
                                                            else
                                                                if h==1 then
                                                                    p[w]=U[q];
                                                                else
                                                                    if h==0 then
                                                                        p[w]=I[q];
                                                                    else
                                                                        if h==2 then
                                                                            u=u or{};
                                                                            local h=u[q];
                                                                            if h then
                                                                             else
                                                                                h={[5]=_[Y+2],[6]=q,[4]=U};
                                                                                u[q]=h;
                                                                            end;
                                                                            p[w]=h;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Z,b=N,u;
                                                    else
                                                    end;
                                                else
                                                end;
                                                _=e[0];
                                                e[_]=p;
                                                local p=c(B(e,1,e[-2]));
                                                e[_]=nil;
                                                U[i]=p;
                                            else
                                                if U[i]then
                                                    i-=1;
                                                    A=j(V[A],(d(j(21,t),127)));
                                                else
                                                end;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=D;
                                        end;
                                    end;
                                else
                                    if J<8 then
                                        if J>=6 then
                                            if J~=7 then
                                                i+=1;
                                                U[i]=l[j(V[A],(d(j(t,68),127)))];
                                            else
                                                f=j(V[A],(d(j(D,(d(m(D,29),7))),536870911)));
                                                local p,c,e=m(f,8),d(f,255),z[5];
                                                local _=j(e[p],203489886);
                                                e[p]=_;
                                                p,e=z[4],_+1;
                                                _=L(p,e);
                                                local Y,N;
                                                if _<128 then
                                                    Y,N=_,e+1;
                                                else
                                                    local u=L(p,e+1);
                                                    if u<128 then
                                                        Y,N=(_-128)*128+u,e+2;
                                                    else
                                                        local w=L(p,e+2);
                                                        if w<128 then
                                                            Y,N=(_-128)*16384+(u-128)+w*128,e+3;
                                                        else
                                                            local h=L(p,e+3);
                                                            Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                e,_=c*16843009,N+Y;
                                                local u=_-Y%4;
                                                for Y=N,u-1,4 do
                                                    n(p,Y,(j(x(p,Y),e)));
                                                end;
                                                for e=u,_-1,1 do
                                                    K(p,e,(j(L(p,e),c)));
                                                end;
                                                V[A]=144;
                                                r[A]=19;
                                            end;
                                        else
                                            f,k=j(V[A],48),U[i];
                                            i-=1;
                                            g=i-f;
                                            U[g]=R(U[g](B(U,g+1,i)));
                                            i=g;
                                        end;
                                    else
                                        if J>=9 then
                                            if J~=10 then
                                                f=U[i-V[A]];
                                                i+=1;
                                                U[i]=f;
                                                A+=1;
                                                f=U[i-V[A]];
                                                i+=1;
                                                U[i]=f;
                                            else
                                                U[j(V[A],(d(A,127)))]=U[i];
                                                i=i-1;
                                            end;
                                        else
                                            f=U[i];
                                            A,i=f,i-1;
                                        end;
                                    end;
                                end;
                            else
                                if J<17 then
                                    if J<14 then
                                        if J>=12 then
                                            if J==13 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=d(U[i],f);
                                            else
                                                f=U[i-j(V[A],(d(t,127)))];
                                                i+=1;
                                                U[i]=f;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=z;
                                        end;
                                    else
                                        if J>=15 then
                                            if J~=16 then
                                                local p,c=U[i];
                                                repeat
                                                    local e=p%4294967296;
                                                    if e~=e then
                                                        c=0;
                                                        break;
                                                    end;
                                                    c=e-e%1;
                                                until true;
                                                U[i]=c;
                                            else
                                                f=j(V[A],(d(j(O,(d(m(O,29),7))),536870911)));
                                                local p,c,e=m(f,8),d(f,255),z[5];
                                                local _=j(e[p],203489886);
                                                e[p]=_;
                                                p,e=z[4],_+1;
                                                _=L(p,e);
                                                local Y,N;
                                                if _<128 then
                                                    Y,N=_,e+1;
                                                else
                                                    local u=L(p,e+1);
                                                    if u<128 then
                                                        Y,N=(_-128)*128+u,e+2;
                                                    else
                                                        local w=L(p,e+2);
                                                        if w<128 then
                                                            Y,N=(_-128)*16384+(u-128)+w*128,e+3;
                                                        else
                                                            local h=L(p,e+3);
                                                            Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                _,e=c*16843009,N+Y;
                                                local u=e-Y%4;
                                                for Y=N,u-1,4 do
                                                    n(p,Y,(j(x(p,Y),_)));
                                                end;
                                                for _=u,e-1,1 do
                                                    K(p,_,(j(L(p,_),c)));
                                                end;
                                                V[A]=151;
                                                r[A]=19;
                                            end;
                                        else
                                            f,k=V[A],j(O,d(m(O,14),262143),(d(m(O,28),15)));
                                            g=f<2097152 and 7 or 14;
                                            a,v=m(f,g),d(f,G(1,g)-1);
                                            V[A]=j(v,35,(d(k,127)));
                                            r[A]=j(a,0,(d(m(k,7),127)));
                                            A=A-1;
                                        end;
                                    end;
                                else
                                    if J>=20 then
                                        if J>=21 then
                                            if J~=22 then
                                                f,k=j(V[A],(d(j(r[A],t,120),127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                                W(a,1,k,g,U);
                                            else
                                                U[i]=P(U[i]);
                                            end;
                                        else
                                            f,i=U[i],H+1;
                                            U[H+1]=f;
                                        end;
                                    else
                                        if J<18 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=o(U[i],f);
                                        else
                                            if J==19 then
                                             else
                                                f,k,g=V[A]+1,V[A+1],V[A+2];
                                                for p=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=19;
                                                A=A+2;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J<34 then
                                if J<28 then
                                    if J>=25 then
                                        if J<26 then
                                            i+=1;
                                            U[i]=nil;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            i+=1;
                                            U[i]=nil;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i=i-1;
                                        else
                                            if J~=27 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<f;
                                            else
                                                f,k=j(V[A],(d(j(t,A,102),127))),U[i];
                                                i-=1;
                                                g=U[i-k];
                                                W(U,i-k+1,i,f+1,g);
                                                i=i-k;
                                            end;
                                        end;
                                    else
                                        if J==24 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]//f;
                                        else
                                            i+=1;
                                            U[i]=E[A];
                                        end;
                                    end;
                                else
                                    if J>=31 then
                                        if J>=32 then
                                            if J~=33 then
                                                f,k,g=U[i],U[i-1],U[i-2];
                                                i-=2;
                                                g[k]=f;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]+f;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=O;
                                        end;
                                    else
                                        if J<29 then
                                            f=V[A];
                                            local p,c,e=m(f,8),d(f,255),z[5];
                                            local _=j(e[p],203489886);
                                            e[p]=_;
                                            e,p=z[4],_+1;
                                            _=L(e,p);
                                            local Y,N;
                                            if _<128 then
                                                Y,N=_,p+1;
                                            else
                                                local u=L(e,p+1);
                                                if u<128 then
                                                    Y,N=(_-128)*128+u,p+2;
                                                else
                                                    local w=L(e,p+2);
                                                    if w<128 then
                                                        Y,N=(_-128)*16384+(u-128)+w*128,p+3;
                                                    else
                                                        local h=L(e,p+3);
                                                        Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            _,p=c*16843009,N+Y;
                                            local u=p-Y%4;
                                            for Y=N,u-1,4 do
                                                n(e,Y,(j(x(e,Y),_)));
                                            end;
                                            for _=u,p-1,1 do
                                                K(e,_,(j(L(e,_),c)));
                                            end;
                                            V[A]=33;
                                            r[A]=19;
                                        else
                                            if J==30 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                i+=1;
                                                U[i]=F[E[A]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J>=40 then
                                    if J<43 then
                                        if J>=41 then
                                            if J==42 then
                                                f=i-1;
                                                k=U[f];
                                                U[f]=U[i];
                                                U[i]=k;
                                            else
                                                i=i-1;
                                            end;
                                        else
                                            U[i]=not U[i];
                                        end;
                                    else
                                        local p=i;
                                        if J>=44 then
                                            if J==45 then
                                                A=j(V[A],(d(t,127)));
                                            else
                                                t,i=U[p],p-1;
                                                A=j(V[A],26)+1;
                                                break;
                                            end;
                                        else
                                            f,k=j(O,d(m(O,14),262143),(d(m(O,28),15))),V[A];
                                            g=k<16384 and 7 or(k<2097152 and 14 or 21);
                                            a,v=d(k,G(1,g)-1),m(k,g);
                                            V[A]=j(a,40,(d(f,127)));
                                            r[A]=j(v,121,(d(m(f,7),127)));
                                            A=A-1;
                                        end;
                                        i=p;
                                    end;
                                else
                                    if J<37 then
                                        if J>=35 then
                                            if J==36 then
                                                i+=1;
                                                U[i]=U[j(V[A],(d(j(r[A],84),127)))];
                                            else
                                                f,k=U[i],U[i-1];
                                                U[i-1]=k[f];
                                                U[i]=k;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>f;
                                        end;
                                    else
                                        if J>=38 then
                                            if J~=39 then
                                                f=U[i];
                                                i-=1;
                                                local J,p=d(U[i],4294967295),d(f,4294967295);
                                                local c,e,_,Y=d(J,65535),m(J,16),d(p,65535),m(p,16);
                                                p=d(c*_+G(d(c*Y+e*_,65535),16),4294967295);
                                                Y=nil;
                                                repeat
                                                    J=p%4294967296;
                                                    if J~=J then
                                                        Y=0;
                                                        break;
                                                    end;
                                                    Y=J-J%1;
                                                until true;
                                                U[i]=Y;
                                            else
                                                if U[i]then
                                                    i=i-1;
                                                else
                                                    A=j(V[A],(d(r[A],127)));
                                                end;
                                            end;
                                        else
                                            C=U[i];
                                            i=i-1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    A=A+1;
                end;
            else
            end;
            if t==50 then
                while true do
                    local J=V[A];
                    if J>=44 then
                        if J<66 then
                            if J>=55 then
                                if J>=60 then
                                    if J>=63 then
                                        if J<64 then
                                            f,k=j(r[A],(d(j(93,A),127))),U[i];
                                            i-=1;
                                            g=i-f;
                                            a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                            W(a,1,k,g,U);
                                        else
                                            if J~=65 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]-f;
                                            else
                                                f=j(r[A],(d(j(D,(d(m(D,29),7))),536870911)));
                                                local p,c,e=m(f,8),d(f,255),z[5];
                                                local _=j(e[p],203489886);
                                                e[p]=_;
                                                p,e=z[4],_+1;
                                                _=L(p,e);
                                                local Y,N;
                                                if _<128 then
                                                    Y,N=_,e+1;
                                                else
                                                    local u=L(p,e+1);
                                                    if u<128 then
                                                        Y,N=(_-128)*128+u,e+2;
                                                    else
                                                        local w=L(p,e+2);
                                                        if w<128 then
                                                            Y,N=(_-128)*16384+(u-128)+w*128,e+3;
                                                        else
                                                            local h=L(p,e+3);
                                                            Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                e,_=c*16843009,N+Y;
                                                local u=_-Y%4;
                                                for Y=N,u-1,4 do
                                                    n(p,Y,(j(x(p,Y),e)));
                                                end;
                                                for e=u,_-1,1 do
                                                    K(p,e,(j(L(p,e),c)));
                                                end;
                                                r[A]=208;
                                                V[A]=73;
                                            end;
                                        end;
                                    else
                                        if J>=61 then
                                            if J==62 then
                                                i+=1;
                                                U[i]=C;
                                            else
                                                for p=1,j(r[A],(d(j(V[A],t,A),127))),1 do
                                                    U[i+p]=nil;
                                                end;
                                                i+=j(r[A],(d(j(V[A],t,A),127)));
                                            end;
                                        else
                                            f=r[A];
                                            local p,c,e=m(f,8),d(f,255),z[5];
                                            local _=j(e[p],203489886);
                                            e[p]=_;
                                            p,e=z[4],_+1;
                                            _=L(p,e);
                                            local Y,N;
                                            if _<128 then
                                                Y,N=_,e+1;
                                            else
                                                local u=L(p,e+1);
                                                if u<128 then
                                                    Y,N=(_-128)*128+u,e+2;
                                                else
                                                    local w=L(p,e+2);
                                                    if w<128 then
                                                        Y,N=(_-128)*16384+(u-128)+w*128,e+3;
                                                    else
                                                        local h=L(p,e+3);
                                                        Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,e+4;
                                                    end;
                                                end;
                                            end;
                                            _,e=c*16843009,N+Y;
                                            local u=e-Y%4;
                                            for Y=N,u-1,4 do
                                                n(p,Y,(j(x(p,Y),_)));
                                            end;
                                            for _=u,e-1,1 do
                                                K(p,_,(j(L(p,_),c)));
                                            end;
                                            r[A]=98;
                                            V[A]=73;
                                        end;
                                    end;
                                else
                                    if J>=57 then
                                        if J>=58 then
                                            if J~=59 then
                                                if U[i]then
                                                    i-=1;
                                                    A=j(r[A],(d(j(V[A],t),127)));
                                                else
                                                end;
                                            else
                                                U[i-1]=U[j(r[A],10)+U[i]];
                                                i=i-1;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=z;
                                        end;
                                    else
                                        if J~=56 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]~=f;
                                        else
                                            f=I[j(r[A],36)];
                                            i+=1;
                                            U[i]=f[4][f[6]];
                                        end;
                                    end;
                                end;
                            else
                                if J>=49 then
                                    if J>=52 then
                                        if J>=53 then
                                            if J~=54 then
                                                A,i=if U[i]then j(r[A],(d(V[A],127)))else A,i-1;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]/f;
                                            end;
                                        else
                                            f=U[i];
                                            i+=1;
                                            U[i]=f;
                                        end;
                                    else
                                        if J>=50 then
                                            if J~=51 then
                                                i+=1;
                                                U[i]=y[A];
                                            else
                                                f,k=U[i],U[i-1];
                                                U[i-1]=k[f];
                                                U[i]=k;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>f;
                                        end;
                                    end;
                                else
                                    if J<46 then
                                        if J==45 then
                                            f=i-1;
                                            k=U[f];
                                            U[f]=U[i];
                                            U[i]=k;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=o(U[i],f);
                                        end;
                                    else
                                        if J<47 then
                                            A=j(r[A],(d(j(127,t),127)));
                                        else
                                            if J==48 then
                                                f,k,g=r[A]+1,j(r[A+1],(d(j(O,(d(m(O,29),7))),536870911))),r[A+2];
                                                for p=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    r[f]=j(r[f],(d(m(k,0),127)));
                                                    V[f]=j(V[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                V[A]=73;
                                                A=A+2;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=d(U[i],f);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J<77 then
                                if J<71 then
                                    if J<68 then
                                        if J==67 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]==f;
                                        else
                                            f=j(r[A],(d(j(O,(d(m(O,29),7))),536870911)));
                                            local p,c,e=m(f,8),d(f,255),z[5];
                                            local _=j(e[p],203489886);
                                            e[p]=_;
                                            e,p=z[4],_+1;
                                            _=L(e,p);
                                            local Y,N;
                                            if _<128 then
                                                Y,N=_,p+1;
                                            else
                                                local u=L(e,p+1);
                                                if u<128 then
                                                    Y,N=(_-128)*128+u,p+2;
                                                else
                                                    local w=L(e,p+2);
                                                    if w<128 then
                                                        Y,N=(_-128)*16384+(u-128)+w*128,p+3;
                                                    else
                                                        local h=L(e,p+3);
                                                        Y,N=(_-128)*128+(u-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            _,p=c*16843009,N+Y;
                                            local u=p-Y%4;
                                            for Y=N,u-1,4 do
                                                n(e,Y,(j(x(e,Y),_)));
                                            end;
                                            for _=u,p-1,1 do
                                                K(e,_,(j(L(e,_),c)));
                                            end;
                                            r[A]=156;
                                            V[A]=73;
                                        end;
                                    else
                                        if J>=69 then
                                            if J~=70 then
                                                i+=1;
                                                U[i]=U[j(r[A],(d(j(t,60,V[A]),127)))];
                                            else
                                                i+=1;
                                                U[i]=O;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=nil;
                                        end;
                                    end;
                                else
                                    if J<74 then
                                        if J>=72 then
                                            if J~=73 then
                                                i+=1;
                                                U[i]=F[y[A]];
                                            else
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]+f;
                                        end;
                                    else
                                        if J<75 then
                                            f,k,g=i-1,i-2,U[i];
                                            a,v=U[f],U[k];
                                            U[i]=a;
                                            U[f]=v;
                                            U[k]=g;
                                        else
                                            if J~=76 then
                                                f,k=j(C,d(m(C,14),262143),(d(m(C,28),15))),r[A];
                                                g=k<16384 and 7 or(k<2097152 and 14 or 21);
                                                a,v=m(k,g),d(k,G(1,g)-1);
                                                V[A]=j(a,115,(d(m(f,7),127)));
                                                r[A]=j(v,100,(d(f,127)));
                                                A=A-1;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]>=f;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J<83 then
                                    if J<80 then
                                        if J<78 then
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=3;
                                            g[k]=f;
                                        else
                                            if J==79 then
                                                i-=j(r[A],(d(j(28,A,t),127)));
                                            else
                                                i+=1;
                                                U[i]=r[A];
                                            end;
                                        end;
                                    else
                                        if J>=81 then
                                            if J==82 then
                                                f=i-j(r[A],(d(j(V[A],A),127)));
                                                k=U[f];
                                                U[f]=U[i];
                                                U[i]=k;
                                            else
                                                local p,c=U[i];
                                                repeat
                                                    local e=p%4294967296;
                                                    if e~=e then
                                                        c=0;
                                                        break;
                                                    end;
                                                    c=e-e%1;
                                                until true;
                                                U[i]=c;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]<f;
                                        end;
                                    end;
                                else
                                    if J<86 then
                                        if J>=84 then
                                            if J==85 then
                                                f,k=j(r[A],(d(V[A],127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                U[g]=R(U[g](B(U,g+1,i)));
                                                i=g;
                                            else
                                                i+=1;
                                                U[i]=j(r[A],(d(j(V[A],107,A),127)));
                                            end;
                                        else
                                            i+=1;
                                            U[i]=D;
                                        end;
                                    else
                                        if J>=87 then
                                            if J~=88 then
                                                if U[i]then
                                                    i=i-1;
                                                else
                                                    A=j(r[A],(d(j(V[A],21,t),127)));
                                                end;
                                            else
                                                f=j(r[A],(d(A,127)));
                                                k=i-f+1;
                                                W(U,k,i,H+1,U);
                                                i=H+f;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=l[j(r[A],(d(j(V[A],A,121),127)))];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if J<22 then
                            if J>=11 then
                                if J<16 then
                                    if J>=13 then
                                        if J<14 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]*f;
                                        else
                                            if J==15 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]%f;
                                            else
                                                f=U[i];
                                                A,i=f,i-1;
                                            end;
                                        end;
                                    else
                                        if J==12 then
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=2;
                                            g[k]=f;
                                        else
                                            f,k,g=r[A]+1,j(r[A+1],(d(j(C,(d(m(C,29),7))),536870911))),r[A+2];
                                            for p=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                r[f]=j(r[f],(d(m(k,0),127)));
                                                V[f]=j(V[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            V[A]=73;
                                            A=A+2;
                                        end;
                                    end;
                                else
                                    if J>=19 then
                                        if J<20 then
                                            A,i=if U[i]then A else j(r[A],99),i-1;
                                        else
                                            if J~=21 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                O=U[i];
                                                i=i-1;
                                            end;
                                        end;
                                    else
                                        if J<17 then
                                            if Z then
                                                for p in S,Z,nil do
                                                    local c=Z[p];
                                                    if c then
                                                        c[4]=c;
                                                        c[5]=U[p];
                                                        c[6]=5;
                                                        Z[p]=nil;
                                                    end;
                                                end;
                                            end;
                                            if b then
                                                for p,c in S,b,nil do
                                                    local e=c[5];
                                                    if b then
                                                        c=b[p];
                                                        if c then
                                                            local _,Y=p+e-1,T(e);
                                                            W(U,p,_,1,Y);
                                                            c[4]=Y;
                                                            c[6]=1;
                                                            b[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            f=j(r[A],(d(j(66,t),127)));
                                            if f==0 then
                                                return;
                                            end;
                                            return B(U,i-f+1,i);elseif J~=18 then
                                            f,k,g=r[A]+1,r[A+1],r[A+2];
                                            for p=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                r[f]=j(r[f],(d(m(k,0),127)));
                                                V[f]=j(V[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            V[A]=73;
                                            A=A+2;
                                        else
                                            f,i=U[i],H+1;
                                            U[H+1]=f;
                                        end;
                                    end;
                                end;
                            else
                                if J>=5 then
                                    if J>=8 then
                                        if J<9 then
                                            U[i]=#U[i];
                                        else
                                            if J~=10 then
                                                i+=1;
                                                U[i]={};
                                            else
                                                U[j(r[A],(d(j(A,t,78),127)))]=U[i];
                                                i-=1;
                                            end;
                                        end;
                                    else
                                        if J>=6 then
                                            if J~=7 then
                                                f,k=j(r[A],(d(j(V[A],81,t),127))),U[i];
                                                i-=1;
                                                g,a=i-f,U[i];
                                                v=a.n;
                                                X=f-1+v;
                                                a.n=X;
                                                W(a,1,v,f,a);
                                                W(U,g+1,i-1,1,a);
                                                Q,i=R(U[g](B(a,1,a.n))),g+k-1;
                                                W(Q,1,k,g,U);
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]//f;
                                            end;
                                        else
                                            f,k=j(C,d(m(C,14),262143),(d(m(C,28),15))),r[A];
                                            g=k<2097152 and 7 or 14;
                                            a,v=d(k,G(1,g)-1),m(k,g);
                                            r[A]=j(a,21,(d(f,127)));
                                            V[A]=j(v,59,(d(m(f,7),127)));
                                            A=A-1;
                                        end;
                                    end;
                                else
                                    if J>=2 then
                                        if J<3 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]..f;
                                        else
                                            if J~=4 then
                                                C=U[i];
                                                i=i-1;
                                            else
                                                local p,c=U[i];
                                                local e=y[A];
                                                local y=e[-1];
                                                if y then
                                                    local _=#y/3;
                                                    if _>0 then
                                                        c={};
                                                        local Y,N=Z,b;
                                                        for u=1,_,1 do
                                                            local _=(u-1)*3;
                                                            local w,h=y[_+1],y[_+3];
                                                            if w==3 then
                                                                Y=Y or{};
                                                                local q=Y[h];
                                                                if q then
                                                                 else
                                                                    q={[6]=h,[4]=U};
                                                                    Y[h]=q;
                                                                end;
                                                                c[u]=q;
                                                            else
                                                                if w==1 then
                                                                    c[u]=U[h];
                                                                else
                                                                    if w==0 then
                                                                        c[u]=I[h];
                                                                    else
                                                                        if w==2 then
                                                                            N=N or{};
                                                                            local w=N[h];
                                                                            if w then
                                                                             else
                                                                                w={[5]=y[_+2],[6]=h,[4]=U};
                                                                                N[h]=w;
                                                                            end;
                                                                            c[u]=w;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Z,b=Y,N;
                                                    else
                                                    end;
                                                else
                                                end;
                                                y=e[0];
                                                e[y]=c;
                                                local c=p(B(e,1,e[-2]));
                                                e[y]=nil;
                                                U[i]=c;
                                            end;
                                        end;
                                    else
                                        if J~=1 then
                                            U[i]=P(U[i]);
                                        else
                                            U[i-j(r[A],(d(j(A,t),127)))]=U[i];
                                            i-=1;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J<33 then
                                if J>=27 then
                                    if J>=30 then
                                        if J<31 then
                                            f,k=j(r[A],(d(j(A,V[A]),127))),U[i];
                                            i-=1;
                                            g=U[i-k];
                                            W(U,i-k+1,i,f+1,g);
                                            i=i-k;
                                        else
                                            if J==32 then
                                                D=U[i];
                                                i=i-1;
                                            else
                                                f,k=I[j(r[A],(d(t,127)))],U[i];
                                                i-=1;
                                                f[4][f[6]]=k;
                                            end;
                                        end;
                                    else
                                        if J>=28 then
                                            if J~=29 then
                                                f=U[i];
                                                A,i=f,i-1;
                                            else
                                                f=U[i];
                                                i-=1;
                                                for y=j(r[A],(d(j(A,t,V[A]),127))),j(r[A],(d(j(A,t,V[A]),127)))+f-1,1 do
                                                    U[y]=nil;
                                                end;
                                            end;
                                        else
                                            f,k,g,a,v=U[i],U[i-1],U[i-2],U[i-3],M(s);
                                            v(l,a,g,k);
                                            g,k=nil,nil;
                                            local y=v;
                                            v=i-3;
                                            U[v]=y;
                                            U[v+1]=g;
                                            U[v+2]=k;
                                            U[v+3]=f;
                                            U[v+4]=j(r[A],(d(V[A],127)));
                                            i,a=v+4,y;
                                        end;
                                    end;
                                else
                                    local y=A;
                                    if J>=24 then
                                        local p=i;
                                        if J<25 then
                                            U[p]=not U[p];
                                        else
                                            if J==26 then
                                                t,i=U[p],p-1;
                                                A=j(r[y],(d(j(V[y],69),127)))+1;
                                                break;
                                            else
                                                f=j(r[y],(d(j(C,(d(m(C,29),7))),536870911)));
                                                local c,e,_=m(f,8),d(f,255),z[5];
                                                local Y=j(_[c],203489886);
                                                _[c]=Y;
                                                _,c=z[4],Y+1;
                                                Y=L(_,c);
                                                local N,u;
                                                if Y<128 then
                                                    N,u=Y,c+1;
                                                else
                                                    local w=L(_,c+1);
                                                    if w<128 then
                                                        N,u=(Y-128)*128+w,c+2;
                                                    else
                                                        local h=L(_,c+2);
                                                        if h<128 then
                                                            N,u=(Y-128)*16384+(w-128)+h*128,c+3;
                                                        else
                                                            local q=L(_,c+3);
                                                            N,u=(Y-128)*128+(w-128)*16384+(h-128)+q%128*2097152+(q-q%128)*2097152,c+4;
                                                        end;
                                                    end;
                                                end;
                                                Y,c=e*16843009,u+N;
                                                local w=c-N%4;
                                                for N=u,w-1,4 do
                                                    n(_,N,(j(x(_,N),Y)));
                                                end;
                                                for Y=w,c-1,1 do
                                                    K(_,Y,(j(L(_,Y),e)));
                                                end;
                                                r[y]=175;
                                                V[y]=73;
                                            end;
                                        end;
                                        i=p;
                                    else
                                        if J~=23 then
                                            U[j(r[y],(d(t,127)))+U[i-1]]=U[i];
                                            i=i-2;
                                        else
                                            f=U[i-j(r[y],(d(V[y],127)))];
                                            i+=1;
                                            U[i]=f;
                                        end;
                                    end;
                                    A=y;
                                end;
                            else
                                if J>=38 then
                                    if J<41 then
                                        if J>=39 then
                                            if J~=40 then
                                                f=U[i];
                                                i-=1;
                                                local y,p=d(U[i],4294967295),d(f,4294967295);
                                                local c,e,_,Y=d(y,65535),m(y,16),d(p,65535),m(p,16);
                                                y=d(c*_+G(d(c*Y+e*_,65535),16),4294967295);
                                                p=nil;
                                                repeat
                                                    c=y%4294967296;
                                                    if c~=c then
                                                        p=0;
                                                        break;
                                                    end;
                                                    p=c-c%1;
                                                until true;
                                                U[i]=p;
                                            else
                                                i+=1;
                                                U[i]=r;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=j(U[i],f);
                                        end;
                                    else
                                        if J>=42 then
                                            if J~=43 then
                                                i=i-1;
                                            else
                                                f,k,g,a,v=U[i-4],U[i-3],U[i-2],U[i-1],U[i];
                                                local y,p=f();
                                                if y then
                                                    U[i-2]=g;
                                                    if v~=0 then
                                                        for c=1,a,1 do
                                                            U[v+c-1]=p[c];
                                                        end;
                                                    else
                                                        W(p,1,a,i+1,U);
                                                        i+=a;
                                                    end;
                                                    A=j(r[A],(d(j(t,V[A],26),127)));
                                                else
                                                    i=i-5;
                                                end;
                                                X,Q=y,p;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=I[j(r[A],(d(j(125,t),127)))];
                                        end;
                                    end;
                                else
                                    if J<35 then
                                        if J~=34 then
                                            i+=1;
                                            U[i]=V;
                                        else
                                            if U[i]then
                                             else
                                                i-=1;
                                                A=j(r[A],(d(j(V[A],t),127)));
                                            end;
                                        end;
                                    else
                                        if J>=36 then
                                            if J==37 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i][f];
                                            else
                                                A=if U[i]then j(r[A],(d(j(12,V[A]),127)))else A;
                                            end;
                                        else
                                            f,k,g=r[A]+1,j(r[A+1],(d(j(D,(d(m(D,29),7))),536870911))),r[A+2];
                                            for J=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                r[f]=j(r[f],(d(m(k,0),127)));
                                                V[f]=j(V[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            V[A]=73;
                                            A=A+2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    A=A+1;
                end;
            else
            end;
            if t==218 then
                while true do
                    local J=r[A];
                    if J>=44 then
                        if J>=66 then
                            if J>=77 then
                                if J<83 then
                                    if J>=80 then
                                        if J<81 then
                                            C=U[i];
                                            i=i-1;
                                        else
                                            if J==82 then
                                                i+=1;
                                                U[i]=D;
                                            else
                                                i+=1;
                                                U[i]=C;
                                            end;
                                        end;
                                    else
                                        if J>=78 then
                                            if J==79 then
                                                A,i=if U[i]then j(V[A],(d(t,127)))else A,i-1;
                                            else
                                                f,k,g=U[i],U[i-1],U[i-2];
                                                i-=3;
                                                g[k]=f;
                                            end;
                                        else
                                            U[i]=not U[i];
                                        end;
                                    end;
                                else
                                    if J<86 then
                                        local y=A;
                                        if J<84 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]..f;
                                        else
                                            if J~=85 then
                                                t=U[i];
                                                i-=1;
                                                A=j(V[y],(d(j(18,r[y]),127)))+1;
                                                break;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]>f;
                                            end;
                                        end;
                                        A=y;
                                    else
                                        if J<87 then
                                            f,k=j(C,d(m(C,14),262143),(d(m(C,28),15))),V[A];
                                            g=k<2097152 and 7 or 14;
                                            a,v=d(k,G(1,g)-1),m(k,g);
                                            V[A]=j(a,53,(d(f,127)));
                                            r[A]=j(v,112,(d(m(f,7),127)));
                                            A=A-1;
                                        else
                                            if J==88 then
                                                i+=1;
                                                U[i]=U[j(V[A],(d(j(A,100,t),127)))];
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=G(U[i],f);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J>=71 then
                                    if J>=74 then
                                        if J<75 then
                                            f,k,g=V[A]+1,j(V[A+1],(d(j(O,(d(m(O,29),7))),536870911))),V[A+2];
                                            for y=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                V[f]=j(V[f],(d(m(k,0),127)));
                                                r[f]=j(r[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            r[A]=53;
                                            A=A+2;
                                        else
                                            if J==76 then
                                                A,i=if U[i]then A else j(V[A],113),i-1;
                                            else
                                                f,k=j(V[A],(d(j(A,t,r[A]),127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                U[g]=R(U[g](B(U,g+1,i)));
                                                i=g;
                                            end;
                                        end;
                                    else
                                        if J<72 then
                                            if U[i]then
                                                i-=1;
                                                A=j(V[A],(d(t,127)));
                                            else
                                            end;
                                        else
                                            if J~=73 then
                                                f,k=j(V[A],(d(r[A],127))),U[i];
                                                i-=1;
                                                g,a=i-f,U[i];
                                                v=a.n;
                                                X=f-1+v;
                                                a.n=X;
                                                W(a,1,v,f,a);
                                                W(U,g+1,i-1,1,a);
                                                Q,i=R(U[g](B(a,1,a.n))),g+k-1;
                                                W(Q,1,k,g,U);
                                            else
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(C,(d(m(C,29),7))),536870911))),V[A+2];
                                                for y=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=53;
                                                A=A+2;
                                            end;
                                        end;
                                    end;
                                else
                                    if J<68 then
                                        if J~=67 then
                                            f=I[j(V[A],(d(j(r[A],20,t),127)))];
                                            i+=1;
                                            U[i]=f[4][f[6]];
                                        else
                                            f=i-1;
                                            k=U[f];
                                            U[f]=U[i];
                                            U[i]=k;
                                        end;
                                    else
                                        if J<69 then
                                            i+=1;
                                            U[i]=F[E[A]];
                                        else
                                            if J~=70 then
                                                U[i-j(V[A],(d(A,127)))]=U[i];
                                                i-=1;
                                            else
                                                U[i]=P(U[i]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J>=55 then
                                if J>=60 then
                                    if J<63 then
                                        if J<61 then
                                            f,k=I[j(V[A],(d(j(24,A),127)))],U[i];
                                            i-=1;
                                            f[4][f[6]]=k;
                                        else
                                            if J==62 then
                                                D=U[i];
                                                i=i-1;
                                            else
                                                if U[i]then
                                                 else
                                                    i-=1;
                                                    A=j(V[A],(d(j(49,t,r[A]),127)));
                                                end;
                                            end;
                                        end;
                                    else
                                        if J<64 then
                                            f=U[i];
                                            i-=1;
                                            local y,p=d(U[i],4294967295),d(f,4294967295);
                                            local c,e,_,Y=d(y,65535),m(y,16),d(p,65535),m(p,16);
                                            y=d(c*_+G(d(c*Y+e*_,65535),16),4294967295);
                                            Y=nil;
                                            repeat
                                                p=y%4294967296;
                                                if p~=p then
                                                    Y=0;
                                                    break;
                                                end;
                                                Y=p-p%1;
                                            until true;
                                            U[i]=Y;
                                        else
                                            if J==65 then
                                                f,k,g,a,v=U[i],U[i-1],U[i-2],U[i-3],M(s);
                                                v(l,a,g,k);
                                                g=nil;
                                                local y=v;
                                                v=i-3;
                                                U[v]=y;
                                                k=nil;
                                                U[v+1]=g;
                                                U[v+2]=k;
                                                U[v+3]=f;
                                                U[v+4]=j(V[A],(d(j(76,A),127)));
                                                i,a=v+4,y;
                                            else
                                                i+=1;
                                                U[i]=l[j(V[A],(d(j(r[A],126),127)))];
                                            end;
                                        end;
                                    end;
                                else
                                    if J<57 then
                                        if J~=56 then
                                            A=j(V[A],(d(j(t,r[A],8),127)));
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]-f;
                                        end;
                                    else
                                        if J<58 then
                                            i+=1;
                                            U[i]=nil;
                                        else
                                            if J~=59 then
                                                f=U[i];
                                                A,i=f,i-1;
                                            else
                                                f=V[A];
                                                local y,p,c=m(f,8),d(f,255),z[5];
                                                local e=j(c[y],203489886);
                                                c[y]=e;
                                                c,y=z[4],e+1;
                                                e=L(c,y);
                                                local _,Y;
                                                if e<128 then
                                                    _,Y=e,y+1;
                                                else
                                                    local N=L(c,y+1);
                                                    if N<128 then
                                                        _,Y=(e-128)*128+N,y+2;
                                                    else
                                                        local u=L(c,y+2);
                                                        if u<128 then
                                                            _,Y=(e-128)*16384+(N-128)+u*128,y+3;
                                                        else
                                                            local M=L(c,y+3);
                                                            _,Y=(e-128)*128+(N-128)*16384+(u-128)+M%128*2097152+(M-M%128)*2097152,y+4;
                                                        end;
                                                    end;
                                                end;
                                                e,y=p*16843009,Y+_;
                                                local N=y-_%4;
                                                for _=Y,N-1,4 do
                                                    n(c,_,(j(x(c,_),e)));
                                                end;
                                                for e=N,y-1,1 do
                                                    K(c,e,(j(L(c,e),p)));
                                                end;
                                                V[A]=159;
                                                r[A]=53;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J>=49 then
                                    if J>=52 then
                                        if J<53 then
                                            f=U[i];
                                            i+=1;
                                            U[i]=f;
                                        else
                                            if J~=54 then
                                             else
                                                f,k,g=V[A]+1,j(V[A+1],(d(j(D,(d(m(D,29),7))),536870911))),V[A+2];
                                                for y=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=53;
                                                A=A+2;
                                            end;
                                        end;
                                    else
                                        if J<50 then
                                            i+=1;
                                            U[i]=O;
                                        else
                                            if J==51 then
                                                f,k,g=V[A]+1,V[A+1],V[A+2];
                                                for y=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=53;
                                                A=A+2;
                                            else
                                                f,k=j(V[A],(d(j(A,r[A]),127))),U[i];
                                                i-=1;
                                                g=U[i-k];
                                                W(U,i-k+1,i,f+1,g);
                                                i=i-k;
                                            end;
                                        end;
                                    end;
                                else
                                    if J<46 then
                                        if J~=45 then
                                            f=i-j(V[A],(d(j(r[A],t,85),127)));
                                            k=U[f];
                                            U[f]=U[i];
                                            U[i]=k;
                                        else
                                            for y=1,j(V[A],(d(t,127))),1 do
                                                U[i+y]=nil;
                                            end;
                                            i=i+j(V[A],(d(t,127)));
                                        end;
                                    else
                                        if J<47 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]%f;
                                        else
                                            if J==48 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=m(U[i],f);
                                            else
                                                f=j(V[A],(d(j(A,103),127)));
                                                k=i-f+1;
                                                W(U,k,i,H+1,U);
                                                i=H+f;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if J>=22 then
                            local y=k;
                            if J>=33 then
                                if J>=38 then
                                    if J<41 then
                                        if J>=39 then
                                            if J==40 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=j(U[i],f);
                                            else
                                                i+=1;
                                                U[i]=r;
                                            end;
                                        else
                                            if Z then
                                                for p in S,Z,nil do
                                                    local c=Z[p];
                                                    if c then
                                                        c[4]=c;
                                                        c[5]=U[p];
                                                        c[6]=5;
                                                        Z[p]=nil;
                                                    end;
                                                end;
                                            end;
                                            if b then
                                                for p,c in S,b,nil do
                                                    local e=c[5];
                                                    if b then
                                                        c=b[p];
                                                        if c then
                                                            local _,Y=p+e,T(e);
                                                            W(U,p,_-1,1,Y);
                                                            c[4]=Y;
                                                            c[6]=1;
                                                            b[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            f=j(V[A],(d(A,127)));
                                            if f==0 then
                                                return;
                                            end;
                                            return B(U,i-f+1,i);
                                        end;
                                    else
                                        if J<42 then
                                            i+=1;
                                            U[i]=V;
                                        else
                                            if J~=43 then
                                                local p,c=U[i];
                                                local e=E[A];
                                                local _=e[-1];
                                                if _ then
                                                    local Y=#_/3;
                                                    if Y>0 then
                                                        c={};
                                                        local N,u=Z,b;
                                                        for M=1,Y,1 do
                                                            local Y=(M-1)*3;
                                                            local s,w=_[Y+1],_[Y+3];
                                                            if s==3 then
                                                                N=N or{};
                                                                local h=N[w];
                                                                if h then
                                                                 else
                                                                    h={[6]=w,[4]=U};
                                                                    N[w]=h;
                                                                end;
                                                                c[M]=h;
                                                            else
                                                                if s==1 then
                                                                    c[M]=U[w];
                                                                else
                                                                    if s==0 then
                                                                        c[M]=I[w];
                                                                    else
                                                                        if s==2 then
                                                                            u=u or{};
                                                                            local s=u[w];
                                                                            if s then
                                                                             else
                                                                                s={[5]=_[Y+2],[6]=w,[4]=U};
                                                                                u[w]=s;
                                                                            end;
                                                                            c[M]=s;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Z,b=N,u;
                                                    else
                                                    end;
                                                else
                                                end;
                                                _=e[0];
                                                e[_]=c;
                                                local c=p(B(e,1,e[-2]));
                                                e[_]=nil;
                                                U[i]=c;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i][f];
                                            end;
                                        end;
                                    end;
                                else
                                    if J<35 then
                                        if J~=34 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]<=f;
                                        else
                                            if U[i]then
                                                i=i-1;
                                            else
                                                A=j(V[A],(d(j(r[A],t,41),127)));
                                            end;
                                        end;
                                    else
                                        if J<36 then
                                            i+=1;
                                            U[i]={};
                                        else
                                            if J~=37 then
                                                i+=1;
                                                U[i]=nil;
                                                A+=1;
                                                U[V[A]]=U[i];
                                                i-=1;
                                                A+=1;
                                                i+=1;
                                                U[i]=nil;
                                                A+=1;
                                                U[V[A]]=U[i];
                                                i=i-1;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]~=f;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J>=27 then
                                    if J>=30 then
                                        if J<31 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]<f;
                                        else
                                            if J==32 then
                                                f=j(V[A],(d(j(D,(d(m(D,29),7))),536870911)));
                                                local p,c,e=m(f,8),d(f,255),z[5];
                                                local _=j(e[p],203489886);
                                                e[p]=_;
                                                p,e=z[4],_+1;
                                                _=L(p,e);
                                                local Y,N;
                                                if _<128 then
                                                    Y,N=_,e+1;
                                                else
                                                    local u=L(p,e+1);
                                                    if u<128 then
                                                        Y,N=(_-128)*128+u,e+2;
                                                    else
                                                        local M=L(p,e+2);
                                                        if M<128 then
                                                            Y,N=(_-128)*16384+(u-128)+M*128,e+3;
                                                        else
                                                            local s=L(p,e+3);
                                                            Y,N=(_-128)*128+(u-128)*16384+(M-128)+s%128*2097152+(s-s%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                _,e=c*16843009,N+Y;
                                                local u=e-Y%4;
                                                for Y=N,u-1,4 do
                                                    n(p,Y,(j(x(p,Y),_)));
                                                end;
                                                for _=u,e-1,1 do
                                                    K(p,_,(j(L(p,_),c)));
                                                end;
                                                V[A]=152;
                                                r[A]=53;
                                            else
                                                i=i-1;
                                            end;
                                        end;
                                    else
                                        if J>=28 then
                                            if J==29 then
                                                f=U[i-j(V[A],(d(j(25,t),127)))];
                                                i+=1;
                                                U[i]=f;
                                            else
                                                f,i=U[i],H+1;
                                                U[H+1]=f;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=E[A];
                                        end;
                                    end;
                                else
                                    if J<24 then
                                        if J==23 then
                                            f=U[i];
                                            A,i=f,i-1;
                                        else
                                            i+=1;
                                            U[i]=nil;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            i+=1;
                                            U[i]=nil;
                                        end;
                                    else
                                        if J<25 then
                                            local p,c=U[i];
                                            repeat
                                                local e=p%4294967296;
                                                if e~=e then
                                                    c=0;
                                                    break;
                                                end;
                                                c=e-e%1;
                                            until true;
                                            U[i]=c;
                                        else
                                            if J~=26 then
                                                U[j(V[A],(d(j(r[A],A,t),127)))]=U[i];
                                                i-=1;
                                            else
                                                U[i]=#U[i];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                            k=y;
                        else
                            if J<11 then
                                local y=X;
                                if J>=5 then
                                    if J<8 then
                                        if J<6 then
                                            f,k=V[A],j(C,d(m(C,14),262143),(d(m(C,28),15)));
                                            g=f<16384 and 7 or(f<2097152 and 14 or 21);
                                            a,v=m(f,g),d(f,G(1,g)-1);
                                            V[A]=j(v,1,(d(k,127)));
                                            r[A]=j(a,112,(d(m(k,7),127)));
                                            A=A-1;
                                        else
                                            if J~=7 then
                                                f,k=U[i],U[i-1];
                                                U[i-1]=k[f];
                                                U[i]=k;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]+f;
                                            end;
                                        end;
                                    else
                                        local p,c,e=g,a,v;
                                        if J>=9 then
                                            if J==10 then
                                                f=j(V[A],(d(j(O,(d(m(O,29),7))),536870911)));
                                                local _,Y,N=m(f,8),d(f,255),z[5];
                                                local u=j(N[_],203489886);
                                                N[_]=u;
                                                N,_=z[4],u+1;
                                                u=L(N,_);
                                                local M,s;
                                                if u<128 then
                                                    M,s=u,_+1;
                                                else
                                                    local w=L(N,_+1);
                                                    if w<128 then
                                                        M,s=(u-128)*128+w,_+2;
                                                    else
                                                        local h=L(N,_+2);
                                                        if h<128 then
                                                            M,s=(u-128)*16384+(w-128)+h*128,_+3;
                                                        else
                                                            local q=L(N,_+3);
                                                            M,s=(u-128)*128+(w-128)*16384+(h-128)+q%128*2097152+(q-q%128)*2097152,_+4;
                                                        end;
                                                    end;
                                                end;
                                                u,_=Y*16843009,s+M;
                                                local w=_-M%4;
                                                for M=s,w-1,4 do
                                                    n(N,M,(j(x(N,M),u)));
                                                end;
                                                for u=w,_-1,1 do
                                                    K(N,u,(j(L(N,u),Y)));
                                                end;
                                                V[A]=214;
                                                r[A]=53;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]//f;
                                            end;
                                        else
                                            if Z then
                                                for _ in S,Z,nil do
                                                    local Y=Z[_];
                                                    if Y then
                                                        Y[4]=Y;
                                                        Y[5]=U[_];
                                                        Y[6]=5;
                                                        Z[_]=nil;
                                                    end;
                                                end;
                                            end;
                                            if b then
                                                for _,Y in S,b,nil do
                                                    local N=Y[5];
                                                    if b then
                                                        Y=b[_];
                                                        if Y then
                                                            local u,M=_+N-1,T(N);
                                                            W(U,_,u,1,M);
                                                            Y[4]=M;
                                                            Y[6]=1;
                                                            b[_]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            f=j(V[A],(d(t,127)));
                                            g,a=i-f+1,U[i];
                                            v=a.n;
                                            a.n=f+v-1;
                                            W(a,1,v,f,a);
                                            W(U,g,i-1,1,a);
                                            return B(a,1,a.n);
                                        end;
                                        g,a,v=p,c,e;
                                    end;
                                else
                                    if J>=2 then
                                        if J<3 then
                                            O=U[i];
                                            i=i-1;
                                        else
                                            if J==4 then
                                                if Z then
                                                    local p=j(V[A],(d(j(r[A],27),127)));
                                                    local c=Z[p];
                                                    if c then
                                                        c[4]=c;
                                                        c[5]=U[p];
                                                        c[6]=5;
                                                        Z[p]=nil;
                                                    end;
                                                end;
                                            else
                                                i+=1;
                                                U[i]=j(V[A],(d(t,127)));
                                            end;
                                        end;
                                    else
                                        if J~=1 then
                                            i+=1;
                                            U[i]=V[A];
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>=f;
                                        end;
                                    end;
                                end;
                                X=y;
                            else
                                if J<16 then
                                    if J>=13 then
                                        if J>=14 then
                                            if J~=15 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]/f;
                                            else
                                                U[V[A]]=U[i];
                                                i-=1;
                                                A+=1;
                                                i+=1;
                                                U[i]=nil;
                                                A+=1;
                                                U[V[A]]=U[i];
                                                i=i-1;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]*f;
                                        end;
                                    else
                                        if J==12 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]==f;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=d(U[i],f);
                                        end;
                                    end;
                                else
                                    if J<19 then
                                        if J>=17 then
                                            if J~=18 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=o(U[i],f);
                                            else
                                                f,k=j(V[A],(d(j(r[A],7),127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                                W(a,1,k,g,U);
                                            end;
                                        else
                                            i+=1;
                                            U[i]=z;
                                        end;
                                    else
                                        if J>=20 then
                                            if J~=21 then
                                                i-=j(V[A],(d(j(69,t,A),127)));
                                            else
                                                i+=1;
                                                U[i]=I[j(V[A],(d(j(t,r[A]),127)))];
                                            end;
                                        else
                                            f,k,g,a,v=U[i-4],U[i-3],U[i-2],U[i-1],U[i];
                                            local J,y=f();
                                            if J then
                                                U[i-2]=g;
                                                if v~=0 then
                                                    for p=1,a,1 do
                                                        U[v+p-1]=y[p];
                                                    end;
                                                else
                                                    W(y,1,a,i+1,U);
                                                    i+=a;
                                                end;
                                                A=j(V[A],(d(j(r[A],t,90),127)));
                                            else
                                                i=i-5;
                                            end;
                                            X,Q=J,y;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    A=A+1;
                end;
            else
            end;
            if t==209 then
                while true do
                    local J=r[A];
                    if J>=41 then
                        local y,p=a,v;
                        if J<61 then
                            if J<51 then
                                if J<46 then
                                    if J<43 then
                                        if J~=42 then
                                            U[i]=#U[i];
                                        else
                                            f,k,g=U[i],U[i-1],U[i-2];
                                            i-=3;
                                            g[k]=f;
                                        end;
                                    else
                                        if J>=44 then
                                            if J~=45 then
                                                U[i-j(V[A],(d(j(A,88),127)))]=U[i];
                                                i=i-1;
                                            else
                                                if U[i]then
                                                 else
                                                    i-=1;
                                                    A=j(V[A],(d(j(t,r[A]),127)));
                                                end;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]*f;
                                        end;
                                    end;
                                else
                                    if J<48 then
                                        if J~=47 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]==f;
                                        else
                                            i+=1;
                                            U[i]=nil;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i-=1;
                                            A+=1;
                                            i+=1;
                                            U[i]=nil;
                                            A+=1;
                                            U[V[A]]=U[i];
                                            i=i-1;
                                        end;
                                    else
                                        if J>=49 then
                                            if J~=50 then
                                                local Q,X,c=U[i],E[A];
                                                local e=X[-1];
                                                if e then
                                                    local _=#e/3;
                                                    if _>0 then
                                                        c={};
                                                        local Y,N=Z,b;
                                                        for u=1,_,1 do
                                                            local _=(u-1)*3;
                                                            local M,s=e[_+1],e[_+3];
                                                            if M==3 then
                                                                Y=Y or{};
                                                                local w=Y[s];
                                                                if w then
                                                                 else
                                                                    w={[6]=s,[4]=U};
                                                                    Y[s]=w;
                                                                end;
                                                                c[u]=w;
                                                            else
                                                                if M==1 then
                                                                    c[u]=U[s];
                                                                else
                                                                    if M==0 then
                                                                        c[u]=I[s];
                                                                    else
                                                                        if M==2 then
                                                                            N=N or{};
                                                                            local M=N[s];
                                                                            if M then
                                                                             else
                                                                                M={[5]=e[_+2],[6]=s,[4]=U};
                                                                                N[s]=M;
                                                                            end;
                                                                            c[u]=M;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Z,b=Y,N;
                                                    else
                                                    end;
                                                else
                                                end;
                                                e=X[0];
                                                X[e]=c;
                                                local c=Q(B(X,1,X[-2]));
                                                X[e]=nil;
                                                U[i]=c;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]+f;
                                            end;
                                        else
                                            f,k,g=V[A]+1,j(V[A+1],(d(j(D,(d(m(D,29),7))),536870911))),V[A+2];
                                            for Q=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                V[f]=j(V[f],(d(m(k,0),127)));
                                                r[f]=j(r[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            r[A]=78;
                                            A=A+2;
                                        end;
                                    end;
                                end;
                            else
                                local Q=g;
                                if J<56 then
                                    if J<53 then
                                        if J==52 then
                                            i+=1;
                                            U[i]=E[A];
                                        else
                                            f,k=I[j(V[A],(d(j(r[A],A),127)))],U[i];
                                            i-=1;
                                            f[4][f[6]]=k;
                                        end;
                                    else
                                        if J>=54 then
                                            if J~=55 then
                                                if Z then
                                                    for X in S,Z,nil do
                                                        local c=Z[X];
                                                        if c then
                                                            c[4]=c;
                                                            c[5]=U[X];
                                                            c[6]=5;
                                                            Z[X]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if b then
                                                    for X,c in S,b,nil do
                                                        local e=c[5];
                                                        if b then
                                                            c=b[X];
                                                            if c then
                                                                local _=T(e);
                                                                W(U,X,X+e-1,1,_);
                                                                c[4]=_;
                                                                c[6]=1;
                                                                b[X]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                f=j(V[A],(d(j(r[A],t,120),127)));
                                                if f==0 then
                                                    return;
                                                end;
                                                return B(U,i-f+1,i);
                                            else
                                                f,k=U[i],U[i-1];
                                                U[i-1]=k[f];
                                                U[i]=k;
                                            end;
                                        else
                                            O=U[i];
                                            i=i-1;
                                        end;
                                    end;
                                else
                                    if J>=58 then
                                        if J>=59 then
                                            if J~=60 then
                                                f=U[i-j(V[A],104)];
                                                i+=1;
                                                U[i]=f;
                                            else
                                                A,i=if U[i]then A else j(V[A],(d(j(r[A],13,t),127))),i-1;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]>f;
                                        end;
                                    else
                                        local X=f;
                                        if J~=57 then
                                            if Z then
                                                for c in S,Z,nil do
                                                    local e=Z[c];
                                                    if e then
                                                        e[4]=e;
                                                        e[5]=U[c];
                                                        e[6]=5;
                                                        Z[c]=nil;
                                                    end;
                                                end;
                                            end;
                                            if b then
                                                for c,e in S,b,nil do
                                                    local _=e[5];
                                                    if b then
                                                        e=b[c];
                                                        if e then
                                                            local Y,N=c+_-1,T(_);
                                                            W(U,c,Y,1,N);
                                                            e[4]=N;
                                                            e[6]=1;
                                                            b[c]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            f=j(V[A],(d(j(90,t,r[A]),127)));
                                            g,a=i-f+1,U[i];
                                            v=a.n;
                                            a.n=f+v-1;
                                            W(a,1,v,f,a);
                                            W(U,g,i-1,1,a);
                                            return B(a,1,a.n);
                                        else
                                            C=U[i];
                                            i-=1;
                                        end;
                                        f=X;
                                    end;
                                end;
                                g=Q;
                            end;
                        else
                            if J<71 then
                                if J>=66 then
                                    if J<68 then
                                        if J==67 then
                                            f,k=j(V[A],(d(j(r[A],96),127))),U[i];
                                            i-=1;
                                            g=U[i-k];
                                            W(U,i-k+1,i,f+1,g);
                                            i=i-k;
                                        else
                                            i+=1;
                                            U[i]=nil;
                                        end;
                                    else
                                        local Q=i;
                                        if J<69 then
                                            t,i=U[Q],Q-1;
                                            A,a,v=j(V[A],(d(j(122,r[A]),127)))+1,y,p;
                                            break;elseif J==70 then
                                            f,k,g=V[A]+1,j(V[A+1],(d(j(O,(d(m(O,29),7))),536870911))),V[A+2];
                                            for X=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                V[f]=j(V[f],(d(m(k,0),127)));
                                                r[f]=j(r[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            r[A]=78;
                                            A=A+2;
                                        else
                                            if Z then
                                                local X=j(V[A],(d(t,127)));
                                                local c=Z[X];
                                                if c then
                                                    c[4]=c;
                                                    c[5]=U[X];
                                                    c[6]=5;
                                                    Z[X]=nil;
                                                end;
                                            end;
                                        end;
                                        i=Q;
                                    end;
                                else
                                    if J>=63 then
                                        if J>=64 then
                                            if J==65 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                U[i]=P(U[i]);
                                            end;
                                        else
                                            U[j(V[A],(d(A,127)))]=U[i];
                                            i=i-1;
                                        end;
                                    else
                                        if J~=62 then
                                            f=i-1;
                                            k=U[f];
                                            U[f]=U[i];
                                            U[i]=k;
                                        else
                                            f=i-j(V[A],(d(j(92,r[A],t),127)));
                                            k=U[f];
                                            U[f]=U[i];
                                            U[i]=k;
                                        end;
                                    end;
                                end;
                            else
                                if J>=76 then
                                    if J>=79 then
                                        if J<80 then
                                            i+=1;
                                            U[i]=z;
                                        else
                                            if J~=81 then
                                                A=j(V[A],(d(j(t,96,r[A]),127)));
                                            else
                                                if U[i]then
                                                    i=i-1;
                                                else
                                                    A=j(V[A],(d(j(t,r[A],47),127)));
                                                end;
                                            end;
                                        end;
                                    else
                                        if J>=77 then
                                            if J==78 then
                                             else
                                                f=U[i];
                                                i+=1;
                                                U[i]=f;
                                            end;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]%f;
                                        end;
                                    end;
                                else
                                    if J<73 then
                                        if J~=72 then
                                            local Q,X=U[i];
                                            repeat
                                                local c=Q%4294967296;
                                                if c~=c then
                                                    X=0;
                                                    break;
                                                end;
                                                X=c-c%1;
                                            until true;
                                            U[i]=X;
                                        else
                                            f=j(V[A],(d(j(A,29),127)));
                                            k=i-f+1;
                                            W(U,k,i,H+1,U);
                                            i=H+f;
                                        end;
                                    else
                                        if J>=74 then
                                            if J==75 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=j(U[i],f);
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i][f];
                                            end;
                                        else
                                            f=I[j(V[A],(d(j(r[A],54),127)))];
                                            i+=1;
                                            U[i]=f[4][f[6]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        a,v=y,p;
                    else
                        if J<20 then
                            if J<10 then
                                if J>=5 then
                                    if J<7 then
                                        if J==6 then
                                            i+=1;
                                            U[i]=r;
                                        else
                                            f,i=U[i],H+1;
                                            U[H+1]=f;
                                        end;
                                    else
                                        if J<8 then
                                            f,k=j(D,d(m(D,14),262143),(d(m(D,28),15))),V[A];
                                            g=k<16384 and 7 or(k<2097152 and 14 or 21);
                                            a,v=m(k,g),d(k,G(1,g)-1);
                                            V[A]=j(v,127,(d(f,127)));
                                            r[A]=j(a,33,(d(m(f,7),127)));
                                            A=A-1;
                                        else
                                            if J~=9 then
                                                i+=1;
                                                U[i]=j(V[A],(d(j(64,A,t),127)));
                                            else
                                                f=V[A];
                                                local H,y,p=m(f,8),d(f,255),z[5];
                                                local Q=j(p[H],203489886);
                                                p[H]=Q;
                                                H,p=z[4],Q+1;
                                                Q=L(H,p);
                                                local X,c;
                                                if Q<128 then
                                                    X,c=Q,p+1;
                                                else
                                                    local e=L(H,p+1);
                                                    if e<128 then
                                                        X,c=(Q-128)*128+e,p+2;
                                                    else
                                                        local _=L(H,p+2);
                                                        if _<128 then
                                                            X,c=(Q-128)*16384+(e-128)+_*128,p+3;
                                                        else
                                                            local Y=L(H,p+3);
                                                            X,c=(Q-128)*128+(e-128)*16384+(_-128)+Y%128*2097152+(Y-Y%128)*2097152,p+4;
                                                        end;
                                                    end;
                                                end;
                                                p,Q=y*16843009,c+X;
                                                local e=Q-X%4;
                                                for X=c,e-1,4 do
                                                    n(H,X,(j(x(H,X),p)));
                                                end;
                                                for p=e,Q-1,1 do
                                                    K(H,p,(j(L(H,p),y)));
                                                end;
                                                V[A]=140;
                                                r[A]=78;
                                            end;
                                        end;
                                    end;
                                else
                                    if J<2 then
                                        if J~=1 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]<f;
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]~=f;
                                        end;
                                    else
                                        if J<3 then
                                            A,i=if U[i]then j(V[A],(d(j(r[A],65,t),127)))else A,i-1;
                                        else
                                            if J~=4 then
                                                i+=1;
                                                U[i]=D;
                                            else
                                                f,k,g=V[A]+1,V[A+1],V[A+2];
                                                for H=1,g,1 do
                                                    k=d(j(k,(G(k,13))),536870911);
                                                    k=j(k,(m(k,13)));
                                                    k=d(j(k,(G(k,14))),536870911);
                                                    V[f]=j(V[f],(d(m(k,0),127)));
                                                    r[f]=j(r[f],(d(m(k,7),127)));
                                                    f=f+1;
                                                end;
                                                r[A]=78;
                                                A=A+2;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if J<15 then
                                    if J>=12 then
                                        if J<13 then
                                            D=U[i];
                                            i=i-1;
                                        else
                                            if J~=14 then
                                                i+=1;
                                                U[i]=E[A];
                                                A+=1;
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]>=f;
                                            end;
                                        end;
                                    else
                                        if J==11 then
                                            i+=1;
                                            U[i]=O;
                                        else
                                            i+=1;
                                            U[i]=V;
                                        end;
                                    end;
                                else
                                    if J<17 then
                                        if J==16 then
                                            f=U[i];
                                            A,i=f,i-1;
                                        else
                                            f,k,g=i-1,i-2,U[i];
                                            a,v=U[f],U[k];
                                            U[i]=a;
                                            U[f]=v;
                                            U[k]=g;
                                        end;
                                    else
                                        if J>=18 then
                                            if J~=19 then
                                                f=U[i];
                                                i-=1;
                                                U[i]=o(U[i],f);
                                            else
                                                f,k=j(D,d(m(D,14),262143),(d(m(D,28),15))),V[A];
                                                g=k<2097152 and 7 or 14;
                                                a,v=d(k,G(1,g)-1),m(k,g);
                                                V[A]=j(a,23,(d(f,127)));
                                                r[A]=j(v,110,(d(m(f,7),127)));
                                                A=A-1;
                                            end;
                                        else
                                            f,k=j(V[A],(d(t,127))),U[i];
                                            i-=1;
                                            g=i-f;
                                            a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                            W(a,1,k,g,U);
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if J<30 then
                                if J<25 then
                                    if J<22 then
                                        if J==21 then
                                            f=U[i];
                                            i-=1;
                                            U[i]=d(U[i],f);
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=m(U[i],f);
                                        end;
                                    else
                                        if J<23 then
                                            U[i]=-U[i];
                                        else
                                            if J==24 then
                                                f,k=j(V[A],(d(j(r[A],A),127))),U[i];
                                                i-=1;
                                                g=i-f;
                                                U[g]=R(U[g](B(U,g+1,i)));
                                                i=g;
                                            else
                                                i+=1;
                                                U[i]=I[j(V[A],(d(j(40,A),127)))];
                                            end;
                                        end;
                                    end;
                                else
                                    if J>=27 then
                                        if J>=28 then
                                            if J~=29 then
                                                U[i]=not U[i];
                                            else
                                                f=U[i];
                                                i+=1;
                                                U[i]=f;
                                                A+=1;
                                                i+=1;
                                                U[i]=E[A];
                                                A+=1;
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]<=f;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=F[E[A]];
                                        end;
                                    else
                                        if J==26 then
                                            for H=1,j(V[A],(d(j(r[A],t),127))),1 do
                                                U[i+H]=nil;
                                            end;
                                            i=i+j(V[A],(d(j(r[A],t),127)));
                                        else
                                            f=U[i];
                                            i-=1;
                                            U[i]=U[i]-f;
                                        end;
                                    end;
                                end;
                            else
                                if J>=35 then
                                    if J<38 then
                                        if J>=36 then
                                            if J==37 then
                                                i+=1;
                                                U[i]=U[j(V[A],(d(j(A,r[A],t),127)))];
                                            else
                                                f=U[i];
                                                i-=1;
                                                U[i]=U[i]//f;
                                            end;
                                        else
                                            if U[i]then
                                                i-=1;
                                                A=j(V[A],(d(j(t,11),127)));
                                            else
                                            end;
                                        end;
                                    else
                                        if J>=39 then
                                            if J==40 then
                                                i+=1;
                                                U[i]=l[j(V[A],(d(A,127)))];
                                            else
                                                f=U[i];
                                                i-=1;
                                                local l,H=d(U[i],4294967295),d(f,4294967295);
                                                local y,p,Q,X=d(l,65535),m(l,16),d(H,65535),m(H,16);
                                                l=d(y*Q+G(d(y*X+p*Q,65535),16),4294967295);
                                                H=nil;
                                                repeat
                                                    p=l%4294967296;
                                                    if p~=p then
                                                        H=0;
                                                        break;
                                                    end;
                                                    H=p-p%1;
                                                until true;
                                                U[i]=H;
                                            end;
                                        else
                                            i+=1;
                                            U[i]=V[A];
                                        end;
                                    end;
                                else
                                    if J<32 then
                                        if J~=31 then
                                            f,k,g=V[A]+1,j(V[A+1],(d(j(C,(d(m(C,29),7))),536870911))),V[A+2];
                                            for l=1,g,1 do
                                                k=d(j(k,(G(k,13))),536870911);
                                                k=j(k,(m(k,13)));
                                                k=d(j(k,(G(k,14))),536870911);
                                                V[f]=j(V[f],(d(m(k,0),127)));
                                                r[f]=j(r[f],(d(m(k,7),127)));
                                                f=f+1;
                                            end;
                                            r[A]=78;
                                            A=A+2;
                                        else
                                            i=i-j(V[A],(d(j(121,A),127)));
                                        end;
                                    else
                                        if J>=33 then
                                            if J~=34 then
                                                i-=1;
                                            else
                                                i+=1;
                                                U[i]={};
                                            end;
                                        else
                                            i+=1;
                                            U[i]=C;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    A=A+1;
                end;
            else
            end;
            if t==131 then
                while true do
                    local l,H=r[A];
                    if l<14 then
                        if l<7 then
                            if l<3 then
                                if l>=1 then
                                    if l==2 then
                                        i+=1;
                                        U[i]=r;
                                    else
                                        A=j(V[A],(d(j(t,63),127)));
                                    end;
                                else
                                    f=U[i];
                                    A,i=f,i-1;
                                end;
                            else
                                if l<5 then
                                    if l~=4 then
                                        for J=1,j(V[A],(d(j(t,r[A],94),127))),1 do
                                            U[i+J]=nil;
                                        end;
                                        i+=j(V[A],(d(j(t,r[A],94),127)));
                                    else
                                        U[j(V[A],(d(j(A,r[A],t),127)))]=U[i];
                                        i-=1;
                                    end;
                                else
                                    if l~=6 then
                                        i+=1;
                                        U[i]=I[j(V[A],(d(j(A,r[A],123),127)))];
                                    else
                                        i+=1;
                                        U[i]=z;
                                    end;
                                end;
                            end;
                        else
                            if l<10 then
                                if l>=8 then
                                    if l~=9 then
                                        f=U[i];
                                        i-=1;
                                        U[i]=j(U[i],f);
                                    else
                                        f,k=I[j(V[A],(d(j(A,55),127)))],U[i];
                                        i-=1;
                                        f[4][f[6]]=k;
                                    end;
                                else
                                    f=U[i-j(V[A],(d(A,127)))];
                                    i+=1;
                                    U[i]=f;
                                end;
                            else
                                if l>=12 then
                                    if l~=13 then
                                        f,k,g=V[A]+1,V[A+1],V[A+2];
                                        for J=1,g,1 do
                                            k=d(j(k,(G(k,13))),536870911);
                                            k=j(k,(m(k,13)));
                                            k=d(j(k,(G(k,14))),536870911);
                                            V[f]=j(V[f],(d(m(k,0),127)));
                                            r[f]=j(r[f],(d(m(k,7),127)));
                                            f=f+1;
                                        end;
                                        r[A]=13;
                                        A=A+2;
                                    else
                                    end;
                                else
                                    H=f;
                                    local J=k;
                                    if l~=11 then
                                        if Z then
                                            for y in S,Z,nil do
                                                local p=Z[y];
                                                if p then
                                                    p[4]=p;
                                                    p[5]=U[y];
                                                    p[6]=5;
                                                    Z[y]=nil;
                                                end;
                                            end;
                                        end;
                                        if b then
                                            for y,p in S,b,nil do
                                                local z=p[5];
                                                if b then
                                                    p=b[y];
                                                    if p then
                                                        local Q,X=y+z-1,T(z);
                                                        W(U,y,Q,1,X);
                                                        p[4]=X;
                                                        p[6]=1;
                                                        b[y]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        f=j(V[A],(d(t,127)));
                                        if f==0 then
                                            return;
                                        end;
                                        return B(U,i-f+1,i);
                                    else
                                        i+=1;
                                        U[i]=nil;
                                    end;
                                    f,k=H,J;
                                end;
                            end;
                        end;
                    else
                        if l<21 then
                            if l>=17 then
                                if l<19 then
                                    if l==18 then
                                        i+=1;
                                        U[i]=U[j(V[A],(d(j(t,r[A]),127)))];
                                    else
                                        f=U[i];
                                        i-=1;
                                        U[i]=U[i]+f;
                                    end;
                                else
                                    if l~=20 then
                                        i+=1;
                                        U[i]=E[A];
                                    else
                                        i+=1;
                                        U[i]=V;
                                    end;
                                end;
                            else
                                if l>=15 then
                                    if l==16 then
                                        f,k=j(V[A],116),U[i];
                                        i-=1;
                                        g=i-f;
                                        a,i=R(U[g](B(U,g+1,i))),g+k-1;
                                        W(a,1,k,g,U);
                                    else
                                        f=U[i];
                                        i-=1;
                                        local J,y=d(U[i],4294967295),d(f,4294967295);
                                        local p,z,Q,X=d(J,65535),m(J,16),d(y,65535),m(y,16);
                                        J=d(p*Q+G(d(p*X+z*Q,65535),16),4294967295);
                                        p=nil;
                                        repeat
                                            Q=J%4294967296;
                                            if Q~=Q then
                                                p=0;
                                                break;
                                            end;
                                            p=Q-Q%1;
                                        until true;
                                        U[i]=p;
                                    end;
                                else
                                    f,k=j(O,d(m(O,14),262143),(d(m(O,28),15))),V[A];
                                    g=k<16384 and 7 or(k<2097152 and 14 or 21);
                                    a,v=d(k,G(1,g)-1),m(k,g);
                                    r[A]=j(v,77,(d(m(f,7),127)));
                                    V[A]=j(a,78,(d(f,127)));
                                    A=A-1;
                                end;
                            end;
                        else
                            H=f;
                            local J,y,p=g,a,v;
                            if l<25 then
                                if l<23 then
                                    if l==22 then
                                        U[i]=P(U[i]);
                                    else
                                        i-=1;
                                    end;
                                else
                                    if l==24 then
                                        i+=1;
                                        U[i]=V[A];
                                    else
                                        local z;
                                        local Q,k=U[i],E[A];
                                        local E=k[-1];
                                        if E then
                                            local X=#E/3;
                                            if X>0 then
                                                z={};
                                                local D,O=Z,b;
                                                for C=1,X,1 do
                                                    local X=(C-1)*3;
                                                    local c,e=E[X+1],E[X+3];
                                                    if c==3 then
                                                        D=D or{};
                                                        local _=D[e];
                                                        if _ then
                                                         else
                                                            _={[6]=e,[4]=U};
                                                            D[e]=_;
                                                        end;
                                                        z[C]=_;
                                                    else
                                                        if c==1 then
                                                            z[C]=U[e];
                                                        else
                                                            if c==0 then
                                                                z[C]=I[e];
                                                            else
                                                                if c==2 then
                                                                    O=O or{};
                                                                    local c=O[e];
                                                                    if c then
                                                                     else
                                                                        c={[5]=E[X+2],[6]=e,[4]=U};
                                                                        O[e]=c;
                                                                    end;
                                                                    z[C]=c;
                                                                else
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                Z,b=D,O;
                                            else
                                            end;
                                        else
                                        end;
                                        E=k[0];
                                        k[E]=z;
                                        local z=Q(B(k,1,k[-2]));
                                        k[E]=nil;
                                        U[i]=z;
                                    end;
                                end;
                            else
                                if l>=27 then
                                    if l~=28 then
                                        i-=j(V[A],(d(j(30,A),127)));
                                    else
                                        if Z then
                                            for z in S,Z,nil do
                                                local E=Z[z];
                                                if E then
                                                    E[4]=E;
                                                    E[5]=U[z];
                                                    E[6]=5;
                                                    Z[z]=nil;
                                                end;
                                            end;
                                        end;
                                        if b then
                                            for z,E in S,b,nil do
                                                local Q=E[5];
                                                if b then
                                                    E=b[z];
                                                    if E then
                                                        local Z,k=z+Q,T(Q);
                                                        W(U,z,Z-1,1,k);
                                                        E[4]=k;
                                                        E[6]=1;
                                                        b[z]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        f=j(V[A],(d(j(t,52),127)));
                                        g,a=i-f+1,U[i];
                                        v=a.n;
                                        a.n=f+v-1;
                                        W(a,1,v,f,a);
                                        W(U,g,i-1,1,a);
                                        return B(a,1,a.n);
                                    end;
                                else
                                    if l==26 then
                                        local l,z=U[i];
                                        repeat
                                            local E=l%4294967296;
                                            if E~=E then
                                                z=0;
                                                break;
                                            end;
                                            z=E-E%1;
                                        until true;
                                        U[i]=z;
                                    else
                                        i+=1;
                                        U[i]=j(V[A],(d(j(r[A],A,t),127)));
                                    end;
                                end;
                            end;
                            f,g,a,v=H,J,y,p;
                        end;
                    end;
                    A=A+1;
                end;
            end;
        end;
    end;
end,[72]=coroutine.status,[75]=function(l,l,l)
    return function(l,A)
        local A=l[1];
        local H=l[2];
        return function()
            local l=1;
            while true do
                if l<=0 then
                    return;
                else
                    A[4][A[6]](H[4][H[6]]);
                    l=0;
                end;
            end;
        end;
    end;
end,[123]=UDim.new,[23]=buffer.fill,[78]=buffer.readu16,[34]=setfenv,Sd=function(l,A,H,J,r,y,p,z,V)
    if A<=0 then
        return 2;elseif A<=1 then
        local A=l[45](r,3+y);
        local r,E,Q,Z=(V-128)*128,16384*(J-128),z-128,A%128*2097152;
        local J=2097152*(A-A%128)+(r+Q)+(Z+E);
        return 1,19,y+4,J;
    else
        local A=l[45](p,H+1);
        return 1,128>A and 6 or 8,y,A;
    end;
end,[117]=getfenv,Gx=function(l,A,H,J,r,y,p,z)
    if r<=105 then
        local V=1+H;
        local E,Q,Q=l[45](A,V),V+1,H+2;
        V=l[45](A,Q);
        return 128>V and 71 or 99,J,E,Q,V;elseif r<=106 then
        local A,r=l[118](z),1+0;
        local l=1-r;
        return 109,{z+0,l,nil,J,r},y,A,z;
    else
        return p>229 and 169 or 86,J,y,H,z;
    end;
end,l=function(l,l,A)
    return l(2853071185,nil,A,655916620);
end,Mx=function(l,A,H,J,r,y,p,z,V,E,Q)
    if z<=117 then
        local Z=l[45](r,3+J);
        local f,k,b,X,v=(y-128)*128,16384*(Q-128),H-128,2097152*(Z%128),Z%128;
        local H=(Z-v)*2097152;
        v=X+(f+(b+k)+H);
        return 67,4+J,v,r;elseif z<=118 then
        local H=l.P;
        if 0>=r then
            return 39,J,y,H;
        else
            return 10,J,y,r;
        end;
    else
        r[E+2]=A;
        r[E+1]=p;
        r[E+3]=V;
        return 13,J,y,r;
    end;
end,o=function(l,A,H,J,r,y,p,z,V,E)
    if z<=151 then
        if z<=150 then
            local Q=l[45](r,1+V);
            return Q>=128 and 174 or 114,V,Q,H,J;
        else
            local Q=l[45](r,E+2);
            return Q<128 and 108 or 28,V,p,Q,J;
        end;elseif z<=152 then
        local z=l[45](r,3+V);
        local E,Q,Z,f,k=128*(J-128),16384*(y-128),A-128,z%128*2097152,z%128;
        local A=(z-k)*2097152;
        k=E+(Q+Z)+(A+f);
        return 49,4+V,p,H,k;
    else
        local A=l[45](r,1+V);
        return 128<=A and 84 or 68,V,p,H,A;
    end;
end,ud=function(l,A,H,J,r,y,p,z,V,E,Q)
    if H<=20 then
        if H<=19 then
            local Z,f=l[45](A,Q),1+Q;
            l[23](p,E+z,Z,J);
            return 0,r,z,J;
        else
            return 4,r,(z-128)*128+J,J;
        end;elseif H<=21 then
        local H=l[45](A,1+Q);
        return H>=128 and 24 or 20,r,z,H;
    else
        local H,Q=l[86],l[107](p,y+E);
        H(A,y,(l[0](l.UE[r],V,Q)));
        return 5,l.bE[r],z,J;
    end;
end,Q=function(l,A,H,J,r,y,p,z,V,E)
    if E<=143 then
        if E<=142 then
            local Q=(y-128)*128+A;
            return 146,z+2,J,V,Q,p;
        else
            local A=r+128*(p-128);
            return 58,2+z,J,V,y,A;
        end;elseif E<=144 then
        local A=l[45](H,z+2);
        return 128>A and 54 or 136,z,A,V,y,p;
    else
        local A=l[45](H,z);
        return 128<=A and 246 or 25,z,J,A,y,p;
    end;
end,yd=function(l,A,H,J,r,y,p,z)
    if p<=57 then
        local V=l[45](y,r);
        return V>=128 and 68 or 24,V,y,z;elseif p<=58 then
        return 229~=J and 31 or 23,A,y,z;
    else
        local J=l[45](y,2+H);
        if J<128 then
            return 125,A,J,z;
        else
            return 88,A,y,J;
        end;
    end;
end,_d=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if r<=236 then
        if r<=235 then
            local f=l[45](Q,V+1);
            return 128>f and 142 or 97,J,y,Z,f,E;
        else
            local V=l[45](Q,2+z);
            return 128>V and 242 or 26,J,y,Z,V,E;
        end;elseif r<=237 then
        local r=y-42184;
        local z,V,Q=l[118](r),l[118](r),1+0;
        return 83,{Q,nil,J,1-Q,r+0},z,V,p,E;
    else
        local l,r=(E-128)*16384,A-128;
        return 8,J,y,Z,p,l+H*128+r;
    end;
end,[121]=table.concat,yx=function(l,A,H,...)
    local J=l[36](...);
    l[93](J,1,J.n,H+1,A);
end,S=function(l,A,H,J,r,y,p,z,V,E,Q)
    if E<=66 then
        if E<=65 then
            local Z=l[45](V,H);
            if 128>Z then
                return 13,J,Z,H,y,r;
            else
                return 63,J,V,H,y,Z;
            end;
        else
            A[z]=p;
            return 36,J,V,H,y,r;
        end;elseif E<=67 then
        return 170,J[5],V,H,y,r;
    else
        local l=Q+128*(y-128);
        return 7,J,V,H+2,l,r;
    end;
end,bE={},I=function(l,A,H,J,r,y,p,z,V)
    if y<=62 then
        local E,Q,Z=l[107](V,r),r+4,1+0;
        return 121,{H,Z,nil,1-Z,E+0},V,Q,1,{},z;elseif y<=63 then
        local y=l[45](V,p+1);
        if 128<=y then
            return 16,H,V,p,J,r,y;
        else
            return 37,H,y,p,J,r,z;
        end;
    else
        return 98,H[4],V,p,A,J,z;
    end;
end,V=function(l,A,H,J,r,y,p,z,V,E,Q)
    if z<=1 then
        if z<=0 then
            local Z=l[45](y,3+p);
            local f,k,b,X=128*(E-128),(H-128)*16384,r-128,2097152*(Z%128);
            return 101,2097152*(Z-Z%128)+(b+f+k)+X,4+p,V,A;
        else
            V[p]=J-J%1;
            return 55,y,p,V,A;
        end;elseif z<=2 then
        local H=l[45](y,Q);
        return H>=128 and 51 or 231,y,p,H,A;
    else
        local A=l[45](y,1+p);
        return A<128 and 59 or 133,y,p,V,A;
    end;
end,Z=function(l,A,H,J,r,y,p,z)
    if z<=98 then
        if z<=97 then
            local V=l[45](A,2+y);
            return V<128 and 127 or 245,H,J,p,V;
        else
            return 148,1+H,J,p,r;
        end;elseif z<=99 then
        local z=l[45](A,y);
        return 128<=z and 173 or 197,H,z,p,r;
    else
        local p=l[45](A,2+y);
        return p<128 and 116 or 258,H,J,p,r;
    end;
end,Ix=function(l,A,H,J,r,y,p,z,V,E)
    if E<=153 then
        local Q,Z,f=H[2],H[5],H[1];
        local k,b=Q+Z,Z<=0;
        Q,Z=k>=f,k<=f;
        f=b and Q or not b and Z;
        H[2]=k;
        if f then
            return 148,p,J,z,A,V,k;
        else
            return 136,p,J,z,A,V,y;
        end;elseif E<=154 then
        local H,E,Q,Z=J+1,(z+10)%256,168430090,0;
        local f,k,b=l[86],l.cE,l[107](r,H+Z);
        f(k,Z,(l[0](Q,l.UE[E],b)));
        return 96,p,H,Q,l.bE[E],4,y;
    else
        return 85,p+1,J,z,A,V,y;
    end;
end,[93]=table.move,v=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k,b,X,v,a,g,U)
    if Q<=101 then
        local Q={};
        Z[-2]=a;
        U[-2]=k;
        g[-2]=V;
        v[-2]=A;
        Z[-1]=Q;
        U[-1]=Q;
        g[-1]=Q;
        v[-1]=Q;
        l[19](Z,f);
        l[19](U,f);
        l[19](g,f);
        l[19](v,f);
        return 208,E,l[y](l,z,A,g,b,X,nil,p,nil,Z,k,a,v,J,U,V),H;
    else
        local A=l[45](r,1+f);
        return 128>A and 143 or 111,f,p,A;
    end;
end,Ud=function(l,l,A,H,J,r,y,p,z,V,E,Q)
    if A<=167 then
        if A<=166 then
            return 259,J,Q+1,z,E;
        else
            local Z,f=(E-128)*16384,V-128;
            local V=128*l+Z+f;
            return 49,J+3,Q,z,V;
        end;elseif A<=168 then
        local l=y+(z-128)*128;
        return 230,J,Q+2,l,E;
    else
        p[H]=r;
        return 24,J,Q,z,E;
    end;
end,[36]=table.pack,[115]=pcall,Nx=function(l,A,H,J,r,y,p,z,V,E)
    if J<=28 then
        if J<=27 then
            local Q,Z=r-11060,l[45](z,H);
            return Z<128 and 8 or 5,E,z,H,Q,Z,V;
        else
            return 6,E[4],z,H,r,A,V;
        end;elseif J<=29 then
        local Q=l[111](p);
        l[10](Q,0,z,H,p);
        local Z=H+p;
        y[r]=Q;
        l[106]=Z;
        return 33,E,l:PE(y,A,158)(957703735,nil,l.c,1770606256),H,r,A,V;elseif J<=30 then
        local J=l[45](z,H+1);
        return 128>J and 20 or 12,E,z,H,r,A,J;
    else
        local l=1+0;
        return 11,{nil,l,0-l,E,255+0},49,33,r,A,V;
    end;
end,[10408]=Vector2.new,tE=function(l,A)
    local H={[2]=A};
    local A,J=l:Zd(H);
    if A==1 then
        return J;
    end;
end,[88]=coroutine.resume,[24]=bit32.bnot,[70]=function(l,l)
    return function(l)
        return function(l,A,H)
            local J,r,y,p=1,l,A,H;
            while true do
                if J<=0 then
                    return;
                else
                    A,l=game:GetService("StarterGui"),{Title=r,Text=y};
                    l.Duration=p or 5;
                    A:SetCore("SendNotification",l);
                    J=0;
                end;
            end;
        end;
    end;
end,Px=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if f<=96 then
        l[86](l.cE,V,(l[0](p,l[107](r,V+z),l.UE[Q])));
        local k,k=l.bE[Q],l.cE;
        local b,X=l[107](k,H),l[107](k,4);
        if 0==X then
            return 123,H,b,V;
        else
            return 173,b,X,V;
        end;elseif f<=97 then
        A(E,V,(Z(p,J,y)));
        local A,J=l.bE[Q],8;
        l[86](l.cE,J,(l[0](p,l[107](r,z+J),l.UE[A])));
        local J,J=l.bE[A],l.cE;
        local A,y,p=l[21](J,H),l[21](J,4),l[21](J,8);
        return 123,H,l[14125](A,y,p),V;
    else
        local A=l[45](r,H+2);
        return A<128 and 6 or 34,H,z,A;
    end;
end,p=function(l,A,H,J,r,y,p)
    if J<=103 then
        local J,z=(p-128)*16384,H-128;
        local V=128*y+z+J;
        return 2,3+A,V,H;
    else
        local J=l[45](r,3);
        local l,r,z,V,E=(p-128)*128,16384*(H-128),y-128,J%128*2097152,(J-J%128)*2097152;
        return 232,A,r+(z+(l+V+E)),4;
    end;
end,Yd=function(l,A,H,J,r,y,p,z,V,E,Q)
    if H<=9 then
        local Z=(y-128)*16384;
        local f=A-128+(E*128+Z);
        return 130,Q,J,r+3,V,f;elseif H<=10 then
        local A,H=l[118](3*V),1+0;
        local E=1-H;
        return 13,{H,V+0,nil,Q,E},J,r,A,y;
    else
        local A=l[45](V,3+J);
        local l,H,E,Z,f=128*(r-128),(p-128)*16384,z-128,A%128*2097152,A%128;
        local r=(A-f)*2097152;
        A=E+l+r+(Z+H);
        return 2,Q,J+4,A,V,y;
    end;
end,[120]=buffer.fromstring,wx=function(l,A,H,J,r,y,p,z,V)
    if J<=129 then
        local E=l[45](A,2+H);
        return 128>E and 95 or 54,p,r,E,V;elseif J<=130 then
        return 119,p,r,y,1+V;
    else
        local A,H=p[5],l[45](z,r);
        return H<128 and 192 or 101,A,H,y,V;
    end;
end,Y=function(l,A,H,J,r,y,p,z,V,E)
    if A<=107 then
        local A=l[45](r,3+V);
        local l,r,Q,Z,f=128*(z-128),16384*(E-128),p-128,A%128*2097152,A%128;
        local p=2097152*(A-f);
        A=l+(Q+Z)+(r+p);
        return 154,V+4,J,A;
    else
        local l=(J-128)*16384;
        local A=y-128+(128*H+l);
        return 158,3+V,A,z;
    end;
end,[59]=select,Ox=function(l,A,H,J,r,y,p)
    if J<=111 then
        return y<=247 and 29 or 158,r,p;elseif J<=112 then
        local J,y,y=1+r,0,(49*((p+205)%256)+33)%256;
        l[52](l.cE,0,(l[0](205,y,(l[45](H,0+J)))));
        return 123,l[45](l.cE,A),p;
    else
        local l=(p-128)*128+A;
        return 57,2+r,l;
    end;
end,[47]=function(l,A,H,J,r,y,p,p,p,p,z,V,E,Q,Z,f,k)
    local k,b,X,v,a,g,U,i,t,D,O,C,c,e,_=l[118],l[0],l[45],l[86],l[107],l[52],l[62],l[95],l[5],l[9],l.ox,l[36],l[4],l[93],l[24];
    return function(Y,N,u,u)
        local u,I,T,j,d,m,L,n,x,K,W,R,B,P,G=k,b,X,v,a,g,U,i,t,D,O,C,c,e,_;
        return function(...)
            local k,b,X,v,a,g,U,i,t,D,O,C;
            local c=u(r);
            local r,e,_;
            if A==152 then
                e,_=y,Y;
                while true do
                    local u=H[e];
                    if u<24 then
                        if u<12 then
                            if u>=6 then
                                if u>=9 then
                                    if u>=10 then
                                        if u==11 then
                                            local F,o,S=V[e],f[e],Q[5];
                                            local M=I(S[F],203489886);
                                            S[F]=M;
                                            F,S=Q[4],M+1;
                                            M=T(F,S);
                                            local s,w;
                                            if M<128 then
                                                s,w=M,S+1;
                                            else
                                                local h=T(F,S+1);
                                                if h<128 then
                                                    s,w=(M-128)*128+h,S+2;
                                                else
                                                    local q=T(F,S+2);
                                                    if q<128 then
                                                        s,w=(M-128)*16384+(h-128)+q*128,S+3;
                                                    else
                                                        local l8=T(F,S+3);
                                                        s,w=(M-128)*128+(h-128)*16384+(q-128)+l8%128*2097152+(l8-l8%128)*2097152,S+4;
                                                    end;
                                                end;
                                            end;
                                            S,M=o*16843009,w+s;
                                            local h=M-s%4;
                                            for s=w,h-1,4 do
                                                j(F,s,(I(d(F,s),S)));
                                            end;
                                            for S=h,M-1,1 do
                                                m(F,S,(I(T(F,S),o)));
                                            end;
                                            V[e]=89;
                                            f[e]=88;
                                            z[e]=4;
                                            H[e]=47;
                                        else
                                            O,D=z[e],f[e]+1;
                                            for F=1,V[e],1 do
                                                O=n(I(O,(L(O,13))),536870911);
                                                O=I(O,(x(O,13)));
                                                O=n(I(O,(L(O,14))),536870911);
                                                z[D]=I(z[D],(n(x(O,0),127)));
                                                V[D]=I(V[D],(n(x(O,7),127)));
                                                f[D]=I(f[D],(n(x(O,14),127)));
                                                H[D]=I(H[D],(n(x(O,21),127)));
                                                D=D+1;
                                            end;
                                            H[e]=47;
                                        end;
                                    else
                                        c[11]=K(p[e+3],c[H[e+3]]);
                                        local F,o=Z[e+2],c[11];
                                        local S,M=n(F,4294967295),n(o,4294967295);
                                        local s,w,h,q=n(S,65535),x(S,16),n(M,65535),x(M,16);
                                        S=n(s*h+L(n(s*q+w*h,65535),16),4294967295);
                                        h=nil;
                                        repeat
                                            F=S%4294967296;
                                            if F~=F then
                                                h=0;
                                                break;
                                            end;
                                            h=F-F%1;
                                        until true;
                                        c[9]=h;
                                        c[H[e+2]]=n(p[e+2],c[10]);
                                        M,q=J[e],c[10];
                                        s,S=n(M,4294967295),n(q,4294967295);
                                        o,F,h,w=n(s,65535),x(s,16),n(S,65535),x(S,16);
                                        q=n(o*h+L(n(o*w+F*h,65535),16),4294967295);
                                        w=nil;
                                        repeat
                                            M=q%4294967296;
                                            if M~=M then
                                                w=0;
                                                break;
                                            end;
                                            w=M-M%1;
                                        until true;
                                        c[10]=w;
                                        c[H[e+1]]=c[9]+c[H[e+4]];
                                        c[8]=c[8]+c[9];
                                        F,w=c[V[e+1]];
                                        repeat
                                            S=F%4294967296;
                                            if S~=S then
                                                w=0;
                                                break;
                                            end;
                                            w=S-S%1;
                                        until true;
                                        c[8]=w;
                                        c[z[e+3]]=c[z[e]]+p[e];
                                        w,F,h=z[e+1],J[e+1],c[3];
                                        o,s=n(F,4294967295),n(h,4294967295);
                                        M,q,h,F=n(o,65535),x(o,16),n(s,65535),x(s,16);
                                        S=n(M*h+L(n(M*F+q*h,65535),16),4294967295);
                                        F=nil;
                                        repeat
                                            q=S%4294967296;
                                            if q~=q then
                                                F=0;
                                                break;
                                            end;
                                            F=q-q%1;
                                        until true;
                                        c[w]=F;
                                        c[11]=not c[7];
                                        e=(if c[11]then f[e+3]-4 else f[e+2]-4)+4;
                                    end;
                                else
                                    if u>=7 then
                                        if u==8 then
                                            c[4]=I(c[4],p[e]);
                                            c[3]=c[H[e+3]]+c[4];
                                            c[H[e+1]]=p[e+2]+c[H[e+2]];
                                            local F,o=c[f[e+3]];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[4]=o;
                                            c[4]=I(c[4],p[e+1]);
                                            F,o=c[6];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[5]=o;
                                            c[5]=I(c[5],Z[e+1]);
                                            F,o=c[7];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[6]=o;
                                            c[z[e]]=I(c[z[e+3]],Z[e+2]);
                                            c[5]=c[f[e+2]]+c[6];
                                            e=f[e]-3+3;
                                        else
                                            D=N[z[e]];
                                            c[V[e]]=D[4][D[6]];
                                        end;
                                    else
                                        c[H[e+2]]=W[p[e+2]][Z[e+3]];
                                        c[6]=W[Z[e+2]][Z[e]];
                                        c[5]=5;
                                        c[3],D,c[4]=c[H[e+3]],3,c[7];
                                        O=c[D];
                                        v,c[D]=1,O(c[4],c[5]);
                                        D,O=H[e+1],c[H[e+4]];
                                        c[D+1]=O;
                                        c[D]=O[J[e+4]];
                                        c[8],c[9]=c[4],c[V[e+4]];
                                        D=8;
                                        b,O=D+f[e+2],2;
                                        c[D]=R(c[D](B(c,9,b)));
                                        D=V[e];
                                        c[D],c[D+1]=c[11],c[3];
                                        c[f[e+3]]=c[8];
                                        D=f[e];
                                        b,r=D+v-1,D+O;
                                        X=c[r];
                                        a=X.n;
                                        X.n=O+a-1;
                                        P(X,1,a,O,X);
                                        P(c,D+1,r-1,1,X);
                                        U=R(c[D](B(X,1,X.n)));
                                        P(U,1,v,D,c);
                                        c[7]=c[z[e+4]];
                                        c[5]=I(c[2],p[e+1]);
                                        e=z[e+1]-4+4;
                                    end;
                                end;
                            else
                                if u>=3 then
                                    if u>=4 then
                                        if u==5 then
                                            c[3]=W[Z[e+1]];
                                            c[H[e+1]]=c[3](c[33]);
                                            e=(if c[f[e+1]]~=Z[e]then f[e]-1 else e)+1;
                                        else
                                            c[3]=N[z[e]];
                                            c[3](p[e]);
                                        end;
                                    else
                                        e=if c[z[e]]<f[e]then e else V[e];
                                    end;
                                else
                                    if u<1 then
                                        c[3]=c[H[e+2]]+c[3];
                                        c[3]=c[7]+c[3];
                                        local F,o=c[3];
                                        repeat
                                            local S=F%4294967296;
                                            if S~=S then
                                                o=0;
                                                break;
                                            end;
                                            o=S-S%1;
                                        until true;
                                        c[3]=o;
                                        c[H[e+1]]=c[6]*67108864;
                                        c[3]=c[6]+c[3];
                                        c[z[e+2]]=c[3]/p[e+2];
                                        c[f[e]]=1+c[3];
                                        c[5]=c[5]-1023;
                                        c[5]=z[e]^c[5];
                                        c[3]=c[3]*c[V[e]];
                                        D=N[f[e+2]];
                                        c[6]=D[4][D[6]];
                                        c[6]=c[2]+c[6];
                                        F,o=c[6];
                                        repeat
                                            local S=F%4294967296;
                                            if S~=S then
                                                o=0;
                                                break;
                                            end;
                                            o=S-S%1;
                                        until true;
                                        c[2]=o;
                                        c[4]=2*c[4];
                                        c[4]=1-c[4];
                                        c[V[e+1]]=c[z[e+1]]*c[3];
                                        c[7]=c[33]~=c[3];
                                        e=e+2;
                                    else
                                        if u~=2 then
                                            c[H[e+1]]=N[V[e]];
                                            c[2](J[e+1]);
                                            e=z[e+1]-1+1;
                                        else
                                            D,O={},31;
                                            l:yx(D,0,...);
                                            P(D,1,3,O,c);
                                            c[2]=I(p[e+1],Z[e]);
                                            c[3]=l[99];
                                            c[4]=l[H[e+2]];
                                            c[5]=l[13];
                                            c[H[e+1]]=l[8];
                                            c[7]=l[71];
                                            local F,o,S=f[e+2],c[f[e+1]];
                                            repeat
                                                local M=o%4294967296;
                                                if M~=M then
                                                    S=0;
                                                    break;
                                                end;
                                                S=M-M%1;
                                            until true;
                                            c[F]=S;
                                            c[3]=I(c[V[e+2]],p[e]);
                                            S,o=c[4];
                                            repeat
                                                F=S%4294967296;
                                                if F~=F then
                                                    o=0;
                                                    break;
                                                end;
                                                o=F-F%1;
                                            until true;
                                            c[4]=o;
                                            e=f[e]-2+2;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if u<18 then
                                if u>=15 then
                                    if u<16 then
                                        return;elseif u~=17 then
                                        c[4]=c[4]+c[5];
                                        c[3]=c[3]+c[4];
                                        local F,o,S=H[e+1],c[3];
                                        repeat
                                            local M=o%4294967296;
                                            if M~=M then
                                                S=0;
                                                break;
                                            end;
                                            S=M-M%1;
                                        until true;
                                        c[F]=S;
                                        c[6]=c[3]+p[e+1];
                                        S,o,F=H[e+2],c[6],n(281799018,4294967295);
                                        local M,s,w=n(o,4294967295),n(F,65535),x(F,16);
                                        o,F=n(M,65535),x(M,16);
                                        M=n(s*o+L(n(s*F+w*o,65535),16),4294967295);
                                        w=nil;
                                        repeat
                                            s=M%4294967296;
                                            if s~=s then
                                                w=0;
                                                break;
                                            end;
                                            w=s-s%1;
                                        until true;
                                        c[S]=w;
                                        c[4]=J[e+1]+c[H[e+3]];
                                        c[7]=K(p[e+3],c[6]);
                                        F,S=J[e+3],c[7];
                                        M,s=n(F,4294967295),n(S,4294967295);
                                        S,F,o,w=n(M,65535),x(M,16),n(s,65535),x(s,16);
                                        s=n(S*o+L(n(S*w+F*o,65535),16),4294967295);
                                        F=nil;
                                        repeat
                                            S=s%4294967296;
                                            if S~=S then
                                                F=0;
                                                break;
                                            end;
                                            F=S-S%1;
                                        until true;
                                        c[5]=F;
                                        c[z[e+2]]=n(Z[e+1],c[6]);
                                        w,F=p[e],c[6];
                                        s,M=n(w,4294967295),n(F,4294967295);
                                        F,w,S,o=n(s,65535),x(s,16),n(M,65535),x(M,16);
                                        M=n(F*S+L(n(F*o+w*S,65535),16),4294967295);
                                        S=nil;
                                        repeat
                                            w=M%4294967296;
                                            if w~=w then
                                                S=0;
                                                break;
                                            end;
                                            S=w-w%1;
                                        until true;
                                        c[6]=S;
                                        c[5]=c[5]+c[6];
                                        c[4]=c[z[e+3]]+c[5];
                                        M,F,o=f[e],c[4];
                                        repeat
                                            s=F%4294967296;
                                            if s~=s then
                                                o=0;
                                                break;
                                            end;
                                            o=s-s%1;
                                        until true;
                                        c[M]=o;
                                        c[7]=c[3]+p[e+2];
                                        e=z[e]-3+3;
                                    else
                                        e=V[e];
                                    end;
                                else
                                    if u>=13 then
                                        if u==14 then
                                            c[4]=2*c[H[e+1]];
                                            c[4]=1-c[4];
                                            c[5]=c[4]*c[3];
                                            c[3],D,c[4]=c[6],3,c[33];
                                            O,v,b=c[D],c[4],c[5];
                                            c[D]=O(v,b);
                                            c[7]=not c[3];
                                            c[3]=c[2]+p[e];
                                            local F,o=c[z[e]];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[2]=o;
                                            c[V[e+1]]=Z[e+1];
                                            _=c[3];
                                            e=f[e]-1+1;
                                        else
                                            c[13]=c[4];
                                            c[15],c[16]=c[3],c[8];
                                            D=13;
                                            O,v,b,r=c[D],c[14],c[15],c[16];
                                            c[D]=O(v,b,r);
                                            D=11;
                                            c[7]=c[13];
                                            c[9]=W[p[e+1]][Z[e+1]];
                                            c[H[e+1]]=W[Z[e]][J[e]];
                                            c[13]=13;
                                            c[H[e+3]]=c[3];
                                            O=c[D];
                                            v,c[D]=1,O(c[12],c[13]);
                                            c[3]=W[p[e+3]][p[e+2]];
                                            c[H[e+2]]=c[3];
                                            D,O=V[e],z[e+2];
                                            b=D+O;
                                            c[D]=R(c[D](B(c,D+1,b)));
                                            e=f[e+3]-3+3;
                                        end;
                                    else
                                        O=c[31];
                                        c[4]=O;
                                        c[3]=O[Z[e+2]];
                                        c[8],c[9]=c[3],c[4];
                                        D=H[e+3];
                                        c[D]=c[D](c[D+1],c[D+2]);
                                        c[H[e+2]]=_;
                                        c[3]=c[3]+p[e+3];
                                        local F,o,S=H[e+1],c[3];
                                        repeat
                                            local M=o%4294967296;
                                            if M~=M then
                                                S=0;
                                                break;
                                            end;
                                            S=M-M%1;
                                        until true;
                                        c[F]=S;
                                        c[9]=N[f[e]];
                                        c[6]=5;
                                        c[3],c[4]=c[z[e]],c[f[e+2]];
                                        D=3;
                                        O,v,b,r=c[D],c[4],c[5],c[6];
                                        c[D]=O(v,b,r);
                                        c[4]=_;
                                        c[14]=I(c[z[e+1]],p[e]);
                                        c[4]=N[f[e+3]];
                                        e=V[e+1]-3+3;
                                    end;
                                end;
                            else
                                if u<21 then
                                    if u>=19 then
                                        local F,o,S=D,O,v;
                                        if u==20 then
                                            c[H[e+1]]=W[Z[e]][J[e+1]];
                                            c[6]=p[e];
                                            c[f[e]]=c[3];
                                            c[7]=c[4];
                                            D=z[e+1];
                                            v=D+3;
                                            return c[D](B(c,D+1,v));
                                        else
                                            c[6]=W[p[e+1]];
                                            c[3]=Z[e+1];
                                            _=c[3];
                                            c[H[e+1]]=l[99];
                                            c[4]=l[V[e]];
                                            c[5]=l[13];
                                            c[f[e+1]]=l[8];
                                            c[9]=l[71];
                                            e=f[e]-1+1;
                                        end;
                                        D,O,v=F,o,S;
                                    else
                                        i,C,k,g,t=t[7],t[6],t[9],t[8],t[5];
                                        c[H[e+3]]=W[p[e+1]][p[e]];
                                        c[3]=W[J[e+1]][Z[e+3]];
                                        c[H[e+1]]=16;
                                        c[6]=c[3];
                                        v=H[e+2];
                                        v=1;
                                        c[6]=R(c[6](B(c,7,8)));
                                        b,c[4],c[5]=4,c[9],c[7];
                                        D,O=4,f[e];
                                        r=D+O;
                                        X=c[r];
                                        a=X.n;
                                        U=O+a-1;
                                        X.n=U;
                                        P(X,1,a,O,X);
                                        P(c,5,r-1,1,X);
                                        r=R(c[D](B(X,1,X.n)));
                                        P(r,1,v,D,c);
                                        c[3]=_;
                                        c[14]=I(c[z[e+2]],Z[e+1]);
                                        c[3]=N[f[e+3]];
                                        c[13]=16;
                                        c[f[e+2]]=c[3];
                                        e=V[e+3]-3+3;
                                    end;
                                else
                                    if u<22 then
                                        v=1;
                                        O,c[4],c[5]=2,c[H[e+1]],c[z[e]];
                                        D=f[e+1];
                                        b,r=D+v-1,D+O;
                                        X=c[r];
                                        a=X.n;
                                        U=O+a-1;
                                        X.n=U;
                                        P(X,1,a,O,X);
                                        P(c,D+1,r-1,1,X);
                                        a=R(c[D](B(X,1,X.n)));
                                        P(a,1,v,D,c);
                                        c[12]=c[V[e+1]];
                                        i+=k;
                                        D=if k<=0 then i>=C else i<=C;
                                        if D then
                                            c[10]=i;
                                            e=f[e]-1;
                                        else
                                            e=z[e+1]-1;
                                        end;
                                        e=e+1;
                                    else
                                        if u==23 then
                                            c[H[e+1]]=Z[e]+c[10];
                                            c[H[e+2]]=Z[e+2];
                                            _=c[H[e+3]];
                                            c[f[e+2]]=K(J[e+3],c[V[e+1]]);
                                            local F,o,S=z[e+3],p[e+2],c[f[e]];
                                            local M,s=n(o,4294967295),n(S,4294967295);
                                            local S,w,h,q=n(M,65535),x(M,16),n(s,65535),x(s,16);
                                            M=n(S*h+L(n(S*q+w*h,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                s=M%4294967296;
                                                if s~=s then
                                                    w=0;
                                                    break;
                                                end;
                                                w=s-s%1;
                                            until true;
                                            c[F]=w;
                                            c[3]=n(Z[e+1],c[3]);
                                            h,M=p[e],c[3];
                                            w,S=n(h,4294967295),n(M,4294967295);
                                            o,q,F,s=n(w,65535),x(w,16),n(S,65535),x(S,16);
                                            h=n(o*F+L(n(o*s+q*F,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                s=h%4294967296;
                                                if s~=s then
                                                    o=0;
                                                    break;
                                                end;
                                                o=s-s%1;
                                            until true;
                                            c[3]=o;
                                            e=f[e+1]-3+3;
                                        else
                                            D=N[V[e]];
                                            c[2]=D[4][D[6]];
                                            c[2]=c[2]+1;
                                            D=N[V[e+1]];
                                            D[4][D[6]]=c[2];
                                            D=N[z[e+1]];
                                            c[2]=D[4][D[6]];
                                            c[2]=c[H[e+1]]%2842;
                                            e=(if c[2]~=0 then z[e]-1 else e)+1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        local F;
                        if u>=36 then
                            if u<42 then
                                if u<39 then
                                    if u>=37 then
                                        if u==38 then
                                            D,O,v,b=V[e],z[e],f[e],I(_,n(x(_,14),262143),(n(x(_,28),15)));
                                            r=v<16384 and 7 or(v<2097152 and 14 or 21);
                                            X,a=n(v,L(1,r)-1),x(v,r);
                                            V[e]=I(D,92,(n(x(b,7),127)));
                                            z[e]=I(O,109,(n(b,127)));
                                            H[e]=I(a,15,(n(x(b,21),127)));
                                            f[e]=I(X,121,(n(x(b,14),127)));
                                            e=e-1;
                                        else
                                            c[5]=c[5]+c[8];
                                            c[4]=c[H[e+3]]+c[H[e+2]];
                                            c[3]=c[3]+c[4];
                                            local o,S,M=H[e+1],c[3];
                                            repeat
                                                local s=S%4294967296;
                                                if s~=s then
                                                    M=0;
                                                    break;
                                                end;
                                                M=s-s%1;
                                            until true;
                                            c[o]=M;
                                            c[8]=c[3]+J[e];
                                            o,S=p[e+1],c[8];
                                            local s,w=n(o,4294967295),n(S,4294967295);
                                            local h,q,l8,A8=n(s,65535),x(s,16),n(w,65535),x(w,16);
                                            M=n(h*l8+L(n(h*A8+q*l8,65535),16),4294967295);
                                            l8=nil;
                                            repeat
                                                S=M%4294967296;
                                                if S~=S then
                                                    l8=0;
                                                    break;
                                                end;
                                                l8=S-S%1;
                                            until true;
                                            c[5]=l8;
                                            c[4]=Z[e]+c[5];
                                            c[8]=K(J[e+3],c[V[e+2]]);
                                            w,q=z[e+3],c[8];
                                            M,S=n(w,4294967295),n(q,4294967295);
                                            A8,o,w,s=n(M,65535),x(M,16),n(S,65535),x(S,16);
                                            q=n(A8*w+L(n(A8*s+o*w,65535),16),4294967295);
                                            l8=nil;
                                            repeat
                                                S=q%4294967296;
                                                if S~=S then
                                                    l8=0;
                                                    break;
                                                end;
                                                l8=S-S%1;
                                            until true;
                                            c[5]=l8;
                                            c[5]=c[f[e+1]]+J[e+2];
                                            c[4]=c[4]+c[z[e+2]];
                                            S,A8=c[4];
                                            repeat
                                                o=S%4294967296;
                                                if o~=o then
                                                    A8=0;
                                                    break;
                                                end;
                                                A8=o-o%1;
                                            until true;
                                            c[4]=A8;
                                            c[9]=c[3]+Z[e+1];
                                            e=e+3;
                                        end;
                                    else
                                        e=z[e];
                                    end;
                                else
                                    if u>=40 then
                                        if u==41 then
                                            e=z[e];
                                        else
                                            c[8]=N[z[e]];
                                            c[6]=7;
                                            c[3],c[4]=c[8],c[12];
                                            D=H[e+1];
                                            c[D]=c[D](c[D+1],c[D+2],c[D+3]);
                                            D=4;
                                            c[5]=I(c[2],p[e]);
                                            c[8]=N[f[e+1]];
                                            c[4]=c[8];
                                            c[6]=c[3];
                                            O,v,b,r=c[D],c[5],c[6],c[7];
                                            c[D]=O(v,b,r);
                                            c[12]=c[4];
                                            i+=k;
                                            D=if k<=0 then i>=C else i<=C;
                                            if D then
                                                c[z[e+1]]=i;
                                                e=f[e]-1;
                                            else
                                                e=V[e+1]-1;
                                            end;
                                            e=e+1;
                                        end;
                                    else
                                        c[5]=1;
                                        D=5;
                                        c[6]=142;
                                        c[z[e]]=1;
                                        F=t;
                                        t,k,C={[8]=g,[9]=k,[5]=F,[6]=C,[7]=i},c[7]+0,c[6]+0;
                                        i=c[D]-k;
                                        e=V[e];
                                    end;
                                end;
                            else
                                if u<45 then
                                    if u>=43 then
                                        if u==44 then
                                            i+=k;
                                            D=if k<=0 then i>=C else i<=C;
                                            if D then
                                                c[z[e]]=i;
                                                e=V[e];
                                            else
                                                e=f[e];
                                            end;
                                        else
                                            i,C,k,g,t=t[7],t[6],t[9],t[8],t[5];
                                            e=z[e];
                                        end;
                                    else
                                        c[2]=N[z[e]][J[e+1]];
                                        e=(if c[H[e+1]]~=Z[e+1]then V[e]-1 else e)+1;
                                    end;
                                else
                                    if u>=47 then
                                        if u==48 then
                                            local o,S,M=H[e+4],Z[e+1],e+2;
                                            local s,w=c[H[M]],n(S,4294967295);
                                            local h,q,l8=n(s,4294967295),n(w,65535),x(w,16);
                                            w,M=n(h,65535),x(h,16);
                                            h=n(q*w+L(n(q*M+l8*w,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                l8=h%4294967296;
                                                if l8~=l8 then
                                                    w=0;
                                                    break;
                                                end;
                                                w=l8-l8%1;
                                            until true;
                                            c[o]=w;
                                            c[H[e+3]]=p[e+1]+c[8];
                                            c[8]=Z[e+2];
                                            _=c[8];
                                            c[10]=K(J[e+1],c[9]);
                                            w,o=p[e+4],e+1;
                                            h,M=c[H[o]],n(w,4294967295);
                                            l8,o,s=n(h,4294967295),n(M,65535),x(M,16);
                                            M,q=n(l8,65535),x(l8,16);
                                            S=n(o*M+L(n(o*q+s*M,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                s=S%4294967296;
                                                if s~=s then
                                                    w=0;
                                                    break;
                                                end;
                                                w=s-s%1;
                                            until true;
                                            c[8]=w;
                                            c[9]=n(J[e+4],c[9]);
                                            w,o,h=V[e+3],Z[e+4],c[z[e]];
                                            l8,s=n(o,4294967295),n(h,4294967295);
                                            q,S,M,o=n(l8,65535),x(l8,16),n(s,65535),x(s,16);
                                            h=n(q*M+L(n(q*o+S*M,65535),16),4294967295);
                                            M=nil;
                                            repeat
                                                l8=h%4294967296;
                                                if l8~=l8 then
                                                    M=0;
                                                    break;
                                                end;
                                                M=l8-l8%1;
                                            until true;
                                            c[w]=M;
                                            c[f[e+3]]=c[z[e+3]]+c[9];
                                            c[5]=c[5]+c[8];
                                            M,h=c[5];
                                            repeat
                                                q=M%4294967296;
                                                if q~=q then
                                                    h=0;
                                                    break;
                                                end;
                                                h=q-q%1;
                                            until true;
                                            c[5]=h;
                                            c[10]=c[3]+J[e];
                                            s,l8=p[e+2],c[10];
                                            h,q=n(s,4294967295),n(l8,4294967295);
                                            o,w,l8,M=n(h,65535),x(h,16),n(q,65535),x(q,16);
                                            S=n(o*l8+L(n(o*M+w*l8,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                h=S%4294967296;
                                                if h~=h then
                                                    w=0;
                                                    break;
                                                end;
                                                w=h-h%1;
                                            until true;
                                            c[9]=w;
                                            c[8]=p[e]+c[f[e+2]];
                                            e=e+4;
                                        else
                                        end;
                                    else
                                        if u==46 then
                                            local o,S=Z[e+3],c[9];
                                            local M,s=n(o,4294967295),n(S,4294967295);
                                            local w,h,q,l8=n(M,65535),x(M,16),n(s,65535),x(s,16);
                                            S=n(w*q+L(n(w*l8+h*q,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                o=S%4294967296;
                                                if o~=o then
                                                    w=0;
                                                    break;
                                                end;
                                                w=o-o%1;
                                            until true;
                                            c[7]=w;
                                            c[H[e+1]]=n(J[e+3],c[H[e+2]]);
                                            S,l8,s=H[e+3],p[e+1],c[8];
                                            h,q=n(l8,4294967295),n(s,4294967295);
                                            w,M,o,s=n(h,65535),x(h,16),n(q,65535),x(q,16);
                                            l8=n(w*o+L(n(w*s+M*o,65535),16),4294967295);
                                            M=nil;
                                            repeat
                                                w=l8%4294967296;
                                                if w~=w then
                                                    M=0;
                                                    break;
                                                end;
                                                M=w-w%1;
                                            until true;
                                            c[S]=M;
                                            c[7]=c[V[e+2]]+c[8];
                                            c[6]=c[6]+c[f[e]];
                                            h,s=c[6];
                                            repeat
                                                q=h%4294967296;
                                                if q~=q then
                                                    s=0;
                                                    break;
                                                end;
                                                s=q-q%1;
                                            until true;
                                            c[6]=s;
                                            c[z[e]]=c[3]+178637747;
                                            l8,o=c[3],n(81559160,4294967295);
                                            q,S,s=n(l8,4294967295),n(o,65535),x(o,16);
                                            w,o=n(q,65535),x(q,16);
                                            q=n(S*w+L(n(S*o+s*w,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                w=q%4294967296;
                                                if w~=w then
                                                    o=0;
                                                    break;
                                                end;
                                                o=w-w%1;
                                            until true;
                                            c[8]=o;
                                            c[f[e+2]]=p[e]+c[8];
                                            c[V[e+3]]=K(461615048,c[3]);
                                            s,l8=Z[e+2],c[9];
                                            o,h=n(s,4294967295),n(l8,4294967295);
                                            s,l8,M,S=n(o,65535),x(o,16),n(h,65535),x(h,16);
                                            w=n(s*M+L(n(s*S+l8*M,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                h=w%4294967296;
                                                if h~=h then
                                                    s=0;
                                                    break;
                                                end;
                                                s=h-h%1;
                                            until true;
                                            c[8]=s;
                                            c[3]=I(461615048,c[3]);
                                            M,w=c[3],n(81559161,4294967295);
                                            o,h,l8=n(M,4294967295),n(w,65535),x(w,16);
                                            s,w=n(o,65535),x(o,16);
                                            M=n(h*s+L(n(h*w+l8*s,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                w=M%4294967296;
                                                if w~=w then
                                                    h=0;
                                                    break;
                                                end;
                                                h=w-w%1;
                                            until true;
                                            c[3]=h;
                                            e+=3;
                                        else
                                            e=if c[V[e]]then f[e]else z[e];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if u<30 then
                                if u>=27 then
                                    if u>=28 then
                                        if u==29 then
                                            D,r,O,v=11,11,3,1;
                                            b,c[D]=8,R(c[D](B(c,12,14)));
                                            D=8;
                                            c[V[e]]=N[z[e]];
                                            c[9]=343204013;
                                            c[8]=c[3];
                                            c[10]=c[12];
                                            X=c[r];
                                            a=X.n;
                                            U=O+a-1;
                                            X.n=U;
                                            P(X,1,a,O,X);
                                            P(c,9,10,1,X);
                                            O=R(c[D](B(X,1,X.n)));
                                            P(O,1,v,D,c);
                                            e=f[e];
                                        else
                                            local o,S=c[H[e+4]];
                                            repeat
                                                local M=o%4294967296;
                                                if M~=M then
                                                    S=0;
                                                    break;
                                                end;
                                                S=M-M%1;
                                            until true;
                                            c[3]=S;
                                            c[3]=I(c[H[e+1]],J[e+4]);
                                            local M,s,w=H[e+3],c[H[e+2]];
                                            repeat
                                                o=s%4294967296;
                                                if o~=o then
                                                    w=0;
                                                    break;
                                                end;
                                                w=o-o%1;
                                            until true;
                                            c[M]=w;
                                            c[4]=I(c[4],p[e+4]);
                                            c[3]=c[3]+c[V[e+1]];
                                            c[z[e+4]]=p[e+3]+c[3];
                                            s,S,o=f[e],c[5];
                                            repeat
                                                w=S%4294967296;
                                                if w~=w then
                                                    o=0;
                                                    break;
                                                end;
                                                o=w-w%1;
                                            until true;
                                            c[s]=o;
                                            c[4]=I(c[z[e+2]],J[e+1]);
                                            o,S,M=z[e],c[f[e+2]];
                                            repeat
                                                w=S%4294967296;
                                                if w~=w then
                                                    M=0;
                                                    break;
                                                end;
                                                M=w-w%1;
                                            until true;
                                            c[o]=M;
                                            c[V[e]]=I(c[5],Z[e+1]);
                                            o,s=c[9];
                                            repeat
                                                w=o%4294967296;
                                                if w~=w then
                                                    s=0;
                                                    break;
                                                end;
                                                s=w-w%1;
                                            until true;
                                            c[8]=s;
                                            c[8]=I(c[8],p[e+2]);
                                            e=f[e+3]-4+4;
                                        end;
                                    else
                                        D=N[V[e]];
                                        c[2]=D[4][D[6]];
                                        c[6]=not c[2];
                                    end;
                                else
                                    if u<25 then
                                        local o,S=H[e+4],c[7];
                                        local M,s=n(o,4294967295),n(S,4294967295);
                                        local w,h,q,l8=n(M,65535),x(M,16),n(s,65535),x(s,16);
                                        o=n(w*q+L(n(w*l8+h*q,65535),16),4294967295);
                                        q=nil;
                                        repeat
                                            M=o%4294967296;
                                            if M~=M then
                                                q=0;
                                                break;
                                            end;
                                            q=M-M%1;
                                        until true;
                                        c[6]=q;
                                        c[H[e+2]]=p[e+2]+c[6];
                                        c[8]=K(J[e],c[7]);
                                        q,S=Z[e+1],c[8];
                                        h,o=n(q,4294967295),n(S,4294967295);
                                        S,s,M,w=n(h,65535),x(h,16),n(o,65535),x(o,16);
                                        o=n(S*M+L(n(S*w+s*M,65535),16),4294967295);
                                        w=nil;
                                        repeat
                                            l8=o%4294967296;
                                            if l8~=l8 then
                                                w=0;
                                                break;
                                            end;
                                            w=l8-l8%1;
                                        until true;
                                        c[6]=w;
                                        c[7]=n(Z[e+2],c[7]);
                                        o,l8=J[e+3],e+3;
                                        s,M=c[H[l8]],n(o,4294967295);
                                        o,q,h=n(s,4294967295),n(M,65535),x(M,16);
                                        M,l8=n(o,65535),x(o,16);
                                        s=n(q*M+L(n(q*l8+h*M,65535),16),4294967295);
                                        M=nil;
                                        repeat
                                            l8=s%4294967296;
                                            if l8~=l8 then
                                                M=0;
                                                break;
                                            end;
                                            M=l8-l8%1;
                                        until true;
                                        c[7]=M;
                                        c[6]=c[6]+c[7];
                                        c[5]=c[H[e+1]]+c[6];
                                        c[6]=J[e+2];
                                        _=c[V[e]];
                                        s,h,M=f[e+1],c[5];
                                        repeat
                                            w=h%4294967296;
                                            if w~=w then
                                                M=0;
                                                break;
                                            end;
                                            M=w-w%1;
                                        until true;
                                        c[s]=M;
                                        c[8]=c[3]+z[e+4];
                                        q,w,l8=V[e+1],Z[e],c[8];
                                        h,o=n(w,4294967295),n(l8,4294967295);
                                        w,S,l8,s=n(h,65535),x(h,16),n(o,65535),x(o,16);
                                        h=n(w*l8+L(n(w*s+S*l8,65535),16),4294967295);
                                        l8=nil;
                                        repeat
                                            s=h%4294967296;
                                            if s~=s then
                                                l8=0;
                                                break;
                                            end;
                                            l8=s-s%1;
                                        until true;
                                        c[q]=l8;
                                        c[6]=227071100+c[7];
                                        c[9]=K(J[e+4],c[8]);
                                        e=V[e+3]-4+4;
                                    else
                                        if u~=26 then
                                            e=V[e];
                                        else
                                            c[H[e+2]]=c[10]+c[H[e+1]];
                                            c[H[e+3]]=c[9]+c[3];
                                            local o,S=c[z[e]];
                                            repeat
                                                local M=o%4294967296;
                                                if M~=M then
                                                    S=0;
                                                    break;
                                                end;
                                                S=M-M%1;
                                            until true;
                                            c[3]=S;
                                            c[10]=_;
                                            c[z[e+1]]=c[2]+c[V[e+3]];
                                            o,S=c[10];
                                            repeat
                                                local M=o%4294967296;
                                                if M~=M then
                                                    S=0;
                                                    break;
                                                end;
                                                S=M-M%1;
                                            until true;
                                            c[2]=S;
                                            c[z[e+3]]=c[8]*67108864;
                                            c[3]=c[8]+c[3];
                                            c[f[e+3]]=c[V[e]]/p[e+2];
                                            c[3]=1+c[3];
                                            c[f[e+1]]=c[5]-f[e+2];
                                            c[5]=z[e+2]^c[5];
                                            c[3]=c[3]*c[5];
                                            c[5]=_;
                                            c[5]=c[5]+506637460;
                                            c[5]=c[f[e]]==443233277;
                                            e=V[e+1]-3+3;
                                        end;
                                    end;
                                end;
                            else
                                if u<33 then
                                    if u<31 then
                                        e=z[e];
                                    else
                                        if u~=32 then
                                            local o,S,M=z[e],I(V[e],(n(I(_,(n(x(_,29),7))),536870911))),Q[5];
                                            local s=I(M[o],203489886);
                                            M[o]=s;
                                            o,M=Q[4],s+1;
                                            s=T(o,M);
                                            local w,h;
                                            if s<128 then
                                                w,h=s,M+1;
                                            else
                                                local q=T(o,M+1);
                                                if q<128 then
                                                    w,h=(s-128)*128+q,M+2;
                                                else
                                                    local l8=T(o,M+2);
                                                    if l8<128 then
                                                        w,h=(s-128)*16384+(q-128)+l8*128,M+3;
                                                    else
                                                        local A8=T(o,M+3);
                                                        w,h=(s-128)*128+(q-128)*16384+(l8-128)+A8%128*2097152+(A8-A8%128)*2097152,M+4;
                                                    end;
                                                end;
                                            end;
                                            s,M=S*16843009,h+w;
                                            local q=M-w%4;
                                            for w=h,q-1,4 do
                                                j(o,w,(I(d(o,w),s)));
                                            end;
                                            for s=q,M-1,1 do
                                                m(o,s,(I(T(o,s),S)));
                                            end;
                                            z[e]=82;
                                            V[e]=128;
                                            f[e]=168;
                                            H[e]=47;
                                        else
                                            c[H[e+1]]=W[Z[e+2]][J[e+2]];
                                            c[2]=c[H[e+2]]();
                                            c[6]=N[f[e]];
                                            c[f[e+1]]=c[2]-c[6];
                                            e=(if V[e+1]<=c[2]then e else z[e+1]-2)+2;
                                        end;
                                    end;
                                else
                                    if u<34 then
                                        O,D=(I(V[e],(n(I(_,(n(x(_,29),7))),536870911)))),z[e]+1;
                                        for o=1,f[e],1 do
                                            O=n(I(O,(L(O,13))),536870911);
                                            O=I(O,(x(O,13)));
                                            O=n(I(O,(L(O,14))),536870911);
                                            z[D]=I(z[D],(n(x(O,0),127)));
                                            V[D]=I(V[D],(n(x(O,7),127)));
                                            f[D]=I(f[D],(n(x(O,14),127)));
                                            H[D]=I(H[D],(n(x(O,21),127)));
                                            D=D+1;
                                        end;
                                        H[e]=47;
                                    else
                                        if u==35 then
                                            D,i,C,k,g,t=3,t[7],t[6],t[9],t[8],t[5];
                                            c[f[e]]=#c[31];
                                            c[z[e]]=1;
                                            c[5]=1;
                                            t,k,C={[8]=g,[9]=k,[5]=t,[6]=C,[7]=i},c[5]+0,c[4]+0;
                                            i=c[D]-k;
                                            e=V[e];
                                        else
                                            D=3;
                                            c[H[e+1]]=#c[H[e+2]];
                                            c[f[e+1]]=1;
                                            c[5]=z[e+2];
                                            c[V[e]]=Z[e];
                                            c[12]=Z[e+1];
                                            F=t;
                                            t,k,C={[8]=g,[9]=k,[5]=F,[6]=C,[7]=i},c[5]+0,c[4]+0;
                                            i=c[D]-k;
                                            e=f[e]-2+2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    e=e+1;
                end;
            else
                _,e=Y,y;
            end;
            local y;
            if A==29 then
                y=A;
                while true do
                    local Y=f[e];
                    if Y<27 then
                        if Y>=13 then
                            if Y<20 then
                                if Y<16 then
                                    local u;
                                    if Y>=14 then
                                        if Y~=15 then
                                            c[18],c[19]=p[e],p[e+1];
                                            c[3]=c[21];
                                            b,D=c[3],3;
                                            P(c,4,19,1,b);
                                            c[3]=W[Z[e]][E[e+1]];
                                            c[4]=#c[25];
                                            c[4]=c[4]*2;
                                            c[f[e+1]]=c[3](c[4]);
                                            c[4]=#c[25];
                                            c[3]=1;
                                            c[5]=1;
                                            u=t;
                                            t,k,C={[8]=g,[9]=k,[5]=u,[6]=C,[7]=i},c[5]+0,c[4]+0;
                                            i=c[D]-k;
                                            e,O,v=z[e+1]-1+1,16,0;
                                        else
                                            c[5]=c[5]+c[8];
                                            local F,o=c[5];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[5]=o;
                                            c[10]=c[3]+p[e+3];
                                            F,o=Z[e],c[10];
                                            local S,M=n(F,4294967295),n(o,4294967295);
                                            local s,w,h,q=n(S,65535),x(S,16),n(M,65535),x(M,16);
                                            M=n(s*h+L(n(s*q+w*h,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                w=M%4294967296;
                                                if w~=w then
                                                    q=0;
                                                    break;
                                                end;
                                                q=w-w%1;
                                            until true;
                                            c[9]=q;
                                            c[8]=Z[e+1]+c[9];
                                            c[11]=K(247600292,c[f[e+1]]);
                                            F,s=E[e+3],c[11];
                                            q,o=n(F,4294967295),n(s,4294967295);
                                            F,M,h,s=n(q,65535),x(q,16),n(o,65535),x(o,16);
                                            q=n(F*h+L(n(F*s+M*h,65535),16),4294967295);
                                            S=nil;
                                            repeat
                                                F=q%4294967296;
                                                if F~=F then
                                                    S=0;
                                                    break;
                                                end;
                                                S=F-F%1;
                                            until true;
                                            c[9]=S;
                                            c[10]=I(247600292,c[10]);
                                            D=N[V[e+2]];
                                            c[f[e+3]]=D[4][D[6]];
                                            c[12]=c[f[e+2]]+c[12];
                                            q,M,w=H[e+2],c[H[e]];
                                            repeat
                                                s=M%4294967296;
                                                if s~=s then
                                                    w=0;
                                                    break;
                                                end;
                                                w=s-s%1;
                                            until true;
                                            c[q]=w;
                                            s,q=p[e],c[10];
                                            o,F=n(s,4294967295),n(q,4294967295);
                                            h,w,M,s=n(o,65535),x(o,16),n(F,65535),x(F,16);
                                            S=n(h*M+L(n(h*s+w*M,65535),16),4294967295);
                                            M=nil;
                                            repeat
                                                h=S%4294967296;
                                                if h~=h then
                                                    M=0;
                                                    break;
                                                end;
                                                M=h-h%1;
                                            until true;
                                            c[10]=M;
                                            e=z[e+2]-3+3;
                                        end;
                                    else
                                        c[3]=N[V[e]];
                                        c[4]=#c[3];
                                        c[3]=1;
                                        c[5]=f[e+1];
                                        c[29]=305419896;
                                        u=t;
                                        t,D={[8]=g,[9]=k,[5]=u,[6]=C,[7]=i},z[e];
                                        k,C=c[D+2]+0,c[D+1]+0;
                                        i=c[D]-k;
                                        e=H[e+1]-1+1;
                                    end;
                                else
                                    if Y<18 then
                                        if Y==17 then
                                            c[f[e+1]]=I(c[f[e+5]],p[e+2]);
                                            local u,F,o=f[e+2],c[9];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[u]=o;
                                            c[8]=I(c[f[e+4]],p[e+4]);
                                            c[5]=c[f[e+3]]+c[8];
                                            c[4]=c[4]+c[H[e+1]];
                                            c[3]=c[3]+c[V[e]];
                                            F,o,u=V[e+5],c[3];
                                            repeat
                                                local S=o%4294967296;
                                                if S~=S then
                                                    u=0;
                                                    break;
                                                end;
                                                u=S-S%1;
                                            until true;
                                            c[F]=u;
                                            c[H[e+4]]=c[3]+E[e+3];
                                            o,F=c[8],n(183807137,4294967295);
                                            local S,M,s=n(o,4294967295),n(F,65535),x(F,16);
                                            F,o=n(S,65535),x(S,16);
                                            u=n(M*F+L(n(M*o+s*F,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                F=u%4294967296;
                                                if F~=F then
                                                    o=0;
                                                    break;
                                                end;
                                                o=F-F%1;
                                            until true;
                                            c[5]=o;
                                            c[4]=Z[e]+c[H[e+5]];
                                            c[9]=K(Z[e+1],c[8]);
                                            S,o=Z[e+3],c[9];
                                            u,s=n(S,4294967295),n(o,4294967295);
                                            o,M,S,F=n(u,65535),x(u,16),n(s,65535),x(s,16);
                                            s=n(o*S+L(n(o*F+M*S,65535),16),4294967295);
                                            S=nil;
                                            repeat
                                                o=s%4294967296;
                                                if o~=o then
                                                    S=0;
                                                    break;
                                                end;
                                                S=o-o%1;
                                            until true;
                                            c[5]=S;
                                            c[z[e+2]]=n(E[e],c[H[e+2]]);
                                            e=z[e+4]-5+5;
                                        else
                                            c[3]=c[3]+c[4];
                                            c[f[e+1]]=E[e+2]+c[3];
                                            D=N[z[e+1]];
                                            c[4]=D[4][D[6]];
                                            c[f[e+2]]=c[1]+c[4];
                                            local u,F=c[4];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[1]=F;
                                            u,F=c[z[e+2]];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[4]=F;
                                            c[4]=I(c[4],p[e+2]);
                                            local u,o,S=V[e],c[8];
                                            repeat
                                                F=o%4294967296;
                                                if F~=F then
                                                    S=0;
                                                    break;
                                                end;
                                                S=F-F%1;
                                            until true;
                                            c[u]=S;
                                            e=z[e]-2+2;
                                        end;
                                    else
                                        e=if Y==19 then z[e]else V[e];
                                    end;
                                end;
                            else
                                if Y<23 then
                                    if Y>=21 then
                                        if Y==22 then
                                            O,D=H[e],V[e]+1;
                                            for u=1,z[e],1 do
                                                O=n(I(O,(L(O,13))),536870911);
                                                O=I(O,(x(O,13)));
                                                O=n(I(O,(L(O,14))),536870911);
                                                H[D]=I(H[D],(n(x(O,0),127)));
                                                z[D]=I(z[D],(n(x(O,7),127)));
                                                V[D]=I(V[D],(n(x(O,14),127)));
                                                f[D]=I(f[D],(n(x(O,21),127)));
                                                D=D+1;
                                            end;
                                            f[e]=29;
                                        else
                                            i,C,k,g,t=t[7],t[6],t[9],t[8],t[5];
                                            c[3]=N[V[e]];
                                            c[23]=#c[3];
                                            c[21]={};
                                            D=f[e+1];
                                            c[D],c[D+1]=E[e+1],p[e+3];
                                            c[6],c[7]=Z[e+5],Z[e+1];
                                            c[8],c[9]=E[e+3],E[e];
                                            c[10],c[11]=p[e+1],p[e+4];
                                            c[12],c[13]=E[e+2],Z[e+3];
                                            c[14],D,c[15]=E[e+5],16,p[e+2];
                                            c[D],c[17]=E[e+4],Z[e];
                                            e=V[e+5]-5+5;
                                        end;
                                    else
                                        e=V[e];
                                    end;
                                else
                                    if Y<25 then
                                        if Y~=24 then
                                            e=if c[V[e]]~=Z[e]then H[e]else e;
                                        else
                                            c[3]=c[10]+c[3];
                                            c[3]=c[9]+c[f[e+2]];
                                            local u,F=c[3];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[3]=F;
                                            c[f[e+1]]=c[8]*67108864;
                                            c[3]=c[8]+c[z[e]];
                                            c[3]=c[3]/p[e+1];
                                            c[z[e+1]]=V[e+2]+c[3];
                                            c[5]=c[5]-1023;
                                            c[5]=2^c[5];
                                            c[8]=E[e+1];
                                            e=V[e]-2+2;
                                        end;
                                    else
                                        if Y==26 then
                                            c[3]=l[f[e+4]];
                                            c[4]=l[102];
                                            c[5]=l[f[e+1]];
                                            c[6]=l[f[e+3]];
                                            c[7]=l[f[e+5]];
                                            local u,F,o=f[e+2],c[3];
                                            repeat
                                                local S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[u]=o;
                                            c[V[e]]=I(c[3],E[e+5]);
                                            F,u=c[4];
                                            repeat
                                                o=F%4294967296;
                                                if o~=o then
                                                    u=0;
                                                    break;
                                                end;
                                                u=o-o%1;
                                            until true;
                                            c[4]=u;
                                            c[4]=I(c[V[e+5]],p[e+3]);
                                            c[3]=c[V[e+4]]+c[4];
                                            c[4]=Z[e+4];
                                            _=c[4];
                                            c[3]=E[e+2]+c[3];
                                            u,o=c[H[e+4]];
                                            repeat
                                                F=u%4294967296;
                                                if F~=F then
                                                    o=0;
                                                    break;
                                                end;
                                                o=F-F%1;
                                            until true;
                                            c[4]=o;
                                            c[4]=I(c[4],Z[e+2]);
                                            F,o=c[6];
                                            repeat
                                                u=F%4294967296;
                                                if u~=u then
                                                    o=0;
                                                    break;
                                                end;
                                                o=u-u%1;
                                            until true;
                                            c[6]=o;
                                            c[6]=I(c[6],Z[e+5]);
                                            o,u=Z[e+1],e+1;
                                            local S,M=c[H[u]],n(o,4294967295);
                                            F,o,u=n(S,4294967295),n(M,65535),x(M,16);
                                            M,S=n(F,65535),x(F,16);
                                            F=n(o*M+L(n(o*S+u*M,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                u=F%4294967296;
                                                if u~=u then
                                                    o=0;
                                                    break;
                                                end;
                                                o=u-u%1;
                                            until true;
                                            c[5]=o;
                                            c[4]=c[4]+c[5];
                                            u,S=c[7];
                                            repeat
                                                M=u%4294967296;
                                                if M~=M then
                                                    S=0;
                                                    break;
                                                end;
                                                S=M-M%1;
                                            until true;
                                            c[5]=S;
                                            c[V[e+1]]=I(c[5],p[e+2]);
                                            c[6]=G(c[z[e+3]]);
                                            e=z[e]-5+5;
                                        else
                                            c[5]=p[e+2];
                                            _=c[5];
                                            c[8]=E[e+1];
                                            _=c[8];
                                            c[7]=K(516668857,c[6]);
                                            local u,F=Z[e+1],c[7];
                                            local o,S=n(u,4294967295),n(F,4294967295);
                                            local M,s,w,h=n(o,65535),x(o,16),n(S,65535),x(S,16);
                                            S=n(M*w+L(n(M*h+s*w,65535),16),4294967295);
                                            u=nil;
                                            repeat
                                                F=S%4294967296;
                                                if F~=F then
                                                    u=0;
                                                    break;
                                                end;
                                                u=F-F%1;
                                            until true;
                                            c[5]=u;
                                            c[6]=I(f[e+1],c[6]);
                                            u,S,h=f[e+2],E[e],c[z[e]];
                                            M,o=n(S,4294967295),n(h,4294967295);
                                            F,s,h,w=n(M,65535),x(M,16),n(o,65535),x(o,16);
                                            S=n(F*h+L(n(F*w+s*h,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                F=S%4294967296;
                                                if F~=F then
                                                    h=0;
                                                    break;
                                                end;
                                                h=F-F%1;
                                            until true;
                                            c[u]=h;
                                            c[5]=c[5]+c[6];
                                            c[4]=c[4]+c[5];
                                            e=H[e+2]-2+2;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if Y>=6 then
                                if Y>=9 then
                                    if Y>=11 then
                                        if Y~=12 then
                                            D=N[z[e+1]];
                                            c[10]=D[4][D[6]];
                                            c[f[e+1]]=c[1]+c[10];
                                            local u,F=c[10];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[1]=F;
                                            local o,S,M=f[e+2],E[e+2],c[9];
                                            F,u=n(S,4294967295),n(M,4294967295);
                                            local s,w,h,q=n(F,65535),x(F,16),n(u,65535),x(u,16);
                                            M=n(s*h+L(n(s*q+w*h,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                h=M%4294967296;
                                                if h~=h then
                                                    F=0;
                                                    break;
                                                end;
                                                F=h-h%1;
                                            until true;
                                            c[o]=F;
                                            c[8]=I(E[e],c[8]);
                                            o,M=p[e+2],e+1;
                                            u,F=c[H[M]],n(o,4294967295);
                                            S,w,h=n(u,4294967295),n(F,65535),x(F,16);
                                            u,F=n(S,65535),x(S,16);
                                            s=n(w*u+L(n(w*F+h*u,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                q=s%4294967296;
                                                if q~=q then
                                                    h=0;
                                                    break;
                                                end;
                                                h=q-q%1;
                                            until true;
                                            c[8]=h;
                                            c[z[e+2]]=c[7]+c[8];
                                            e=z[e]-2+2;
                                        else
                                            y=z[e];
                                            e=H[e]+1;
                                            break;
                                        end;
                                    else
                                        if Y==10 then
                                            local u,F=c[4];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[4]=F;
                                            c[4]=I(c[4],Z[e+2]);
                                            c[f[e+1]]=c[3]+c[4];
                                            c[3]=p[e+1]+c[3];
                                            u,F=c[5];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[4]=F;
                                            c[f[e+4]]=I(c[f[e+2]],p[e+3]);
                                            local o,S,M=f[e+3],c[6];
                                            repeat
                                                u=S%4294967296;
                                                if u~=u then
                                                    M=0;
                                                    break;
                                                end;
                                                M=u-u%1;
                                            until true;
                                            c[o]=M;
                                            c[z[e]]=I(c[6],p[e]);
                                            o,M=p[e+2],c[6];
                                            u,S=n(o,4294967295),n(M,4294967295);
                                            local s,w,h,q=n(u,65535),x(u,16),n(S,65535),x(S,16);
                                            M=n(s*h+L(n(s*q+w*h,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                u=M%4294967296;
                                                if u~=u then
                                                    q=0;
                                                    break;
                                                end;
                                                q=u-u%1;
                                            until true;
                                            c[5]=q;
                                            c[V[e+4]]=c[4]+c[H[e+2]];
                                            h,u=c[7];
                                            repeat
                                                s=h%4294967296;
                                                if s~=s then
                                                    u=0;
                                                    break;
                                                end;
                                                u=s-s%1;
                                            until true;
                                            c[5]=u;
                                            c[H[e]]=I(c[5],Z[e+3]);
                                            c[z[e+1]]=G(c[z[e+4]]);
                                            S,q=E[e+3],e+1;
                                            u,s=c[H[q]],n(S,4294967295);
                                            q,F,w=n(u,4294967295),n(s,65535),x(s,16);
                                            S,s=n(q,65535),x(q,16);
                                            o=n(F*S+L(n(F*s+w*S,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                w=o%4294967296;
                                                if w~=w then
                                                    s=0;
                                                    break;
                                                end;
                                                s=w-w%1;
                                            until true;
                                            c[6]=s;
                                            e=H[e+4]-4+4;
                                        else
                                            _=c[8];
                                            c[f[e+1]]=c[f[e+2]]*c[V[e+2]];
                                            c[4]=z[e+2]*c[4];
                                            c[4]=H[e+1]-c[4];
                                            c[5]=c[V[e+1]]*c[z[e]];
                                            c[3],c[4]=c[6],c[V[e]];
                                            D=3;
                                            O,v,b=c[D],c[4],c[5];
                                            c[D]=O(v,b);
                                            c[7]=not c[3];
                                            c[1]=c[1]+Z[e+1];
                                            c[3]=E[e+2];
                                            _=c[3];
                                            e=H[e]-2+2;
                                        end;
                                    end;
                                else
                                    if Y<7 then
                                        e=z[e];
                                    else
                                        if Y==8 then
                                            D,O={...},f[e+1];
                                            P(D,1,3,O,c);
                                            c[f[e+2]]=I(E[e],Z[e+1]);
                                            c[3]=l[99];
                                            c[4]=l[102];
                                            c[5]=l[13];
                                            c[H[e+1]]=l[8];
                                            c[V[e]]=l[71];
                                            local u,F=c[3];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[3]=F;
                                            c[V[e+2]]=I(c[3],Z[e+2]);
                                            e=e+2;
                                        else
                                            local u,F,o=f[e+3],p[e],e+2;
                                            local S,M=c[f[o]],n(F,4294967295);
                                            local s,w,h=n(S,4294967295),n(M,65535),x(M,16);
                                            M,S=n(s,65535),x(s,16);
                                            F=n(w*M+L(n(w*S+h*M,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                S=F%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[u]=o;
                                            c[7]=Z[e+3]+c[8];
                                            c[9]=K(E[e+2],c[3]);
                                            w,o=p[e+1],c[9];
                                            u,S=n(w,4294967295),n(o,4294967295);
                                            w,s,F,M=n(u,65535),x(u,16),n(S,65535),x(S,16);
                                            u=n(w*F+L(n(w*M+s*F,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                s=u%4294967296;
                                                if s~=s then
                                                    h=0;
                                                    break;
                                                end;
                                                h=s-s%1;
                                            until true;
                                            c[8]=h;
                                            c[3]=n(p[e+2],c[f[e+1]]);
                                            o,M=Z[e],e+1;
                                            S,s=c[H[M]],n(o,4294967295);
                                            M,F,h=n(S,4294967295),n(s,65535),x(s,16);
                                            S,s=n(M,65535),x(M,16);
                                            M=n(F*S+L(n(F*s+h*S,65535),16),4294967295);
                                            S=nil;
                                            repeat
                                                w=M%4294967296;
                                                if w~=w then
                                                    S=0;
                                                    break;
                                                end;
                                                S=w-w%1;
                                            until true;
                                            c[3]=S;
                                            c[3]=c[8]+c[V[e+3]];
                                            c[H[e+3]]=c[7]+c[3];
                                            M,o=c[z[e+2]];
                                            repeat
                                                w=M%4294967296;
                                                if w~=w then
                                                    o=0;
                                                    break;
                                                end;
                                                o=w-w%1;
                                            until true;
                                            c[3]=o;
                                            c[8]=E[e];
                                            e=z[e+1]-3+3;
                                        end;
                                    end;
                                end;
                            else
                                if Y<3 then
                                    if Y<1 then
                                        i+=k;
                                        D=if k<=0 then i>=C else i<=C;
                                        if D then
                                            c[H[e]]=i;
                                            e=V[e];
                                        else
                                            e=z[e];
                                        end;
                                    else
                                        if Y==2 then
                                            c[10]=K(Z[e+2],c[9]);
                                            local u,F,o=f[e+1],p[e+1],c[10];
                                            local S,M=n(F,4294967295),n(o,4294967295);
                                            local F,s,w,h=n(S,65535),x(S,16),n(M,65535),x(M,16);
                                            o=n(F*w+L(n(F*h+s*w,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                M=o%4294967296;
                                                if M~=M then
                                                    F=0;
                                                    break;
                                                end;
                                                F=M-M%1;
                                            until true;
                                            c[u]=F;
                                            c[10]=E[e+1];
                                            _=c[10];
                                            c[9]=I(p[e],c[f[e+2]]);
                                            F,u=Z[e+1],c[H[e]];
                                            M,h=n(F,4294967295),n(u,4294967295);
                                            o,F,s,u=n(M,65535),x(M,16),n(h,65535),x(h,16);
                                            h=n(o*s+L(n(o*u+F*s,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                S=h%4294967296;
                                                if S~=S then
                                                    F=0;
                                                    break;
                                                end;
                                                F=S-S%1;
                                            until true;
                                            c[9]=F;
                                            c[8]=c[V[e+2]]+c[9];
                                            c[5]=c[H[e+2]]+c[8];
                                            e=z[e]-2+2;
                                        else
                                            c[f[e+1]]=c[9]+c[f[e+2]];
                                            c[8]=c[8]+c[H[e+1]];
                                            local u,F=c[8];
                                            repeat
                                                local o=u%4294967296;
                                                if o~=o then
                                                    F=0;
                                                    break;
                                                end;
                                                F=o-o%1;
                                            until true;
                                            c[8]=F;
                                            c[3]=c[3]+Z[e];
                                            u,F=p[e+1],c[3];
                                            local o,S=n(u,4294967295),n(F,4294967295);
                                            local M,s,w,h=n(o,65535),x(o,16),n(S,65535),x(S,16);
                                            F=n(M*w+L(n(M*h+s*w,65535),16),4294967295);
                                            S=nil;
                                            repeat
                                                h=F%4294967296;
                                                if h~=h then
                                                    S=0;
                                                    break;
                                                end;
                                                S=h-h%1;
                                            until true;
                                            c[10]=S;
                                            c[H[e+2]]=Z[e+1]+c[10];
                                            c[11]=K(328974597,c[3]);
                                            w,s=p[e],c[11];
                                            o,S=n(w,4294967295),n(s,4294967295);
                                            M,h,F,w=n(o,65535),x(o,16),n(S,65535),x(S,16);
                                            s=n(M*F+L(n(M*w+h*F,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                S=s%4294967296;
                                                if S~=S then
                                                    o=0;
                                                    break;
                                                end;
                                                o=S-S%1;
                                            until true;
                                            c[10]=o;
                                            c[3]=I(328974597,c[3]);
                                            u,w=E[e],e+2;
                                            s,M=c[z[w]],n(u,4294967295);
                                            o,h,u=n(s,4294967295),n(M,65535),x(M,16);
                                            w,s=n(o,65535),x(o,16);
                                            F=n(h*w+L(n(h*s+u*w,65535),16),4294967295);
                                            h=nil;
                                            repeat
                                                M=F%4294967296;
                                                if M~=M then
                                                    h=0;
                                                    break;
                                                end;
                                                h=M-M%1;
                                            until true;
                                            c[3]=h;
                                            e=V[e+2]-2+2;
                                        end;
                                    end;
                                else
                                    if Y>=4 then
                                        if Y~=5 then
                                            e=if c[V[e]]then H[e]else z[e];
                                        else
                                            local u,F,o=H[e],I(z[e],(n(I(_,(n(x(_,29),7))),536870911))),Q[5];
                                            local S=I(o[u],203489886);
                                            o[u]=S;
                                            o,u=Q[4],S+1;
                                            S=T(o,u);
                                            local Q,M;
                                            if S<128 then
                                                Q,M=S,u+1;
                                            else
                                                local s=T(o,u+1);
                                                if s<128 then
                                                    Q,M=(S-128)*128+s,u+2;
                                                else
                                                    local w=T(o,u+2);
                                                    if w<128 then
                                                        Q,M=(S-128)*16384+(s-128)+w*128,u+3;
                                                    else
                                                        local h=T(o,u+3);
                                                        Q,M=(S-128)*128+(s-128)*16384+(w-128)+h%128*2097152+(h-h%128)*2097152,u+4;
                                                    end;
                                                end;
                                            end;
                                            S,u=F*16843009,M+Q;
                                            local s=u-Q%4;
                                            for Q=M,s-1,4 do
                                                j(o,Q,(I(d(o,Q),S)));
                                            end;
                                            for Q=s,u-1,1 do
                                                m(o,Q,(I(T(o,Q),F)));
                                            end;
                                            H[e]=110;
                                            z[e]=184;
                                            V[e]=86;
                                            f[e]=29;
                                        end;
                                    else
                                        local Q,u=c[5];
                                        repeat
                                            local T=Q%4294967296;
                                            if T~=T then
                                                u=0;
                                                break;
                                            end;
                                            u=T-T%1;
                                        until true;
                                        c[5]=u;
                                        c[10]=c[3]+E[e+2];
                                        u,Q=c[10],n(467352396,4294967295);
                                        local T,j,d=n(u,4294967295),n(Q,65535),x(Q,16);
                                        u,Q=n(T,65535),x(T,16);
                                        T=n(j*u+L(n(j*Q+d*u,65535),16),4294967295);
                                        j=nil;
                                        repeat
                                            u=T%4294967296;
                                            if u~=u then
                                                j=0;
                                                break;
                                            end;
                                            j=u-u%1;
                                        until true;
                                        c[9]=j;
                                        c[8]=Z[e+2]+c[9];
                                        D=N[V[e+1]];
                                        c[12]=D[4][D[6]];
                                        c[f[e+3]]=c[1]+c[12];
                                        u,j,T=f[e+2],c[f[e+1]];
                                        repeat
                                            Q=j%4294967296;
                                            if Q~=Q then
                                                T=0;
                                                break;
                                            end;
                                            T=Q-Q%1;
                                        until true;
                                        c[u]=T;
                                        c[z[e]]=K(E[e+3],c[10]);
                                        Q,j=Z[e+1],c[11];
                                        d,u=n(Q,4294967295),n(j,4294967295);
                                        local j,m,F,o=n(d,65535),x(d,16),n(u,65535),x(u,16);
                                        u=n(j*F+L(n(j*o+m*F,65535),16),4294967295);
                                        m=nil;
                                        repeat
                                            T=u%4294967296;
                                            if T~=T then
                                                m=0;
                                                break;
                                            end;
                                            m=T-T%1;
                                        until true;
                                        c[9]=m;
                                        c[z[e+3]]=I(p[e],c[10]);
                                        T,F=c[10],n(467352397,4294967295);
                                        j,Q,o=n(T,4294967295),n(F,65535),x(F,16);
                                        d,T=n(j,65535),x(j,16);
                                        j=n(Q*d+L(n(Q*T+o*d,65535),16),4294967295);
                                        u=nil;
                                        repeat
                                            F=j%4294967296;
                                            if F~=F then
                                                u=0;
                                                break;
                                            end;
                                            u=F-F%1;
                                        until true;
                                        c[10]=u;
                                        c[H[e+1]]=c[V[e+2]]+c[V[e+3]];
                                        e=H[e]-3+3;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if Y<40 then
                            if Y>=33 then
                                if Y<36 then
                                    if Y<34 then
                                        c[3]=W[Z[e+1]];
                                        c[3]=c[3](c[27]);
                                        c[f[e+2]]=E[e+1];
                                        _=c[f[e+1]];
                                        c[3]=c[3]~=E[e+2];
                                        c[V[e+1]]=E[e];
                                        _=c[4];
                                        e=(if c[V[e+2]]then z[e]-2 else V[e]-2)+2;
                                    else
                                        if Y==35 then
                                            D,O,v,b=H[e],V[e],z[e],I(_,n(x(_,14),262143),(n(x(_,28),15)));
                                            r=D<16384 and 7 or(D<2097152 and 14 or 21);
                                            X,a=x(D,r),n(D,L(1,r)-1);
                                            V[e]=I(O,101,(n(x(b,14),127)));
                                            H[e]=I(a,60,(n(b,127)));
                                            f[e]=I(X,59,(n(x(b,21),127)));
                                            z[e]=I(v,7,(n(x(b,7),127)));
                                            e=e-1;
                                        else
                                            c[8]=c[3]+Z[e];
                                            local Q,u=E[e+1],c[8];
                                            local T,j=n(Q,4294967295),n(u,4294967295);
                                            local u,d,m,F=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            Q=n(u*m+L(n(u*F+d*m,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                T=Q%4294967296;
                                                if T~=T then
                                                    F=0;
                                                    break;
                                                end;
                                                F=T-T%1;
                                            until true;
                                            c[7]=F;
                                            c[f[e+1]]=E[e]+c[f[e+2]];
                                            c[9]=K(p[e],c[8]);
                                            c[10]=c[1]+386228954;
                                            c[10]=c[10]~=428304505;
                                            e=(if c[10]then H[e+2]-2 else z[e+1]-2)+2;
                                        end;
                                    end;
                                else
                                    if Y<38 then
                                        if Y~=37 then
                                            local Q,u=p[e+3],c[7];
                                            local T,j=n(Q,4294967295),n(u,4294967295);
                                            local d,m,F,o=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            T=n(d*F+L(n(d*o+m*F,65535),16),4294967295);
                                            j=nil;
                                            repeat
                                                o=T%4294967296;
                                                if o~=o then
                                                    j=0;
                                                    break;
                                                end;
                                                j=o-o%1;
                                            until true;
                                            c[5]=j;
                                            c[6]=I(E[e+2],c[6]);
                                            o,d,m=f[e+3],E[e+1],c[6];
                                            T,j=n(d,4294967295),n(m,4294967295);
                                            u,Q,F,d=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            j=n(u*F+L(n(u*d+Q*F,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                u=j%4294967296;
                                                if u~=u then
                                                    d=0;
                                                    break;
                                                end;
                                                d=u-u%1;
                                            until true;
                                            c[o]=d;
                                            c[5]=c[5]+c[6];
                                            c[4]=c[4]+c[5];
                                            o,T=c[f[e+1]];
                                            repeat
                                                u=o%4294967296;
                                                if u~=u then
                                                    T=0;
                                                    break;
                                                end;
                                                T=u-u%1;
                                            until true;
                                            c[4]=T;
                                            c[7]=c[f[e+2]]+p[e+2];
                                            Q,F=Z[e+3],c[7];
                                            j,d=n(Q,4294967295),n(F,4294967295);
                                            F,m,T,Q=n(j,65535),x(j,16),n(d,65535),x(d,16);
                                            u=n(F*T+L(n(F*Q+m*T,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                o=u%4294967296;
                                                if o~=o then
                                                    d=0;
                                                    break;
                                                end;
                                                d=o-o%1;
                                            until true;
                                            c[6]=d;
                                            c[5]=E[e]+c[H[e+3]];
                                            c[8]=K(447593197,c[z[e+2]]);
                                            e=z[e+1]-3+3;
                                        else
                                            c[6]=W[E[e+1]];
                                            c[f[e+1]]=l[99];
                                            c[f[e+2]]=l[V[e+1]];
                                            c[5]=l[H[e]];
                                            c[8]=l[z[e+1]];
                                            c[9]=l[V[e]];
                                            local Q,u=c[3];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[3]=u;
                                            c[z[e+2]]=c[1]+p[e+2];
                                            Q,u=c[12];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[1]=u;
                                            e=H[e+2]-2+2;
                                        end;
                                    else
                                        if Y~=39 then
                                            c[8]=c[8]+c[9];
                                            local Q,u=c[8];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[8]=u;
                                            c[3]=c[3]+480746739;
                                            Q,u=Z[e+1],c[3];
                                            local T,j=n(Q,4294967295),n(u,4294967295);
                                            local d,m,F,o=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            Q=n(d*F+L(n(d*o+m*F,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                u=Q%4294967296;
                                                if u~=u then
                                                    F=0;
                                                    break;
                                                end;
                                                F=u-u%1;
                                            until true;
                                            c[10]=F;
                                            c[9]=p[e+1]+c[f[e+2]];
                                            c[11]=K(103318185,c[3]);
                                            d,m=p[e+2],e+1;
                                            j,u=c[f[m]],n(d,4294967295);
                                            F,T,Q=n(j,4294967295),n(u,65535),x(u,16);
                                            d,o=n(F,65535),x(F,16);
                                            j=n(T*d+L(n(T*o+Q*d,65535),16),4294967295);
                                            T=nil;
                                            repeat
                                                Q=j%4294967296;
                                                if Q~=Q then
                                                    T=0;
                                                    break;
                                                end;
                                                T=Q-Q%1;
                                            until true;
                                            c[10]=T;
                                            c[H[e+1]]=n(103318185,c[3]);
                                            o,u=Z[e+2],c[3];
                                            d,Q=n(o,4294967295),n(u,4294967295);
                                            u,o,F,T=n(d,65535),x(d,16),n(Q,65535),x(Q,16);
                                            d=n(u*F+L(n(u*T+o*F,65535),16),4294967295);
                                            m=nil;
                                            repeat
                                                T=d%4294967296;
                                                if T~=T then
                                                    m=0;
                                                    break;
                                                end;
                                                m=T-T%1;
                                            until true;
                                            c[3]=m;
                                            c[H[e]]=c[H[e+2]]+c[3];
                                            e=z[e]-2+2;
                                        else
                                            r,D=31,28;
                                            c[4]=W[Z[e]][p[e]];
                                            c[3]=W[p[e+1]][Z[e+2]];
                                            c[f[e+2]]=5;
                                            c[28]=c[f[e+1]];
                                            O=c[D];
                                            v,c[D]=1,O(c[29],c[30]);
                                            c[5]=N[H[e+1]];
                                            D,O=V[e+2],c[5];
                                            c[D+1]=O;
                                            O,c[D]=2,O[E[e]];
                                            c[3]=c[31];
                                            D=31;
                                            c[31]=c[3];
                                            b,c[D]=29,R(c[D](B(c,32,33)));
                                            c[29],c[30]=c[4],c[28];
                                            X,D=c[r],29;
                                            a=X.n;
                                            U=O+a-1;
                                            X.n=U;
                                            P(X,1,a,O,X);
                                            P(c,30,30,1,X);
                                            a=R(c[D](B(X,1,X.n)));
                                            P(a,1,v,D,c);
                                            i+=k;
                                            D=if k<=0 then i>=C else i<=C;
                                            if D then
                                                c[33]=i;
                                                e=z[e+1]-2;
                                            else
                                                e=H[e+2]-2;
                                            end;
                                            e=e+2;
                                        end;
                                    end;
                                end;
                            else
                                if Y<30 then
                                    if Y<28 then
                                        local Q,u,T=f[e+1],c[4];
                                        repeat
                                            local j=u%4294967296;
                                            if j~=j then
                                                T=0;
                                                break;
                                            end;
                                            T=j-j%1;
                                        until true;
                                        c[Q]=T;
                                        c[7]=c[3]+f[e+3];
                                        T,u=E[e+2],c[7];
                                        local j,d=n(T,4294967295),n(u,4294967295);
                                        local m,F,o,S=n(j,65535),x(j,16),n(d,65535),x(d,16);
                                        d=n(m*o+L(n(m*S+F*o,65535),16),4294967295);
                                        S=nil;
                                        repeat
                                            T=d%4294967296;
                                            if T~=T then
                                                S=0;
                                                break;
                                            end;
                                            S=T-T%1;
                                        until true;
                                        c[6]=S;
                                        c[5]=p[e+2]+c[6];
                                        c[8]=K(E[e],c[7]);
                                        m,u=Z[e],e+2;
                                        o,T=c[f[u]],n(m,4294967295);
                                        Q,S,d=n(o,4294967295),n(T,65535),x(T,16);
                                        u,F=n(Q,65535),x(Q,16);
                                        j=n(S*u+L(n(S*F+d*u,65535),16),4294967295);
                                        F=nil;
                                        repeat
                                            o=j%4294967296;
                                            if o~=o then
                                                F=0;
                                                break;
                                            end;
                                            F=o-o%1;
                                        until true;
                                        c[6]=F;
                                        c[H[e+3]]=n(Z[e+3],c[7]);
                                        m,F=Z[e+1],c[7];
                                        o,u=n(m,4294967295),n(F,4294967295);
                                        m,T,j,d=n(o,65535),x(o,16),n(u,65535),x(u,16);
                                        F=n(m*j+L(n(m*d+T*j,65535),16),4294967295);
                                        T=nil;
                                        repeat
                                            m=F%4294967296;
                                            if m~=m then
                                                T=0;
                                                break;
                                            end;
                                            T=m-m%1;
                                        until true;
                                        c[7]=T;
                                        c[V[e+1]]=c[6]+c[V[e+3]];
                                        c[5]=c[5]+c[6];
                                        m,d=c[5];
                                        repeat
                                            S=m%4294967296;
                                            if S~=S then
                                                d=0;
                                                break;
                                            end;
                                            d=S-S%1;
                                        until true;
                                        c[5]=d;
                                        e=e+3;
                                    else
                                        if Y~=29 then
                                            c[f[e+2]]=c[9]+c[3];
                                            local Q,u=c[3];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[3]=u;
                                            c[8]=c[8]*67108864;
                                            c[f[e+1]]=c[8]+c[3];
                                            c[3]=c[f[e+3]]/p[e+3];
                                            c[3]=z[e+2]+c[3];
                                            c[5]=c[5]-H[e+3];
                                            c[5]=H[e]^c[5];
                                            c[3]=c[3]*c[5];
                                            c[4]=2*c[4];
                                            c[4]=z[e+1]-c[4];
                                            c[5]=c[z[e]]*c[3];
                                            D=z[e+3];
                                            c[D],D,c[D+1]=c[6],3,c[26];
                                            O,v,b=c[D],c[4],c[5];
                                            c[D]=O(v,b);
                                            c[7]=not c[3];
                                            c[1]=c[1]+E[e+1];
                                            c[3]=p[e];
                                            _=c[3];
                                            e=(if c[7]then H[e+2]-3 else V[e+1]-3)+3;
                                        else
                                        end;
                                    end;
                                else
                                    if Y>=31 then
                                        if Y==32 then
                                            c[4]=2*c[4];
                                            c[f[e+1]]=1-c[4];
                                            c[3]=c[4]*c[V[e+1]];
                                            c[7]=c[H[e+1]]~=c[3];
                                            e=(if c[7]then z[e+1]-1 else V[e]-1)+1;
                                        else
                                            local Q,u=E[e+1],c[6];
                                            local T,j=n(Q,4294967295),n(u,4294967295);
                                            local d,m,F,o=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            j=n(d*F+L(n(d*o+m*F,65535),16),4294967295);
                                            o=nil;
                                            repeat
                                                F=j%4294967296;
                                                if F~=F then
                                                    o=0;
                                                    break;
                                                end;
                                                o=F-F%1;
                                            until true;
                                            c[6]=o;
                                            c[7]=Z[e+3];
                                            _=c[7];
                                            c[f[e+1]]=c[f[e+3]]+c[6];
                                            c[f[e+4]]=c[4]+c[5];
                                            c[f[e+2]]=c[3]+c[4];
                                            Q,F=c[V[e+2]];
                                            repeat
                                                d=Q%4294967296;
                                                if d~=d then
                                                    F=0;
                                                    break;
                                                end;
                                                F=d-d%1;
                                            until true;
                                            c[3]=F;
                                            c[6]=c[3]+p[e+1];
                                            d,Q,j=V[e],E[e+4],c[z[e]];
                                            m,T=n(Q,4294967295),n(j,4294967295);
                                            Q,o,j,u=n(m,65535),x(m,16),n(T,65535),x(T,16);
                                            F=n(Q*j+L(n(Q*u+o*j,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                u=F%4294967296;
                                                if u~=u then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=u-u%1;
                                            until true;
                                            c[d]=Q;
                                            c[4]=p[e+4]+c[5];
                                            D=N[z[e+1]];
                                            c[5]=D[4][D[6]];
                                            c[5]=c[1]+c[5];
                                            T,d,o=H[e+3],c[5];
                                            repeat
                                                u=d%4294967296;
                                                if u~=u then
                                                    o=0;
                                                    break;
                                                end;
                                                o=u-u%1;
                                            until true;
                                            c[T]=o;
                                            c[7]=K(E[e+2],c[6]);
                                            e=V[e+3]-4+4;
                                        end;
                                    else
                                        D=N[z[e]];
                                        c[5]=D[4][D[6]];
                                        c[5]=c[1]+c[f[e+2]];
                                        local Q,u=c[5];
                                        repeat
                                            local T=Q%4294967296;
                                            if T~=T then
                                                u=0;
                                                break;
                                            end;
                                            u=T-T%1;
                                        until true;
                                        c[1]=u;
                                        c[3]=c[3]+c[4];
                                        u,Q=c[f[e+3]];
                                        repeat
                                            local T=u%4294967296;
                                            if T~=T then
                                                Q=0;
                                                break;
                                            end;
                                            Q=T-T%1;
                                        until true;
                                        c[3]=Q;
                                        c[8]=c[3]+E[e+1];
                                        local T,j,d=f[e+1],c[8],n(526886325,4294967295);
                                        local m,F,o=n(j,4294967295),n(d,65535),x(d,16);
                                        Q,u=n(m,65535),x(m,16);
                                        j=n(F*Q+L(n(F*u+o*Q,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            m=j%4294967296;
                                            if m~=m then
                                                d=0;
                                                break;
                                            end;
                                            d=m-m%1;
                                        until true;
                                        c[T]=d;
                                        c[4]=Z[e+1]+c[5];
                                        c[9]=K(E[e],c[H[e+2]]);
                                        d,m=p[e+2],e+3;
                                        Q,j=c[z[m]],n(d,4294967295);
                                        u,m,o=n(Q,4294967295),n(j,65535),x(j,16);
                                        d,T=n(u,65535),x(u,16);
                                        F=n(m*d+L(n(m*T+o*d,65535),16),4294967295);
                                        T=nil;
                                        repeat
                                            u=F%4294967296;
                                            if u~=u then
                                                T=0;
                                                break;
                                            end;
                                            T=u-u%1;
                                        until true;
                                        c[5]=T;
                                        c[8]=n(Z[e+2],c[8]);
                                        Q,j,F=H[e+3],p[e+3],c[8];
                                        m,u=n(j,4294967295),n(F,4294967295);
                                        F,T,d,o=n(m,65535),x(m,16),n(u,65535),x(u,16);
                                        m=n(F*d+L(n(F*o+T*d,65535),16),4294967295);
                                        F=nil;
                                        repeat
                                            o=m%4294967296;
                                            if o~=o then
                                                F=0;
                                                break;
                                            end;
                                            F=o-o%1;
                                        until true;
                                        c[Q]=F;
                                        c[5]=c[V[e+1]]+c[V[e]];
                                        c[4]=c[4]+c[5];
                                        e=e+3;
                                    end;
                                end;
                            end;
                        else
                            if Y<47 then
                                if Y<43 then
                                    if Y<41 then
                                        c[f[e+1]]=I(c[5],E[e]);
                                        local Q,u=p[e+2],c[5];
                                        local T,j=n(Q,4294967295),n(u,4294967295);
                                        local d,m,F,o=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                        u=n(d*F+L(n(d*o+m*F,65535),16),4294967295);
                                        Q=nil;
                                        repeat
                                            T=u%4294967296;
                                            if T~=T then
                                                Q=0;
                                                break;
                                            end;
                                            Q=T-T%1;
                                        until true;
                                        c[4]=Q;
                                        T,F=c[8];
                                        repeat
                                            d=T%4294967296;
                                            if d~=d then
                                                F=0;
                                                break;
                                            end;
                                            F=d-d%1;
                                        until true;
                                        c[8]=F;
                                        c[8]=I(c[8],Z[e]);
                                        c[4]=c[4]+c[8];
                                        m,Q=c[9];
                                        repeat
                                            u=m%4294967296;
                                            if u~=u then
                                                Q=0;
                                                break;
                                            end;
                                            Q=u-u%1;
                                        until true;
                                        c[8]=Q;
                                        c[8]=I(c[f[e+2]],Z[e+2]);
                                        c[5]=G(c[5]);
                                        d,j=p[e+1],c[5];
                                        T,Q=n(d,4294967295),n(j,4294967295);
                                        o,F,m,j=n(T,65535),x(T,16),n(Q,65535),x(Q,16);
                                        Q=n(o*m+L(n(o*j+F*m,65535),16),4294967295);
                                        F=nil;
                                        repeat
                                            o=Q%4294967296;
                                            if o~=o then
                                                F=0;
                                                break;
                                            end;
                                            F=o-o%1;
                                        until true;
                                        c[5]=F;
                                        c[5]=c[z[e+1]]+c[H[e+1]];
                                        c[4]=c[4]+c[V[e]];
                                        e=H[e+2]-2+2;
                                    else
                                        if Y~=42 then
                                            _=c[f[e+2]];
                                            c[6]=c[6]*f[e+1];
                                            c[H[e+2]]=c[z[e+2]]+c[3];
                                            c[3]=c[3]/p[e];
                                            c[3]=1+c[z[e]];
                                            c[H[e]]=c[5]-1023;
                                            c[5]=2^c[5];
                                            c[3]=c[3]*c[5];
                                            c[4]=2*c[H[e+1]];
                                            c[4]=1-c[4];
                                            c[3]=c[4]*c[3];
                                            e=V[e+1]-2+2;
                                        else
                                            c[V[e]]=c[27]~=c[3];
                                            e=if c[7]then z[e]else H[e];
                                        end;
                                    end;
                                else
                                    if Y<45 then
                                        if Y~=44 then
                                            O,D=(I(z[e],(n(I(_,(n(x(_,29),7))),536870911)))),H[e]+1;
                                            for Q=1,V[e],1 do
                                                O=n(I(O,(L(O,13))),536870911);
                                                O=I(O,(x(O,13)));
                                                O=n(I(O,(L(O,14))),536870911);
                                                H[D]=I(H[D],(n(x(O,0),127)));
                                                z[D]=I(z[D],(n(x(O,7),127)));
                                                V[D]=I(V[D],(n(x(O,14),127)));
                                                f[D]=I(f[D],(n(x(O,21),127)));
                                                D=D+1;
                                            end;
                                            f[e]=29;
                                        else
                                            c[f[e+2]]=I(c[3],E[e+2]);
                                            local Q,u=c[4];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[4]=u;
                                            c[4]=I(c[4],Z[e]);
                                            c[3]=c[3]+c[4];
                                            c[4]=p[e];
                                            _=c[4];
                                            c[f[e+1]]=Z[e+2]+c[H[e+1]];
                                            Q,u=c[z[e+1]];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[5]=u;
                                            e=V[e+1]-2+2;
                                        end;
                                    else
                                        if Y==46 then
                                            c[6]=W[p[e]];
                                            c[f[e+2]]=l[99];
                                            c[f[e+1]]=l[V[e+1]];
                                            c[H[e+1]]=l[13];
                                            c[z[e+1]]=l[8];
                                            c[9]=l[71];
                                            local l,Q=c[3];
                                            repeat
                                                local u=l%4294967296;
                                                if u~=u then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=u-u%1;
                                            until true;
                                            c[3]=Q;
                                            c[3]=I(c[3],Z[e+2]);
                                            l,Q=c[4];
                                            repeat
                                                local u=l%4294967296;
                                                if u~=u then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=u-u%1;
                                            until true;
                                            c[4]=Q;
                                            c[H[e+2]]=I(c[4],p[e+2]);
                                            e=z[e]-2+2;
                                        else
                                            local l,Q,u=f[e+4],c[4];
                                            repeat
                                                local T=Q%4294967296;
                                                if T~=T then
                                                    u=0;
                                                    break;
                                                end;
                                                u=T-T%1;
                                            until true;
                                            c[l]=u;
                                            c[f[e+2]]=c[3]+Z[e+1];
                                            u,Q=p[e+2],c[9];
                                            local T,j=n(u,4294967295),n(Q,4294967295);
                                            local Q,d,m,G=n(T,65535),x(T,16),n(j,65535),x(j,16);
                                            u=n(Q*m+L(n(Q*G+d*m,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                G=u%4294967296;
                                                if G~=G then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=G-G%1;
                                            until true;
                                            c[8]=Q;
                                            c[f[e+1]]=Z[e+2]+c[8];
                                            c[10]=K(E[e+1],c[f[e+3]]);
                                            m,j=E[e+2],c[10];
                                            u,d=n(m,4294967295),n(j,4294967295);
                                            m,T,j,Q=n(u,65535),x(u,16),n(d,65535),x(d,16);
                                            G=n(m*j+L(n(m*Q+T*j,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                d=G%4294967296;
                                                if d~=d then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=d-d%1;
                                            until true;
                                            c[8]=Q;
                                            c[H[e+3]]=p[e+4];
                                            _=c[V[e]];
                                            c[9]=n(p[e+3],c[9]);
                                            m,T=E[e],e+4;
                                            d,G=c[z[T]],n(m,4294967295);
                                            l,u,m=n(d,4294967295),n(G,65535),x(G,16);
                                            j,T=n(l,65535),x(l,16);
                                            G=n(u*j+L(n(u*T+m*j,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                m=G%4294967296;
                                                if m~=m then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=m-m%1;
                                            until true;
                                            c[9]=Q;
                                            c[8]=c[8]+c[9];
                                            e=H[e+4]-4+4;
                                        end;
                                    end;
                                end;
                            else
                                if Y>=50 then
                                    if Y>=52 then
                                        if Y~=53 then
                                            local l,Q=Z[e+1],e+2;
                                            local u,T=c[f[Q]],n(l,4294967295);
                                            local j,d,m=n(u,4294967295),n(T,65535),x(T,16);
                                            l,u=n(j,65535),x(j,16);
                                            j=n(d*l+L(n(d*u+m*l,65535),16),4294967295);
                                            T=nil;
                                            repeat
                                                Q=j%4294967296;
                                                if Q~=Q then
                                                    T=0;
                                                    break;
                                                end;
                                                T=Q-Q%1;
                                            until true;
                                            c[6]=T;
                                            c[f[e+1]]=I(f[e+3],c[7]);
                                            m,d=p[e+2],c[7];
                                            j,l=n(m,4294967295),n(d,4294967295);
                                            d,m,T,u=n(j,65535),x(j,16),n(l,65535),x(l,16);
                                            l=n(d*T+L(n(d*u+m*T,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                u=l%4294967296;
                                                if u~=u then
                                                    d=0;
                                                    break;
                                                end;
                                                d=u-u%1;
                                            until true;
                                            c[7]=d;
                                            c[z[e+2]]=c[6]+c[z[e+3]];
                                            c[5]=c[5]+c[V[e+1]];
                                            u,T=c[H[e+1]];
                                            repeat
                                                j=u%4294967296;
                                                if j~=j then
                                                    T=0;
                                                    break;
                                                end;
                                                T=j-j%1;
                                            until true;
                                            c[5]=T;
                                            D=N[V[e+3]];
                                            c[9]=D[4][D[6]];
                                            c[V[e]]=c[9]+207529716;
                                            c[9]=c[9]==116465696;
                                            e=(if c[H[e+2]]then H[e+3]-3 else z[e]-3)+3;
                                        else
                                            c[8]=c[3]+E[e+3];
                                            local l,Q=E[e+4],c[8];
                                            local u,T=n(l,4294967295),n(Q,4294967295);
                                            local j,d,m,G=n(u,65535),x(u,16),n(T,65535),x(T,16);
                                            T=n(j*m+L(n(j*G+d*m,65535),16),4294967295);
                                            l=nil;
                                            repeat
                                                G=T%4294967296;
                                                if G~=G then
                                                    l=0;
                                                    break;
                                                end;
                                                l=G-G%1;
                                            until true;
                                            c[7]=l;
                                            c[f[e+2]]=Z[e+4]+c[f[e+4]];
                                            c[9]=K(Z[e+2],c[8]);
                                            m,j,Q=f[e+1],Z[e+1],c[9];
                                            u,G=n(j,4294967295),n(Q,4294967295);
                                            Q,j,l,d=n(u,65535),x(u,16),n(G,65535),x(G,16);
                                            G=n(Q*l+L(n(Q*d+j*l,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                Q=G%4294967296;
                                                if Q~=Q then
                                                    d=0;
                                                    break;
                                                end;
                                                d=Q-Q%1;
                                            until true;
                                            c[m]=d;
                                            c[8]=n(p[e+1],c[8]);
                                            j,m=p[e+3],c[8];
                                            G,d=n(j,4294967295),n(m,4294967295);
                                            u,m,j,l=n(G,65535),x(G,16),n(d,65535),x(d,16);
                                            Q=n(u*j+L(n(u*l+m*j,65535),16),4294967295);
                                            l=nil;
                                            repeat
                                                j=Q%4294967296;
                                                if j~=j then
                                                    l=0;
                                                    break;
                                                end;
                                                l=j-j%1;
                                            until true;
                                            c[8]=l;
                                            c[7]=c[7]+c[f[e+3]];
                                            c[6]=c[z[e]]+c[z[e+3]];
                                            d,u=c[6];
                                            repeat
                                                j=d%4294967296;
                                                if j~=j then
                                                    u=0;
                                                    break;
                                                end;
                                                u=j-j%1;
                                            until true;
                                            c[6]=u;
                                            c[V[e]]=c[3]+E[e+2];
                                            e=H[e]-4+4;
                                        end;
                                    else
                                        if Y~=51 then
                                            c[3]=W[p[e]];
                                            c[3]=c[3](c[26]);
                                        else
                                            c[6]=c[6]+c[f[e+2]];
                                            local l,Q=c[6];
                                            repeat
                                                local u=l%4294967296;
                                                if u~=u then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=u-u%1;
                                            until true;
                                            c[6]=Q;
                                            c[8]=Z[e+2];
                                            _=c[f[e+1]];
                                            c[V[e]]=c[3]+Z[e];
                                            l,Q=E[e+1],c[3];
                                            local u,T=n(l,4294967295),n(Q,4294967295);
                                            local l,j,d,m=n(u,65535),x(u,16),n(T,65535),x(T,16);
                                            T=n(l*d+L(n(l*m+j*d,65535),16),4294967295);
                                            m=nil;
                                            repeat
                                                u=T%4294967296;
                                                if u~=u then
                                                    m=0;
                                                    break;
                                                end;
                                                m=u-u%1;
                                            until true;
                                            c[8]=m;
                                            c[7]=E[e+2]+c[V[e+1]];
                                            c[V[e+2]]=K(94670292,c[3]);
                                            T,m=c[H[e]],n(2,4294967295);
                                            u,d,Q=n(T,4294967295),n(m,65535),x(m,16);
                                            m,T=n(u,65535),x(u,16);
                                            u=n(d*m+L(n(d*T+Q*m,65535),16),4294967295);
                                            l=nil;
                                            repeat
                                                T=u%4294967296;
                                                if T~=T then
                                                    l=0;
                                                    break;
                                                end;
                                                l=T-T%1;
                                            until true;
                                            c[3]=l;
                                            e=z[e+1]-2+2;
                                        end;
                                    end;
                                else
                                    if Y<48 then
                                        local l,Q,u=f[e+1],E[e+3],e+3;
                                        local T,j=c[f[u]],n(Q,4294967295);
                                        local d,m,K=n(T,4294967295),n(j,65535),x(j,16);
                                        Q,u=n(d,65535),x(d,16);
                                        d=n(m*Q+L(n(m*u+K*Q,65535),16),4294967295);
                                        K=nil;
                                        repeat
                                            j=d%4294967296;
                                            if j~=j then
                                                K=0;
                                                break;
                                            end;
                                            K=j-j%1;
                                        until true;
                                        c[l]=K;
                                        c[5]=c[5]+c[f[e+2]];
                                        c[H[e]]=c[z[e+2]]+c[5];
                                        K,u=c[4];
                                        repeat
                                            m=K%4294967296;
                                            if m~=m then
                                                u=0;
                                                break;
                                            end;
                                            u=m-m%1;
                                        until true;
                                        c[4]=u;
                                        c[9]=c[3]+p[e];
                                        T,l=p[e+3],c[9];
                                        u,K=n(T,4294967295),n(l,4294967295);
                                        m,T,Q,j=n(u,65535),x(u,16),n(K,65535),x(K,16);
                                        u=n(m*Q+L(n(m*j+T*Q,65535),16),4294967295);
                                        l=nil;
                                        repeat
                                            K=u%4294967296;
                                            if K~=K then
                                                l=0;
                                                break;
                                            end;
                                            l=K-K%1;
                                        until true;
                                        c[8]=l;
                                        c[5]=p[e+1]+c[z[e+1]];
                                        c[11]=E[e+2];
                                        _=c[11];
                                        e=H[e+1]-3+3;
                                    else
                                        if Y==49 then
                                            c[3]=c[3]+E[e+1];
                                            c[f[e+1]]=c[7]+c[3];
                                            local l,Q=c[f[e+2]];
                                            repeat
                                                local Y=l%4294967296;
                                                if Y~=Y then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=Y-Y%1;
                                            until true;
                                            c[3]=Q;
                                            c[6]=c[f[e+3]]*V[e+2];
                                            c[3]=c[z[e]]+c[3];
                                            c[3]=c[3]/p[e];
                                            c[3]=H[e+3]+c[V[e+1]];
                                            c[z[e+2]]=c[5]-1023;
                                            c[5]=2^c[5];
                                            c[3]=c[V[e+3]]*c[5];
                                            D=N[z[e+3]];
                                            c[7]=D[4][D[6]];
                                            c[7]=c[z[e+1]]~=H[e+2];
                                            e=H[e]-3+3;
                                        else
                                            c[5]=c[5]+c[f[e+1]];
                                            c[6]=_;
                                            c[6]=c[1]+c[6];
                                            local l,p=c[6];
                                            repeat
                                                local Q=l%4294967296;
                                                if Q~=Q then
                                                    p=0;
                                                    break;
                                                end;
                                                p=Q-Q%1;
                                            until true;
                                            c[1]=p;
                                            c[4]=c[4]+c[f[e+2]];
                                            c[3]=c[3]+c[4];
                                            local Q,Y,u=z[e],c[V[e+2]];
                                            repeat
                                                l=Y%4294967296;
                                                if l~=l then
                                                    u=0;
                                                    break;
                                                end;
                                                u=l-l%1;
                                            until true;
                                            c[Q]=u;
                                            c[V[e+1]]=c[3]+E[e+1];
                                            l,Q,p=z[e+1],Z[e+2],c[V[e]];
                                            u,Y=n(Q,4294967295),n(p,4294967295);
                                            local p,Q,T,j=n(u,65535),x(u,16),n(Y,65535),x(Y,16);
                                            Y=n(p*T+L(n(p*j+Q*T,65535),16),4294967295);
                                            j=nil;
                                            repeat
                                                u=Y%4294967296;
                                                if u~=u then
                                                    j=0;
                                                    break;
                                                end;
                                                j=u-u%1;
                                            until true;
                                            c[l]=j;
                                            c[H[e+2]]=E[e]+c[5];
                                            e=e+2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    e=e+1;
                end;
            else
                y=A;
            end;
            if y==193 then
                while true do
                    local l=V[e];
                    if l<8 then
                        if l<4 then
                            if l>=2 then
                                if l==3 then
                                    O,D=H[e],f[e]+1;
                                    for A=1,z[e],1 do
                                        O=n(I(O,(L(O,13))),536870911);
                                        O=I(O,(x(O,13)));
                                        O=n(I(O,(L(O,14))),536870911);
                                        f[D]=I(f[D],(n(x(O,0),127)));
                                        z[D]=I(z[D],(n(x(O,7),127)));
                                        H[D]=I(H[D],(n(x(O,14),127)));
                                        V[D]=I(V[D],(n(x(O,21),127)));
                                        D=D+1;
                                    end;
                                    V[e]=8;
                                else
                                    c[3]=W[J[e]][Z[e]];
                                    return c[3](c[10]);
                                end;
                            else
                                if l~=1 then
                                    r=31;
                                    D,c[30]=28,E[e+1];
                                    c[28]=c[4];
                                    b,O=D+V[e+1],2;
                                    c[D]=R(c[D](B(c,29,b)));
                                    c[29],c[30]=c[5],c[z[e]];
                                    c[31]=c[28];
                                    D,v=29,z[e+1];
                                    b,X=D+v-1,c[r];
                                    a=X.n;
                                    U=O+a-1;
                                    X.n=U;
                                    P(X,1,a,O,X);
                                    P(c,30,30,1,X);
                                    a=R(c[D](B(X,1,X.n)));
                                    P(a,1,v,D,c);
                                    c[6]=c[29]%256;
                                    c[3]=_;
                                    c[8]=c[3]-E[e];
                                    c[7]=N[f[e]];
                                    D=f[e+1];
                                    c[D],c[D+1]=c[7],c[8];
                                    e=e+1;
                                else
                                    i+=k;
                                    D=if k<=0 then i>=C else i<=C;
                                    if D then
                                        c[f[e]]=i;
                                        e=z[e];
                                    else
                                        e=H[e];
                                    end;
                                end;
                            end;
                        else
                            if l<6 then
                                if l~=5 then
                                    O,D=(I(z[e],(n(I(_,(n(x(_,29),7))),536870911)))),f[e]+1;
                                    for A=1,H[e],1 do
                                        O=n(I(O,(L(O,13))),536870911);
                                        O=I(O,(x(O,13)));
                                        O=n(I(O,(L(O,14))),536870911);
                                        f[D]=I(f[D],(n(x(O,0),127)));
                                        z[D]=I(z[D],(n(x(O,7),127)));
                                        H[D]=I(H[D],(n(x(O,14),127)));
                                        V[D]=I(V[D],(n(x(O,21),127)));
                                        D=D+1;
                                    end;
                                    V[e]=8;
                                else
                                    c[3]=N[H[e]];
                                    c[3](Z[e]);
                                    e=f[e];
                                end;
                            else
                                if l~=7 then
                                    e=z[e];
                                else
                                    D,O,v,b=H[e],f[e],I(_,n(x(_,14),262143),(n(x(_,28),15))),z[e];
                                    r=D<16384 and 7 or(D<2097152 and 14 or 21);
                                    X,a=x(D,r),n(D,L(1,r)-1);
                                    V[e]=I(X,120,(n(x(v,21),127)));
                                    z[e]=I(b,75,(n(x(v,7),127)));
                                    f[e]=I(O,60,(n(v,127)));
                                    H[e]=I(a,27,(n(x(v,14),127)));
                                    e=e-1;
                                end;
                            end;
                        end;
                    else
                        if l<12 then
                            if l>=10 then
                                if l~=11 then
                                    D,r,b=3,6,4;
                                    c[5]=c[9];
                                    v,O,X=2,3,R(c[D](B(c,4,6)));
                                    P(X,1,v,D,c);
                                    c[3]=c[33]*2;
                                    c[V[e+1]]=c[V[e+2]]-1;
                                    c[6]=c[4]//H[e];
                                    c[6]=c[z[e+2]]+1;
                                    c[6]=c[21][c[6]];
                                    c[10][c[5]]=c[6];
                                    c[4]=c[4]%16;
                                    c[4]=c[4]+1;
                                    c[4]=c[21][c[z[e+1]]];
                                    c[10][c[3]]=c[4];
                                    c[1]=c[1]+J[e];
                                    i+=k;
                                    D=if k<=0 then i>=C else i<=C;
                                    if D then
                                        c[33]=i;
                                        e=f[e+2]-2;
                                    else
                                        e=H[e+1]-2;
                                    end;
                                    e=e+2;
                                else
                                    i,C,k,g,t=t[7],t[6],t[9],t[8],t[5];
                                    e=f[e];
                                end;
                            else
                                if l==9 then
                                    c[3]=N[H[e]];
                                    c[f[e]](Z[e]);
                                end;
                            end;
                        else
                            if l>=14 then
                                if l~=15 then
                                    O=c[25];
                                    c[32]=O;
                                    c[31]=O[E[e]];
                                    c[3]=c[31];
                                    c[31]=c[3];
                                    c[31]=c[31](c[32],c[33]);
                                    c[4]=N[H[e+1]];
                                    O=c[4];
                                    c[36]=O;
                                    c[35]=O[Z[e+1]];
                                    c[3]=c[35];
                                    D,c[4]=35,c[33]-1;
                                    c[4]=c[V[e+2]]%c[23];
                                    c[V[e+3]]=c[4]+1;
                                    c[35]=c[3];
                                    O,v,b=c[D],c[36],c[37];
                                    c[D]=O(v,b);
                                    c[V[e+1]]=c[f[e+2]]+c[35];
                                    c[f[e+1]]=c[3]%256;
                                    c[5]=W[Z[e+2]][E[e+2]];
                                    c[H[e+3]]=W[J[e]][J[e+3]];
                                    e=z[e+3]-3+3;
                                else
                                    c[30]=V[e+1];
                                    c[28]=c[3];
                                    D=f[e+1];
                                    O,v,b=c[D],c[D+1],c[D+2];
                                    c[D]=O(v,b);
                                    c[3]=c[28];
                                    c[4]=W[J[e]][Z[e]];
                                    c[6]=_;
                                    c[6]=c[1]+c[6];
                                    local A,J=c[6];
                                    repeat
                                        local r=A%4294967296;
                                        if r~=r then
                                            J=0;
                                            break;
                                        end;
                                        J=r-r%1;
                                    until true;
                                    c[1]=J;
                                    e=z[e+1]-1+1;
                                end;
                            else
                                if l~=13 then
                                    c[3],c[4]=V[e+1],z[e+1];
                                    c[5]=1;
                                    t,D={[8]=g,[9]=k,[5]=t,[6]=C,[7]=i},f[e];
                                    k,C=c[D+2]+0,c[D+1]+0;
                                    i=c[D]-k;
                                    e=H[e]-1+1;
                                else
                                    i,C,k,g,t=t[7],t[6],t[9],t[8],t[5];
                                    e=H[e];
                                end;
                            end;
                        end;
                    end;
                    e=e+1;
                end;
            end;
        end;
    end;
end,[32]=bit32.rrotate,[21]=buffer.readf32,Wd=function(l,A,H,J,r,y,p,z,V,E,Q)
    if A<=16 then
        if A<=15 then
            return 19,H,y+1,V,E,J;
        else
            local Z=l[45](p,3+V);
            local p,f,k,b,X=128*(E-128),16384*(J-128),r-128,2097152*(Z%128),Z%128;
            local r=(Z-X)*2097152;
            X=p+k+r+(f+b);
            return 7,H,y,V+4,X,J;
        end;elseif A<=17 then
        local A=l[45](Q,y);
        return A>=128 and 13 or 15,H,y,V,E,A;
    else
        local l,A=E-1,1+0;
        local r=z-A;
        return 27,{l+0,H,A,nil,r},y,V,E,J;
    end;
end,x=function(l,A,H,J,r,y,p,z,V,E,Q)
    if E<=159 then
        if E<=158 then
            local Z=l[45](V,y);
            return Z>=128 and 40 or 166,y,p,Z,A;
        else
            local Z=l[45](V,y);
            return Z<128 and 253 or 120,y,Z,J,A;
        end;elseif E<=160 then
        local l=H+128*(A-128);
        return 183,2+y,p,J,l;
    else
        r[z]=Q;
        return 221,y,p,J,A;
    end;
end,c={},[112]=buffer.readf64,[15]=buffer.writei8,sd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if V<=256 then
        if V<=255 then
            return 46,f,Q,A,1+H,E,z,Z;
        else
            return 66,f,Q,A+1,H,E,z,Z;
        end;elseif V<=257 then
        local k,b=(p-128)*16384,J-128;
        return 60,f,128*Q+b+k,3+A,H,E,z,Z;elseif V<=258 then
        local J=l[45](Q,3+A);
        local p,V,k,b=128*(Z-128),16384*(y-128),r-128,J%128*2097152;
        local r=V+2097152*(J-J%128)+p+b+k;
        return 244,f,Q,A+4,H,E,z,r;
    else
        local J=E-42184;
        local r,y,p=l[118](J),l[118](J),1+0;
        return 90,{1-p,f,J+0,nil,p},Q,A,H,r,y,Z;
    end;
end,[7]=coroutine.yield,nd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if A<=8 then
        if A<=7 then
            local k,b,X,v=(Q+z)%256,l[111](E),z*16843009,E-E%4;
            local E,a=v-1,4+0;
            local g=0-a;
            return 5,{a,E+0,H,g,nil},k,z,r,49,33,b,X,v;
        else
            local E=l[45](y,2+r);
            return 128>E and 23 or 16,H,Q,z,r,f,E,J,V,Z;
        end;elseif A<=9 then
        return 7,H,Q,z,r+1,f,p,J,V,Z;
    else
        local l=(f-128)*16384;
        local A=p-128+(128*V+l);
        return 19,H,Q,3+z,r,A,p,J,V,Z;
    end;
end,[8]=1.2981579E9,ux=function(l,A,H,J,r,y,p,z)
    if J<=177 then
        local V,E=l.bE[z],4;
        local z,Q,Z=l[86],l.cE,l[107](H,E+r);
        z(Q,E,(l[0](A,l.UE[V],Z)));
        Q=l.bE[V];
        return 123,y,l[112](l.cE,y),A,H,p;elseif J<=178 then
        local J,z=0,y[4];
        local V,E=l[45](z,r),1+r;
        if 95>=V then
            return 115,y,r,J,z,V;
        else
            return 107,J,r,A,z,V;
        end;
    else
        return 52<=p and 159 or 56,y,r,A,H,p;
    end;
end,[44]=string.gmatch,H=function(l,A,H,J,r,y,p,z,V,E,Q)
    if r<=139 then
        if r<=138 then
            local Z=l[45](E,1+J);
            return Z<128 and 215 or 213,H,V,J,A,Z;
        else
            local Z=16384*(H-128);
            return 76,V-128+128*J+Z,3+y,J,A,Q;
        end;elseif r<=140 then
        local r=l[45](E,J+3);
        local Z,f,k,b,X=128*(A-128),16384*(z-128),p-128,r%128*2097152,r%128;
        local p=2097152*(r-X);
        r=k+(Z+f)+(b+p);
        return 237,H,V,J+4,r,Q;
    else
        local H=l[45](E,y);
        return 128<=H and 224 or 176,H,V,J,A,Q;
    end;
end,rx=function(l,A,H,J,r,y,p,z,V,E,Q,...)
    if y<=33 then
        if y<=32 then
            local Z=l[45](E,Q+1);
            return 2,Z>=128 and 7 or 0,z,E,Q,A,H,Z,V;
        else
            return 1;
        end;elseif y<=34 then
        local Z=l[45](E,Q+3);
        local f,k,b,X,v=128*(V-128),16384*(r-128),J-128,2097152*(Z%128),Z%128;
        local a=(Z-v)*2097152;
        v=f+k+X+(b+a);
        return 2,16,z,E,Q+4,A,H,p,v;elseif y<=35 then
        local y=z[4];
        l.t=...;
        local Z,f=l.t,l[106];
        local k=l[45](Z,f);
        return 2,k<128 and 15 or 32,y,Z,f,{},k,p,V;
    else
        local l,y=(V-128)*16384,r-128;
        local r=J*128+l+y;
        return 2,16,z,E,3+Q,A,H,p,r;
    end;
end,[66]=function(l,A,H,J,r,y,p,p,p,p,z,V,E,Q,Z,f,k)
    local k,b,X,v,a,g,U,i,t,D,O,C,c,e,_,Y,N,u,I=l[118],l[82],l[93],l[95],l[9],l[5],l[62],l[36],l[4],l[0],l[45],l[86],l[107],l[52],l.ox,l[24],l[100],l.xx,l[59];
    return function(T,j,j,d,m,m)
        local m,L,n,x,K,W,R,B,P,G,F,o,S,M,s,w,h,q,l8=k,b,X,v,a,g,U,i,t,D,O,C,c,e,_,Y,N,u,I;
        return function(...)
            local k,b,X,v,a,g,U,i,t,D,O,C,c,e;
            local _=m(r);
            local r,Y,N,u,I,A8;
            if A==221 then
                N,u,I,A8=y,d,T,A;
                while true do
                    local H8=V[N];
                    if H8<94 then
                        local J8;
                        if H8>=47 then
                            if H8<70 then
                                if H8<58 then
                                    if H8<52 then
                                        if H8>=49 then
                                            if H8>=50 then
                                                if H8==51 then
                                                    if b then
                                                        for r8 in L,b,nil do
                                                            local y8=b[r8];
                                                            if y8 then
                                                                y8[4]=y8;
                                                                y8[5]=_[r8];
                                                                y8[6]=5;
                                                                b[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r8,y8 in L,C,nil do
                                                            local p8=y8[5];
                                                            if C then
                                                                y8=C[r8];
                                                                if y8 then
                                                                    local z8,V8=r8+p8-1,m(p8);
                                                                    n(_,r8,z8,1,V8);
                                                                    y8[4]=V8;
                                                                    y8[6]=1;
                                                                    C[r8]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[z[N]],_[f[N]];
                                                else
                                                    _[H[N]]=_[f[N]]/z[N];
                                                end;
                                            else
                                                J8=i;
                                                i,g={[8]=e,[6]=v,[9]=O,[7]=U,[5]=J8},f[N];
                                                O,v=_[g+2]+0,_[g+1]+0;
                                                U=_[g]-O;
                                                N=z[N];
                                            end;
                                        else
                                            if H8~=48 then
                                                _[f[N]]=x(H[N],_[z[N]]);
                                            else
                                                local r8,y8,p8=f[N],_[H[N]];
                                                repeat
                                                    local z8=y8%4294967296;
                                                    if z8~=z8 then
                                                        p8=0;
                                                        break;
                                                    end;
                                                    p8=z8-z8%1;
                                                until true;
                                                _[r8]=p8;
                                            end;
                                        end;
                                    else
                                        if H8>=55 then
                                            if H8>=56 then
                                                if H8==57 then
                                                    _[H[N]]=_[z[N]]<=_[f[N]];
                                                else
                                                    _[z[N]]=K(f[N],_[H[N]]);
                                                end;
                                            else
                                                g=H[N];
                                                _[g],_[g+1]=_[f[N]],_[z[N]];
                                            end;
                                        else
                                            if H8<53 then
                                                _[f[N]]=Z[N].._[H[N]];elseif H8~=54 then
                                                _[f[N]]=_[z[N]]-H[N];
                                            else
                                                _[z[N]]=_[f[N]];
                                            end;
                                        end;
                                    end;
                                else
                                    if H8>=64 then
                                        if H8<67 then
                                            if H8<65 then
                                                _[f[N]]=_[H[N]]*_[z[N]];
                                            else
                                                if H8==66 then
                                                    for r8=z[N],f[N],1 do
                                                        _[r8]=nil;
                                                    end;
                                                else
                                                    _[H[N]]=Q;
                                                    _[z[N+1]]=V;
                                                    _[z[N+2]]=z;
                                                    _[z[N+3]]=f;
                                                    N+=3;
                                                end;
                                            end;
                                        else
                                            if H8<68 then
                                                local r8,y8,p8=H[N],_[z[N]],f[N];
                                                local z8,V8=x(y8,4294967295),x(p8,4294967295);
                                                local p8,E8,Q8,Z8=x(z8,65535),W(z8,16),x(V8,65535),W(V8,16);
                                                y8=x(p8*Q8+R(x(p8*Z8+E8*Q8,65535),16),4294967295);
                                                Z8=nil;
                                                repeat
                                                    z8=y8%4294967296;
                                                    if z8~=z8 then
                                                        Z8=0;
                                                        break;
                                                    end;
                                                    Z8=z8-z8%1;
                                                until true;
                                                _[r8]=Z8;
                                            else
                                                if H8~=69 then
                                                    g,D,X=H[N],z[N],f[N];
                                                    k,c,a=g+X-1,g+D,B(_[g](P(_,g+1,g+D)));
                                                    n(a,1,X,g,_);
                                                else
                                                    D,g=(G(f[N],(x(G(u,(x(W(u,29),7))),536870911)))),z[N]+1;
                                                    for r8=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        z[g]=G(z[g],(x(W(D,0),127)));
                                                        f[g]=G(f[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=35;
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8<61 then
                                            if H8<59 then
                                                _[z[N]]=B(_[H[N]](P(_[f[N]],1,_[f[N]].n)));
                                            else
                                                if H8==60 then
                                                    u=_[f[N]];
                                                else
                                                    _[f[N]](Z[N]);
                                                end;
                                            end;
                                        else
                                            if H8>=62 then
                                                if H8~=63 then
                                                    _[H[N]]=_[f[N]]>=_[z[N]];
                                                else
                                                    local r8,y8,p8=f[N],H[N],Q[5];
                                                    local z8=G(p8[r8],203489886);
                                                    p8[r8]=z8;
                                                    p8,r8=Q[4],z8+1;
                                                    z8=F(p8,r8);
                                                    local V8,E8;
                                                    if z8<128 then
                                                        V8,E8=z8,r8+1;
                                                    else
                                                        local Q8=F(p8,r8+1);
                                                        if Q8<128 then
                                                            V8,E8=(z8-128)*128+Q8,r8+2;
                                                        else
                                                            local Z8=F(p8,r8+2);
                                                            if Z8<128 then
                                                                V8,E8=(z8-128)*16384+(Q8-128)+Z8*128,r8+3;
                                                            else
                                                                local f8=F(p8,r8+3);
                                                                V8,E8=(z8-128)*128+(Q8-128)*16384+(Z8-128)+f8%128*2097152+(f8-f8%128)*2097152,r8+4;
                                                            end;
                                                        end;
                                                    end;
                                                    r8,z8=y8*16843009,E8+V8;
                                                    local Q8=z8-V8%4;
                                                    for V8=E8,Q8-1,4 do
                                                        o(p8,V8,(G(S(p8,V8),r8)));
                                                    end;
                                                    for r8=Q8,z8-1,1 do
                                                        M(p8,r8,(G(F(p8,r8),y8)));
                                                    end;
                                                    f[N]=181;
                                                    H[N]=56;
                                                    z[N]=153;
                                                    V[N]=35;
                                                end;
                                            else
                                                _[f[N]]=G(_[z[N]],H[N]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if H8<82 then
                                    if H8>=76 then
                                        if H8<79 then
                                            if H8>=77 then
                                                if H8~=78 then
                                                    _[z[N]]=_[f[N]]-E[N];
                                                else
                                                    _[z[N]][J[N]]=_[H[N]];
                                                end;
                                            else
                                                _[f[N]]=_[z[N]]~=E[N];
                                            end;
                                        else
                                            if H8<80 then
                                                N=f[N];
                                            else
                                                if H8==81 then
                                                    j[H[N]][_[z[N]]]=_[f[N]];
                                                else
                                                    g,D,X=z[N],f[N],H[N];
                                                    k=g+D;
                                                    _[g]=B(_[g](P(_,g+1,k)));
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8>=73 then
                                            if H8>=74 then
                                                if H8~=75 then
                                                    _[H[N]]=_[f[N]]<z[N];
                                                else
                                                    _[H[N]]=_[f[N]]>_[z[N]];
                                                end;
                                            else
                                                _[H[N]][z[N]]=_[f[N]];
                                            end;elseif H8>=71 then
                                            if H8==72 then
                                                _[H[N]]=_[f[N]]-_[z[N]];
                                            else
                                                _[H[N]]=Q;
                                            end;
                                        else
                                            _[H[N]]=G(z[N],_[f[N]]);
                                        end;
                                    end;
                                else
                                    if H8<88 then
                                        if H8>=85 then
                                            if H8<86 then
                                                if b then
                                                    for r8 in L,b,nil do
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r8,y8 in L,C,nil do
                                                        local p8=y8[5];
                                                        if C then
                                                            y8=C[r8];
                                                            if y8 then
                                                                local z8,V8=r8+p8-1,m(p8);
                                                                n(_,r8,z8,1,V8);
                                                                y8[4]=V8;
                                                                y8[6]=1;
                                                                C[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return J[N];elseif H8==87 then
                                                _[H[N]]=z[N]-_[f[N]];
                                            else
                                                g,D=z[N],H[N];
                                                X={n=D-g+1};
                                                n(_,g,D,1,X);
                                                _[f[N]]=X;
                                            end;
                                        else
                                            if H8<83 then
                                                _[f[N]]=W(_[z[N]],H[N]);elseif H8~=84 then
                                                _[f[N]]=s[Z[N]][E[N]];
                                            else
                                                if b then
                                                    for r8 in L,b,nil do
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r8,y8 in L,C,nil do
                                                        local p8=y8[5];
                                                        if C then
                                                            y8=C[r8];
                                                            if y8 then
                                                                local z8=m(p8);
                                                                n(_,r8,r8+p8-1,1,z8);
                                                                y8[4]=z8;
                                                                y8[6]=1;
                                                                C[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return Z[N],_[f[N]];
                                            end;
                                        end;
                                    else
                                        if H8<91 then
                                            if H8<89 then
                                                _[H[N]]=_[f[N]][z[N]];
                                            else
                                                if H8~=90 then
                                                    _[f[N]]=_[H[N]](_[z[N]]);
                                                else
                                                    g,D,X=f[N],z[N],H[N];
                                                    k,c=g+X-1,g+D;
                                                    a=_[c];
                                                    Y=a.n;
                                                    t=D+Y-1;
                                                    a.n=t;
                                                    n(a,1,Y,D,a);
                                                    n(_,g+1,c-1,1,a);
                                                    r=B(_[g](P(a,1,a.n)));
                                                    n(r,1,X,g,_);
                                                end;
                                            end;
                                        else
                                            if H8>=92 then
                                                if H8==93 then
                                                    local r8,y8,p8=z[N],G(f[N],(x(G(u,(x(W(u,29),7))),536870911))),Q[5];
                                                    local z8=G(p8[r8],203489886);
                                                    p8[r8]=z8;
                                                    p8,r8=Q[4],z8+1;
                                                    z8=F(p8,r8);
                                                    local V8,E8;
                                                    if z8<128 then
                                                        V8,E8=z8,r8+1;
                                                    else
                                                        local Q8=F(p8,r8+1);
                                                        if Q8<128 then
                                                            V8,E8=(z8-128)*128+Q8,r8+2;
                                                        else
                                                            local Z8=F(p8,r8+2);
                                                            if Z8<128 then
                                                                V8,E8=(z8-128)*16384+(Q8-128)+Z8*128,r8+3;
                                                            else
                                                                local f8=F(p8,r8+3);
                                                                V8,E8=(z8-128)*128+(Q8-128)*16384+(Z8-128)+f8%128*2097152+(f8-f8%128)*2097152,r8+4;
                                                            end;
                                                        end;
                                                    end;
                                                    r8,z8=y8*16843009,E8+V8;
                                                    local Q8=z8-V8%4;
                                                    for V8=E8,Q8-1,4 do
                                                        o(p8,V8,(G(S(p8,V8),r8)));
                                                    end;
                                                    for r8=Q8,z8-1,1 do
                                                        M(p8,r8,(G(F(p8,r8),y8)));
                                                    end;
                                                    z[N]=188;
                                                    f[N]=205;
                                                    H[N]=10;
                                                    V[N]=35;
                                                else
                                                    _[H[N]]=#_[f[N]];
                                                end;
                                            else
                                                _[H[N]]=Q;
                                                _[z[N+1]]=V;
                                                _[z[N+2]]=z;
                                                N+=2;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if H8>=23 then
                                if H8>=35 then
                                    if H8<41 then
                                        if H8>=38 then
                                            if H8>=39 then
                                                if H8~=40 then
                                                    if b then
                                                        local r8=f[N];
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                        r8=z[N];
                                                        y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                        y8=H[N];
                                                        r8=b[y8];
                                                        if r8 then
                                                            r8[4]=r8;
                                                            r8[5]=_[y8];
                                                            r8[6]=5;
                                                            b[y8]=nil;
                                                        end;
                                                    end;
                                                else
                                                    _[z[N]]=not _[f[N]];
                                                end;
                                            else
                                                if b then
                                                    for r8 in L,b,nil do
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r8,y8 in L,C,nil do
                                                        local p8=y8[5];
                                                        if C then
                                                            y8=C[r8];
                                                            if y8 then
                                                                local z8,V8=r8+p8,m(p8);
                                                                n(_,r8,z8-1,1,V8);
                                                                y8[4]=V8;
                                                                y8[6]=1;
                                                                C[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[z[N]](_[H[N]]);
                                            end;elseif not(H8<36)then
                                            if H8~=37 then
                                                if b then
                                                    for r8 in L,b,nil do
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r8,y8 in L,C,nil do
                                                        local p8=y8[5];
                                                        if C then
                                                            y8=C[r8];
                                                            if y8 then
                                                                local z8=m(p8);
                                                                n(_,r8,r8+p8-1,1,z8);
                                                                y8[4]=z8;
                                                                y8[6]=1;
                                                                C[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[H[N]](_[f[N]],_[z[N]]);
                                            else
                                                _[f[N]]=H;
                                            end;
                                        end;
                                    else
                                        if H8>=44 then
                                            if H8>=45 then
                                                if H8==46 then
                                                    g=H[N];
                                                    _[g],_[g+1]=z[N],J[N];
                                                else
                                                    N=if _[H[N]]then z[N]else f[N];
                                                end;
                                            else
                                                g=j[f[N]];
                                                g[4][g[6]][_[H[N]]]=_[z[N]];
                                            end;
                                        else
                                            if H8<42 then
                                                g=f[N];
                                                _[g],_[g+1]=E[N],Z[N];
                                            else
                                                if H8~=43 then
                                                    _[z[N]]=I;
                                                else
                                                    _[z[N]][f[N]]=H[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if H8>=29 then
                                        if H8<32 then
                                            if H8>=30 then
                                                if H8==31 then
                                                    g=j[H[N]];
                                                    _[f[N]]=g[4][g[6]][_[z[N]]];
                                                else
                                                    if b then
                                                        local r8=z[N];
                                                        local y8=b[r8];
                                                        if y8 then
                                                            y8[4]=y8;
                                                            y8[5]=_[r8];
                                                            y8[6]=5;
                                                            b[r8]=nil;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                N=if _[H[N]]~=f[N]then z[N]else N;
                                            end;
                                        else
                                            if H8>=33 then
                                                if H8~=34 then
                                                    g=z[N];
                                                    _[g],_[g+1]=J[N],_[H[N]];
                                                else
                                                    _[z[N]]=G(_[f[N]],_[H[N]]);
                                                end;
                                            else
                                                _[z[N]]=_[H[N]]~=_[f[N]];
                                            end;
                                        end;
                                    else
                                        if H8<26 then
                                            if H8<24 then
                                                _[f[N]](Z[N],E[N]);
                                            else
                                                if H8==25 then
                                                    g=j[f[N]];
                                                    g[4][g[6]]=E[N];
                                                else
                                                    _[f[N]]=G(_[H[N]],Z[N]);
                                                end;
                                            end;
                                        else
                                            if H8<27 then
                                                N=if z[N]<_[f[N]]then N else H[N];
                                            else
                                                if H8~=28 then
                                                    _[H[N]]=_[f[N]]==_[z[N]];
                                                else
                                                    _[H[N]][_[z[N]]]=J[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if H8<11 then
                                    if H8>=5 then
                                        if H8<8 then
                                            if H8>=6 then
                                                if H8~=7 then
                                                    _[f[N]][Z[N]]=H[N];
                                                else
                                                    D,g=f[N],z[N]+1;
                                                    for r8=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        z[g]=G(z[g],(x(W(D,0),127)));
                                                        f[g]=G(f[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=35;
                                                end;
                                            else
                                                g,D,X=f[N],H[N],z[N];
                                                k=g+D;
                                                c=_[k];
                                                a=c.n;
                                                Y=D+a-1;
                                                c.n=Y;
                                                n(c,1,a,D,c);
                                                n(_,g+1,k-1,1,c);
                                                _[g]=B(_[g](P(c,1,c.n)));
                                            end;
                                        else
                                            if H8<9 then
                                                N=_[H[N]];
                                            else
                                                if H8==10 then
                                                    if b then
                                                        for r8 in L,b,nil do
                                                            local y8=b[r8];
                                                            if y8 then
                                                                y8[4]=y8;
                                                                y8[5]=_[r8];
                                                                y8[6]=5;
                                                                b[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r8,y8 in L,C,nil do
                                                            local p8=y8[5];
                                                            if C then
                                                                y8=C[r8];
                                                                if y8 then
                                                                    local z8,V8=r8+p8-1,m(p8);
                                                                    n(_,r8,z8,1,V8);
                                                                    y8[4]=V8;
                                                                    y8[6]=1;
                                                                    C[r8]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[H[N]];
                                                else
                                                    g=f[N];
                                                    _[g],_[g+1]=z[N],H[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8>=2 then
                                            if H8>=3 then
                                                if H8~=4 then
                                                    _[H[N]][_[z[N]]]=_[f[N]];
                                                else
                                                    _[H[N]]=_[f[N]]%_[z[N]];
                                                end;
                                            else
                                                _[H[N]]=_[f[N]]();
                                            end;elseif H8==1 then
                                            local r8,y8,p8=H[N],J[N],Z[N];
                                            local z8,V8=x(y8,4294967295),x(p8,4294967295);
                                            local y8,p8,E8,Q8=x(z8,65535),W(z8,16),x(V8,65535),W(V8,16);
                                            V8=x(y8*E8+R(x(y8*Q8+p8*E8,65535),16),4294967295);
                                            E8=nil;
                                            repeat
                                                z8=V8%4294967296;
                                                if z8~=z8 then
                                                    E8=0;
                                                    break;
                                                end;
                                                E8=z8-z8%1;
                                            until true;
                                            _[r8]=E8;
                                        else
                                            _[H[N]]=_[f[N]]>Z[N];
                                        end;
                                    end;
                                else
                                    if H8>=17 then
                                        if H8<20 then
                                            if H8>=18 then
                                                if H8~=19 then
                                                    g=f[N];
                                                    _[g],_[g+1]=Z[N],H[N];
                                                else
                                                    I=_[z[N]];
                                                end;
                                            else
                                                _[f[N]]=w(_[z[N]]);
                                            end;
                                        else
                                            if H8>=21 then
                                                if H8~=22 then
                                                    if b then
                                                        for r8 in L,b,nil do
                                                            local y8=b[r8];
                                                            if y8 then
                                                                y8[4]=y8;
                                                                y8[5]=_[r8];
                                                                y8[6]=5;
                                                                b[r8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r8,y8 in L,C,nil do
                                                            local p8=y8[5];
                                                            if C then
                                                                y8=C[r8];
                                                                if y8 then
                                                                    local z8=m(p8);
                                                                    n(_,r8,r8+p8-1,1,z8);
                                                                    y8[4]=z8;
                                                                    y8[6]=1;
                                                                    C[r8]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return;
                                                else
                                                    J8=i;
                                                    i,g,D={[8]=e,[6]=v,[9]=O,[7]=U,[5]=J8},H[N],h(q);
                                                    D(l,_[g],_[g+1],_[g+2]);
                                                    e,N=f[N],z[N];
                                                end;
                                                U=D;
                                            else
                                                _[z[N]]=_[f[N]]+_[H[N]];
                                            end;
                                        end;
                                    else
                                        if H8>=14 then
                                            if H8<15 then
                                                j[f[N]][Z[N]]=H[N];
                                            else
                                                if H8==16 then
                                                    g,D={...},H[N];
                                                    n(g,1,z[N],D,_);
                                                else
                                                    _[f[N]]=H[N];
                                                end;
                                            end;
                                        else
                                            if H8<12 then
                                                N=if _[z[N]]~=_[H[N]]then f[N]else N;
                                            else
                                                if H8~=13 then
                                                    _[H[N]]=_[f[N]]==Z[N];
                                                else
                                                    _[z[N]]=_[f[N]]..E[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if H8>=141 then
                            if H8<164 then
                                if H8<152 then
                                    if H8<146 then
                                        if H8<143 then
                                            if H8~=142 then
                                                _[z[N]]=_[f[N]]/E[N];
                                            else
                                                _[H[N]](_[z[N]]);
                                            end;
                                        else
                                            if H8>=144 then
                                                if H8~=145 then
                                                    _[H[N]](_[z[N]],_[f[N]]);
                                                else
                                                    local J8,r8=H[N];
                                                    local y8,p8=J[N],Z[N];
                                                    local z8=p8[-1];
                                                    if z8 then
                                                        local V8=#z8/3;
                                                        if V8>0 then
                                                            r8={};
                                                            local E8,Q8=b,C;
                                                            for Z8=1,V8,1 do
                                                                local V8=(Z8-1)*3;
                                                                local f8,k8=z8[V8+1],z8[V8+3];
                                                                if f8==3 then
                                                                    E8=E8 or{};
                                                                    local b8=E8[k8];
                                                                    if b8 then
                                                                     else
                                                                        b8={[6]=k8,[4]=_};
                                                                        E8[k8]=b8;
                                                                    end;
                                                                    r8[Z8]=b8;
                                                                else
                                                                    if f8==1 then
                                                                        r8[Z8]=_[k8];
                                                                    else
                                                                        if f8==0 then
                                                                            r8[Z8]=j[k8];
                                                                        else
                                                                            if f8==2 then
                                                                                Q8=Q8 or{};
                                                                                local f8=Q8[k8];
                                                                                if f8 then
                                                                                 else
                                                                                    f8={[5]=z8[V8+2],[6]=k8,[4]=_};
                                                                                    Q8[k8]=f8;
                                                                                end;
                                                                                r8[Z8]=f8;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            b,C=E8,Q8;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    z8=p8[0];
                                                    p8[z8]=r8;
                                                    local r8=y8(P(p8,1,p8[-2]));
                                                    p8[z8]=nil;
                                                    _[J8]=r8;
                                                end;
                                            else
                                                j[z[N]][E[N]]=J[N];
                                            end;
                                        end;
                                    else
                                        if H8<149 then
                                            if H8<147 then
                                                _[f[N]]=_[H[N]]//z[N];elseif H8~=148 then
                                                _[z[N]]=j[f[N]][E[N]];
                                            else
                                                if b then
                                                    for J8 in L,b,nil do
                                                        local r8=b[J8];
                                                        if r8 then
                                                            r8[4]=r8;
                                                            r8[5]=_[J8];
                                                            r8[6]=5;
                                                            b[J8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for J8,r8 in L,C,nil do
                                                        local y8=r8[5];
                                                        if C then
                                                            r8=C[J8];
                                                            if r8 then
                                                                local p8,z8=J8+y8-1,m(y8);
                                                                n(_,J8,p8,1,z8);
                                                                r8[4]=z8;
                                                                r8[6]=1;
                                                                C[J8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return E[N],Z[N];
                                            end;
                                        else
                                            if H8<150 then
                                                g,D,X=f[N],{...},H[N];
                                                n(D,1,g-1,X,_);
                                                _[X+g-1]=B(l8(g,...));
                                            else
                                                if H8~=151 then
                                                    _[z[N]]=_[H[N]](P(_[f[N]],1,_[f[N]].n));
                                                else
                                                    _[H[N]][Z[N]]=J[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if H8>=158 then
                                        if H8<161 then
                                            if H8<159 then
                                                _[f[N]]=K(Z[N],_[H[N]]);
                                            else
                                                if H8==160 then
                                                    _[H[N]](J[N],P(_[z[N]],1,_[z[N]].n));
                                                else
                                                    g,D,X,k=z[N],H[N],G(u,x(W(u,14),262143),(x(W(u,28),15))),f[N];
                                                    c=D<16384 and 7 or(D<2097152 and 14 or 21);
                                                    a,Y=x(D,R(1,c)-1),W(D,c);
                                                    V[N]=G(Y,57,(x(W(X,21),127)));
                                                    z[N]=G(g,47,(x(X,127)));
                                                    f[N]=G(k,98,(x(W(X,7),127)));
                                                    H[N]=G(a,17,(x(W(X,14),127)));
                                                    N=N-1;
                                                end;
                                            end;
                                        else
                                            if H8<162 then
                                                N=if _[z[N]]<=_[f[N]]then N else H[N];
                                            else
                                                if H8~=163 then
                                                    N=if H[N]<=_[f[N]]then N else z[N];
                                                else
                                                    _[z[N]](E[N],_[f[N]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        local l8,J8=D,X;
                                        if H8<155 then
                                            if H8>=153 then
                                                if H8~=154 then
                                                    _[z[N]](_[f[N]],P(_[H[N]],1,_[H[N]].n));
                                                else
                                                    g=j[z[N]];
                                                    g[4][g[6]][_[H[N]]]=J[N];
                                                end;
                                            else
                                                _[z[N]]=x(J[N],_[H[N]]);
                                            end;
                                        else
                                            local r8=g;
                                            if H8<156 then
                                                g=f[N];
                                                X=g+H[N];
                                                if b then
                                                    for y8 in L,b,nil do
                                                        local p8=b[y8];
                                                        if p8 then
                                                            p8[4]=p8;
                                                            p8[5]=_[y8];
                                                            p8[6]=5;
                                                            b[y8]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y8,p8 in L,C,nil do
                                                        local z8=p8[5];
                                                        if C then
                                                            p8=C[y8];
                                                            if p8 then
                                                                local V8=m(z8);
                                                                n(_,y8,y8+z8-1,1,V8);
                                                                p8[4]=V8;
                                                                p8[6]=1;
                                                                C[y8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[g](P(_,g+1,X));elseif H8==157 then
                                                local y8,p8,z8=f[N],H[N],Z[N];
                                                local V8,E8=x(p8,4294967295),x(z8,4294967295);
                                                local Q8,Z8,f8,k8=x(V8,65535),W(V8,16),x(E8,65535),W(E8,16);
                                                p8=x(Q8*f8+R(x(Q8*k8+Z8*f8,65535),16),4294967295);
                                                Z8=nil;
                                                repeat
                                                    z8=p8%4294967296;
                                                    if z8~=z8 then
                                                        Z8=0;
                                                        break;
                                                    end;
                                                    Z8=z8-z8%1;
                                                until true;
                                                _[y8]=Z8;
                                            else
                                                N=if _[z[N]]<_[H[N]]then N else f[N];
                                            end;
                                            g=r8;
                                        end;
                                        D,X=l8,J8;
                                    end;
                                end;
                            else
                                if H8>=176 then
                                    if H8<182 then
                                        if H8>=179 then
                                            if H8>=180 then
                                                if H8~=181 then
                                                    _[z[N]]=z;
                                                else
                                                    local l8,J8,r8=z[N],E[N],_[f[N]];
                                                    local y8,p8=x(J8,4294967295),x(r8,4294967295);
                                                    local r8,z8,V8,E8=x(y8,65535),W(y8,16),x(p8,65535),W(p8,16);
                                                    p8=x(r8*V8+R(x(r8*E8+z8*V8,65535),16),4294967295);
                                                    J8=nil;
                                                    repeat
                                                        z8=p8%4294967296;
                                                        if z8~=z8 then
                                                            J8=0;
                                                            break;
                                                        end;
                                                        J8=z8-z8%1;
                                                    until true;
                                                    _[l8]=J8;
                                                end;
                                            else
                                                _[H[N]]=R(_[f[N]],z[N]);
                                            end;
                                        else
                                            if H8<177 then
                                                _[f[N]]=_[H[N]]//_[z[N]];
                                            else
                                                if H8==178 then
                                                    _[f[N]]={};
                                                else
                                                    g=j[z[N]];
                                                    g[4][g[6]]=_[f[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8<185 then
                                            if H8>=183 then
                                                if H8~=184 then
                                                    g=z[N];
                                                    local l8,J8=U();
                                                    if l8 then
                                                        _[g]=J8;
                                                        N=H[N];
                                                    else
                                                        N=f[N];
                                                    end;
                                                    D,X=l8,J8;
                                                else
                                                    local l8,J8,r8=z[N],G(f[N],(x(G(I,(x(W(I,29),7))),536870911))),Q[5];
                                                    local y8=G(r8[l8],203489886);
                                                    r8[l8]=y8;
                                                    l8,r8=Q[4],y8+1;
                                                    y8=F(l8,r8);
                                                    local p8,z8;
                                                    if y8<128 then
                                                        p8,z8=y8,r8+1;
                                                    else
                                                        local V8=F(l8,r8+1);
                                                        if V8<128 then
                                                            p8,z8=(y8-128)*128+V8,r8+2;
                                                        else
                                                            local E8=F(l8,r8+2);
                                                            if E8<128 then
                                                                p8,z8=(y8-128)*16384+(V8-128)+E8*128,r8+3;
                                                            else
                                                                local Q8=F(l8,r8+3);
                                                                p8,z8=(y8-128)*128+(V8-128)*16384+(E8-128)+Q8%128*2097152+(Q8-Q8%128)*2097152,r8+4;
                                                            end;
                                                        end;
                                                    end;
                                                    y8,r8=J8*16843009,z8+p8;
                                                    local V8=r8-p8%4;
                                                    for p8=z8,V8-1,4 do
                                                        o(l8,p8,(G(S(l8,p8),y8)));
                                                    end;
                                                    for y8=V8,r8-1,1 do
                                                        M(l8,y8,(G(F(l8,y8),J8)));
                                                    end;
                                                    z[N]=140;
                                                    f[N]=110;
                                                    H[N]=57;
                                                    V[N]=35;
                                                end;
                                            else
                                                U,v,O=i[7],i[6],i[9];
                                                e,i=i[8],i[5];
                                            end;
                                        else
                                            if H8>=186 then
                                                if H8~=187 then
                                                    _[H[N]]=u;
                                                else
                                                    _[H[N]]=_[z[N]]%J[N];
                                                end;
                                            else
                                                g=H[N];
                                                _[g],_[g+1]=z[N],_[f[N]];
                                            end;
                                        end;
                                    end;
                                else
                                    if H8<170 then
                                        if H8>=167 then
                                            if H8<168 then
                                                _[H[N]]=s[Z[N]];elseif H8~=169 then
                                                local l8,J8,r8=z[N],H[N],_[f[N]];
                                                local y8,p8=x(J8,4294967295),x(r8,4294967295);
                                                local J8,r8,z8,V8=x(y8,65535),W(y8,16),x(p8,65535),W(p8,16);
                                                p8=x(J8*z8+R(x(J8*V8+r8*z8,65535),16),4294967295);
                                                r8=nil;
                                                repeat
                                                    V8=p8%4294967296;
                                                    if V8~=V8 then
                                                        r8=0;
                                                        break;
                                                    end;
                                                    r8=V8-V8%1;
                                                until true;
                                                _[l8]=r8;
                                            else
                                                _[f[N]]=H[N]*_[z[N]];
                                            end;
                                        else
                                            if H8<165 then
                                                g,D,X=f[N],z[N],H[N];
                                                k=_[g];
                                                n(_,g+1,g+D,X+1,k);
                                            else
                                                if H8~=166 then
                                                    _[H[N]]=f[N]^_[z[N]];
                                                else
                                                    _[H[N]]=x(_[f[N]],_[z[N]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8<173 then
                                            local l8=N;
                                            if H8>=171 then
                                                if H8==172 then
                                                    _[H[l8]]=_[z[l8]].._[f[l8]];
                                                else
                                                    A8=H[l8];
                                                    N=z[l8]+1;
                                                    break;
                                                end;
                                            else
                                                local J8,r8,y8=z[l8],_[H[l8]],_[f[l8]];
                                                local p8,z8=x(r8,4294967295),x(y8,4294967295);
                                                local y8,V8,E8,Q8=x(p8,65535),W(p8,16),x(z8,65535),W(z8,16);
                                                r8=x(y8*E8+R(x(y8*Q8+V8*E8,65535),16),4294967295);
                                                y8=nil;
                                                repeat
                                                    p8=r8%4294967296;
                                                    if p8~=p8 then
                                                        y8=0;
                                                        break;
                                                    end;
                                                    y8=p8-p8%1;
                                                until true;
                                                _[J8]=y8;
                                            end;
                                            N=l8;
                                        else
                                            if H8<174 then
                                                N=_[H[N]];
                                            else
                                                if H8==175 then
                                                    _[f[N]]=_[H[N]]%z[N];
                                                else
                                                    _[z[N]]=_[f[N]]>H[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if H8<117 then
                                if H8>=105 then
                                    if H8<111 then
                                        if H8>=108 then
                                            if H8<109 then
                                                g=f[N];
                                                _[g],_[g+1]=_[z[N]],H[N];
                                            else
                                                N=if H8==110 then if _[f[N]]then z[N]else H[N]else if _[H[N]]<z[N]then N else f[N];
                                            end;
                                        else
                                            if H8>=106 then
                                                if H8==107 then
                                                    _[H[N]]=_[f[N]][_[z[N]]];
                                                else
                                                    g=z[N];
                                                    local l8,J8,r8=U();
                                                    if l8 then
                                                        _[g]=J8;
                                                        _[g+1]=r8;
                                                        N=f[N];
                                                    else
                                                        N=H[N];
                                                    end;
                                                    D,X,k=l8,J8,r8;
                                                end;
                                            else
                                                _[z[N]]=f;
                                            end;
                                        end;
                                    else
                                        if H8>=114 then
                                            if H8<115 then
                                                _[H[N]]=_[z[N]]+J[N];elseif H8~=116 then
                                                _[H[N]]=_[f[N]]/_[z[N]];
                                            else
                                                _[z[N]]=j[f[N]];
                                            end;
                                        else
                                            if H8>=112 then
                                                if H8~=113 then
                                                    _[f[N]](_[z[N]],E[N]);
                                                else
                                                    _[z[N]]=_[f[N]]+H[N];
                                                end;
                                            else
                                                g,D,X,k=f[N],G(u,x(W(u,14),262143),(x(W(u,28),15))),z[N],H[N];
                                                c=g<2097152 and 7 or 14;
                                                a,Y=W(g,c),x(g,R(1,c)-1);
                                                H[N]=G(k,119,(x(W(D,14),127)));
                                                V[N]=G(a,9,(x(W(D,21),127)));
                                                z[N]=G(X,56,(x(D,127)));
                                                f[N]=G(Y,0,(x(W(D,7),127)));
                                                N=N-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if H8<99 then
                                        if H8>=96 then
                                            if H8>=97 then
                                                if H8~=98 then
                                                    _[f[N]]=H[N]+_[z[N]];
                                                else
                                                    _[H[N]]=_[z[N]]<=f[N];
                                                end;
                                            else
                                                _[H[N]]=_[z[N]]*f[N];
                                            end;elseif H8~=95 then
                                            _[z[N]]=x(_[f[N]],H[N]);
                                        else
                                            _[H[N]]=_[z[N]][J[N]];
                                        end;
                                    else
                                        if H8>=102 then
                                            if H8<103 then
                                                j[z[N]][J[N]]=_[H[N]];elseif H8==104 then
                                                _[z[N]]=B(_[f[N]](_[H[N]]));
                                            else
                                                _[z[N]]=B(_[f[N]]());
                                            end;
                                        else
                                            if H8>=100 then
                                                if H8==101 then
                                                    D,g=(G(f[N],(x(G(I,(x(W(I,29),7))),536870911)))),z[N]+1;
                                                    for l8=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        z[g]=G(z[g],(x(W(D,0),127)));
                                                        f[g]=G(f[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=35;
                                                else
                                                    _[H[N]]=j[f[N]][_[z[N]]];
                                                end;
                                            else
                                                _[f[N]]=_[z[N]]~=H[N];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if H8>=129 then
                                    if H8<135 then
                                        if H8>=132 then
                                            if H8>=133 then
                                                if H8~=134 then
                                                    _[z[N]]=l[f[N]];
                                                else
                                                    _[f[N]]=K(_[z[N]],_[H[N]]);
                                                end;
                                            else
                                                N=if _[H[N]]<Z[N]then N else f[N];
                                            end;
                                        else
                                            if H8>=130 then
                                                if H8~=131 then
                                                    _[z[N]]=J[N]+_[H[N]];
                                                else
                                                    _[f[N]],_[z[N]]=_[H[N]]();
                                                end;
                                            else
                                                g=_[f[N]];
                                                _[H[N]]=B(P(g,z[N],g.n));
                                            end;
                                        end;
                                    else
                                        if H8>=138 then
                                            if H8>=139 then
                                                if H8~=140 then
                                                    _[z[N]]=V;
                                                else
                                                    _[z[N]]=_[f[N]]==H[N];
                                                end;
                                            else
                                                N=if _[f[N]]<=H[N]then N else z[N];
                                            end;
                                        else
                                            if H8<136 then
                                                _[z[N]](P(_[H[N]],1,_[H[N]].n));
                                            else
                                                if H8~=137 then
                                                    g=j[z[N]];
                                                    _[H[N]]=g[4][g[6]];
                                                else
                                                    N=if _[H[N]]~=Z[N]then f[N]else N;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if H8<123 then
                                        if H8<120 then
                                            if H8>=118 then
                                                if H8~=119 then
                                                    if b then
                                                        local l8=z[N];
                                                        local J8=b[l8];
                                                        if J8 then
                                                            J8[4]=J8;
                                                            J8[5]=_[l8];
                                                            J8[6]=5;
                                                            b[l8]=nil;
                                                        end;
                                                        J8=f[N];
                                                        l8=b[J8];
                                                        if l8 then
                                                            l8[4]=l8;
                                                            l8[5]=_[J8];
                                                            l8[6]=5;
                                                            b[J8]=nil;
                                                        end;
                                                    end;
                                                else
                                                    _[f[N]]=G(E[N],_[z[N]]);
                                                end;
                                            else
                                                U+=O;
                                                g=if O<=0 then U>=v else U<=v;
                                                if g then
                                                    _[H[N]]=U;
                                                    N=z[N];
                                                else
                                                    N=f[N];
                                                end;
                                            end;
                                        else
                                            if H8<121 then
                                                _[z[N]]=_[f[N]](E[N]);
                                            else
                                                if H8==122 then
                                                    _[z[N]]=E[N];
                                                else
                                                    g,D=H[N],_[f[N]];
                                                    _[g+1]=D;
                                                    _[g]=D[Z[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if H8>=126 then
                                            if H8>=127 then
                                                if H8~=128 then
                                                    _[f[N]]=G(E[N],Z[N]);
                                                else
                                                    g=f[N];
                                                    D,X,k=_[g],_[g+1],_[g+2];
                                                    _[g]=D(X,k);
                                                end;
                                            else
                                                s[Z[N]]=J[N];
                                            end;
                                        else
                                            if H8>=124 then
                                                if H8==125 then
                                                    _[f[N]]=_[z[N]]*E[N];
                                                else
                                                    _[H[N]]=J[N]*_[z[N]];
                                                end;
                                            else
                                                _[H[N]]();
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    N=N+1;
                end;
            else
                I,u,N,A8=T,d,y,A;
            end;
            if A8==208 then
                while true do
                    local A,y=H[N];
                    if A>=96 then
                        if A>=144 then
                            if A>=168 then
                                if A<180 then
                                    if A>=174 then
                                        if A<177 then
                                            if A>=175 then
                                                if A~=176 then
                                                    local T,d,l8=f[N],z[N],Q[5];
                                                    local H8=G(l8[T],203489886);
                                                    l8[T]=H8;
                                                    l8,T=Q[4],H8+1;
                                                    H8=F(l8,T);
                                                    local J8,r8;
                                                    if H8<128 then
                                                        J8,r8=H8,T+1;
                                                    else
                                                        local y8=F(l8,T+1);
                                                        if y8<128 then
                                                            J8,r8=(H8-128)*128+y8,T+2;
                                                        else
                                                            local p8=F(l8,T+2);
                                                            if p8<128 then
                                                                J8,r8=(H8-128)*16384+(y8-128)+p8*128,T+3;
                                                            else
                                                                local z8=F(l8,T+3);
                                                                J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,T+4;
                                                            end;
                                                        end;
                                                    end;
                                                    H8,T=d*16843009,r8+J8;
                                                    local y8=T-J8%4;
                                                    for J8=r8,y8-1,4 do
                                                        o(l8,J8,(G(S(l8,J8),H8)));
                                                    end;
                                                    for H8=y8,T-1,1 do
                                                        M(l8,H8,(G(F(l8,H8),d)));
                                                    end;
                                                    f[N]=61;
                                                    z[N]=97;
                                                    V[N]=220;
                                                    H[N]=75;
                                                else
                                                    g=z[N];
                                                    local T,d,l8=U();
                                                    if T then
                                                        _[g]=d;
                                                        _[g+1]=l8;
                                                        N=f[N];
                                                    else
                                                        N=V[N];
                                                    end;
                                                    D,X,k=T,d,l8;
                                                end;
                                            else
                                                _[f[N]]=_[z[N]]//_[V[N]];
                                            end;
                                        else
                                            if A>=178 then
                                                if A==179 then
                                                    s[p[N]][Z[N]]=_[f[N]];
                                                else
                                                    D,g=f[N],V[N]+1;
                                                    for T=1,z[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        V[g]=G(V[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        f[g]=G(f[g],(x(W(D,14),127)));
                                                        H[g]=G(H[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    H[N]=75;
                                                end;
                                            else
                                                g=j[V[N]];
                                                _[z[N]]=g[4][g[6]];
                                            end;
                                        end;
                                    else
                                        if A>=171 then
                                            if A>=172 then
                                                if A~=173 then
                                                    _[V[N]]=_[f[N]]==z[N];
                                                else
                                                    _[f[N]]=x(Z[N],_[V[N]]);
                                                end;
                                            else
                                                _[V[N]]=_[f[N]]<_[z[N]];
                                            end;
                                        else
                                            if A>=169 then
                                                if A==170 then
                                                    j[z[N]][p[N]]=f[N];
                                                else
                                                    N=if _[f[N]]<_[z[N]]then N else V[N];
                                                end;
                                            else
                                                _[V[N]]=x(f[N],_[z[N]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if A<186 then
                                        if A>=183 then
                                            if A>=184 then
                                                if A==185 then
                                                    U+=O;
                                                    g=if O<=0 then U>=v else U<=v;
                                                    if g then
                                                        _[z[N]]=U;
                                                        N=f[N];
                                                    else
                                                        N=V[N];
                                                    end;
                                                else
                                                    _[f[N]]=V[N]^_[z[N]];
                                                end;
                                            else
                                                _[z[N]](_[V[N]],P(_[f[N]],1,_[f[N]].n));
                                            end;
                                        else
                                            if A<181 then
                                                g=z[N];
                                                local T,d=U();
                                                if T then
                                                    _[g]=d;
                                                    N=V[N];
                                                else
                                                    N=f[N];
                                                end;
                                                D,X=T,d;
                                            else
                                                if A==182 then
                                                    _[V[N]]=_[z[N]]%f[N];
                                                else
                                                    N=_[V[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<189 then
                                            if A<187 then
                                                _[V[N]](P(_[f[N]],1,_[f[N]].n));
                                            else
                                                if A==188 then
                                                    _[z[N]]=x(_[V[N]],J[N]);
                                                else
                                                    D,g=(G(z[N],(x(G(I,(x(W(I,29),7))),536870911)))),V[N]+1;
                                                    for T=1,f[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        V[g]=G(V[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        f[g]=G(f[g],(x(W(D,14),127)));
                                                        H[g]=G(H[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    H[N]=75;
                                                end;
                                            end;
                                        else
                                            if A<190 then
                                                _[f[N]]=_[z[N]]~=p[N];
                                            else
                                                if A~=191 then
                                                    N=if f[N]<_[z[N]]then N else V[N];
                                                else
                                                    if b then
                                                        local T=f[N];
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                        d=z[N];
                                                        T=b[d];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[d];
                                                            T[6]=5;
                                                            b[d]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A>=156 then
                                    if A<162 then
                                        if A<159 then
                                            if A<157 then
                                                _[V[N]]=_[f[N]]>z[N];elseif A==158 then
                                                local T,d,l8=z[N],V[N],J[N];
                                                local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                local d,l8,r8,y8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                H8=x(d*r8+R(x(d*y8+l8*r8,65535),16),4294967295);
                                                y8=nil;
                                                repeat
                                                    d=H8%4294967296;
                                                    if d~=d then
                                                        y8=0;
                                                        break;
                                                    end;
                                                    y8=d-d%1;
                                                until true;
                                                _[T]=y8;
                                            else
                                                _[f[N]]=j[z[N]][V[N]];
                                            end;
                                        else
                                            if A<160 then
                                                _[z[N]]=_[V[N]](P(_[f[N]],1,_[f[N]].n));
                                            else
                                                if A==161 then
                                                    if b then
                                                        local T=z[N];
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                else
                                                    D,g=(G(z[N],(x(G(u,(x(W(u,29),7))),536870911)))),V[N]+1;
                                                    for T=1,f[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        V[g]=G(V[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        f[g]=G(f[g],(x(W(D,14),127)));
                                                        H[g]=G(H[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    H[N]=75;
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=165 then
                                            if A>=166 then
                                                if A~=167 then
                                                    N=_[f[N]];
                                                else
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8=m(l8);
                                                                    n(_,T,T+l8-1,1,H8);
                                                                    d[4]=H8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[z[N]]();
                                                end;
                                            else
                                                _[V[N]]=_[f[N]]-Z[N];
                                            end;
                                        else
                                            if A<163 then
                                                _[z[N]]=V[N];
                                            else
                                                if A==164 then
                                                    g=f[N];
                                                    _[g],_[g+1]=Z[N],p[N];
                                                else
                                                    y=i;
                                                    i,g,D={[8]=e,[6]=v,[9]=O,[7]=U,[5]=y},V[N],h(q);
                                                    D(l,_[g],_[g+1],_[g+2]);
                                                    e=z[N];
                                                    N,U=f[N],D;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<150 then
                                        if A<147 then
                                            if A>=145 then
                                                if A==146 then
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8,J8=T+l8-1,m(l8);
                                                                    n(_,T,H8,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return;
                                                else
                                                    N=if p[N]<_[z[N]]then N else f[N];
                                                end;
                                            else
                                                _[f[N]]=m(z[N]);
                                            end;
                                        else
                                            if A<148 then
                                                _[f[N]]=_[V[N]];elseif A==149 then
                                                _[f[N]](p[N]);
                                            else
                                                _[f[N]](Z[N],_[V[N]]);
                                            end;
                                        end;
                                    else
                                        if A<153 then
                                            if A>=151 then
                                                if A~=152 then
                                                    g,D,X=z[N],f[N],V[N];
                                                    k,c=g+X-1,g+D;
                                                    a=_[c];
                                                    Y=a.n;
                                                    t=D+Y-1;
                                                    a.n=t;
                                                    n(a,1,Y,D,a);
                                                    n(_,g+1,c-1,1,a);
                                                    r=B(_[g](P(a,1,a.n)));
                                                    n(r,1,X,g,_);
                                                else
                                                    _[V[N]]=_[f[N]][_[z[N]]];
                                                end;
                                            else
                                                _[f[N]]=_[z[N]]..p[N];
                                            end;
                                        else
                                            if A<154 then
                                                N=if _[f[N]]~=z[N]then V[N]else N;
                                            else
                                                if A==155 then
                                                    j[V[N]][Z[N]]=_[f[N]];
                                                else
                                                    _[f[N]]=_[V[N]]<z[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A<120 then
                                if A<108 then
                                    if A>=102 then
                                        if A<105 then
                                            if A<103 then
                                                _[f[N]]=_[V[N]]+_[z[N]];elseif A~=104 then
                                                _[z[N]]=K(_[V[N]],J[N]);
                                            else
                                                _[V[N]]=B(_[f[N]](_[z[N]]));
                                            end;
                                        else
                                            if A<106 then
                                                local T,d,l8=V[N],G(z[N],(x(G(u,(x(W(u,29),7))),536870911))),Q[5];
                                                local H8=G(l8[T],203489886);
                                                l8[T]=H8;
                                                T,l8=Q[4],H8+1;
                                                H8=F(T,l8);
                                                local J8,r8;
                                                if H8<128 then
                                                    J8,r8=H8,l8+1;
                                                else
                                                    local y8=F(T,l8+1);
                                                    if y8<128 then
                                                        J8,r8=(H8-128)*128+y8,l8+2;
                                                    else
                                                        local p8=F(T,l8+2);
                                                        if p8<128 then
                                                            J8,r8=(H8-128)*16384+(y8-128)+p8*128,l8+3;
                                                        else
                                                            local z8=F(T,l8+3);
                                                            J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,l8+4;
                                                        end;
                                                    end;
                                                end;
                                                H8,l8=d*16843009,r8+J8;
                                                local y8=l8-J8%4;
                                                for J8=r8,y8-1,4 do
                                                    o(T,J8,(G(S(T,J8),H8)));
                                                end;
                                                for H8=y8,l8-1,1 do
                                                    M(T,H8,(G(F(T,H8),d)));
                                                end;
                                                V[N]=34;
                                                z[N]=124;
                                                f[N]=49;
                                                H[N]=75;
                                            else
                                                if A==107 then
                                                    g=z[N];
                                                    D,X,k=_[g],_[g+1],_[g+2];
                                                    _[g]=D(X,k);
                                                else
                                                    _[V[N]]=_[z[N]][f[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        local T,d=D,X;
                                        if A<99 then
                                            if A<97 then
                                                g=z[N];
                                                _[g],_[g+1]=_[V[N]],J[N];
                                            else
                                                if A~=98 then
                                                    _[f[N]]=K(_[z[N]],_[V[N]]);
                                                else
                                                    local l8;
                                                    local H8,J8,r8=z[N],p[N],J[N];
                                                    local y8=r8[-1];
                                                    if y8 then
                                                        local p8=#y8/3;
                                                        if p8>0 then
                                                            l8={};
                                                            local z8,V8=b,C;
                                                            for E8=1,p8,1 do
                                                                local p8=(E8-1)*3;
                                                                local Q8,Z8=y8[p8+1],y8[p8+3];
                                                                if Q8==3 then
                                                                    z8=z8 or{};
                                                                    local f8=z8[Z8];
                                                                    if f8 then
                                                                     else
                                                                        f8={[6]=Z8,[4]=_};
                                                                        z8[Z8]=f8;
                                                                    end;
                                                                    l8[E8]=f8;
                                                                else
                                                                    if Q8==1 then
                                                                        l8[E8]=_[Z8];
                                                                    else
                                                                        if Q8==0 then
                                                                            l8[E8]=j[Z8];
                                                                        else
                                                                            if Q8==2 then
                                                                                V8=V8 or{};
                                                                                local Q8=V8[Z8];
                                                                                if Q8 then
                                                                                 else
                                                                                    Q8={[5]=y8[p8+2],[6]=Z8,[4]=_};
                                                                                    V8[Z8]=Q8;
                                                                                end;
                                                                                l8[E8]=Q8;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            b,C=z8,V8;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    y8=r8[0];
                                                    r8[y8]=l8;
                                                    local l8=J8(P(r8,1,r8[-2]));
                                                    r8[y8]=nil;
                                                    _[H8]=l8;
                                                end;
                                            end;
                                        else
                                            local l8=g;
                                            if A>=100 then
                                                if A==101 then
                                                    _[f[N]]=_[V[N]]-z[N];
                                                else
                                                    g=z[N];
                                                    X=g+f[N];
                                                    if b then
                                                        for H8 in L,b,nil do
                                                            local J8=b[H8];
                                                            if J8 then
                                                                J8[4]=J8;
                                                                J8[5]=_[H8];
                                                                J8[6]=5;
                                                                b[H8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for H8,J8 in L,C,nil do
                                                            local r8=J8[5];
                                                            if C then
                                                                J8=C[H8];
                                                                if J8 then
                                                                    local y8,p8=H8+r8-1,m(r8);
                                                                    n(_,H8,y8,1,p8);
                                                                    J8[4]=p8;
                                                                    J8[6]=1;
                                                                    C[H8]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[g](P(_,g+1,X));
                                                end;
                                            else
                                                _[z[N]]=K(_[V[N]],f[N]);
                                            end;
                                            g=l8;
                                        end;
                                        D,X=T,d;
                                    end;
                                else
                                    if A<114 then
                                        if A<111 then
                                            if A<109 then
                                                _[f[N]]=_[z[N]]*V[N];
                                            else
                                                if A~=110 then
                                                    _[V[N]][f[N]]=z[N];
                                                else
                                                    g=f[N];
                                                    D,X,k,c=_[g],_[g+1],_[g+2],_[g+3];
                                                    _[g]=D(X,k,c);
                                                end;
                                            end;
                                        else
                                            if A<112 then
                                                _[V[N]]=Z[N]==_[f[N]];
                                            else
                                                if A==113 then
                                                    _[z[N]](_[V[N]],_[f[N]]);
                                                else
                                                    N=if _[f[N]]<=V[N]then N else z[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=117 then
                                            if A>=118 then
                                                if A~=119 then
                                                    _[f[N]]=G(z[N],_[V[N]]);
                                                else
                                                    _[V[N]]=j[z[N]][_[f[N]]];
                                                end;
                                            else
                                                N=if _[z[N]]<f[N]then N else V[N];
                                            end;
                                        else
                                            if A>=115 then
                                                if A==116 then
                                                    _[V[N]]=#_[z[N]];
                                                else
                                                    _[f[N]]=p[N]~=_[z[N]];
                                                end;
                                            else
                                                g=j[f[N]];
                                                _[V[N]]=g[4][g[6]][Z[N]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A>=132 then
                                    if A<138 then
                                        if A>=135 then
                                            if A>=136 then
                                                if A==137 then
                                                    g=j[f[N]];
                                                    g[4][g[6]]=p[N];
                                                else
                                                    _[f[N]]=Z[N]*_[V[N]];
                                                end;
                                            else
                                                local T,d,l8=V[N],G(z[N],(x(G(I,(x(W(I,29),7))),536870911))),Q[5];
                                                local H8=G(l8[T],203489886);
                                                l8[T]=H8;
                                                l8,T=Q[4],H8+1;
                                                H8=F(l8,T);
                                                local J8,r8;
                                                if H8<128 then
                                                    J8,r8=H8,T+1;
                                                else
                                                    local y8=F(l8,T+1);
                                                    if y8<128 then
                                                        J8,r8=(H8-128)*128+y8,T+2;
                                                    else
                                                        local p8=F(l8,T+2);
                                                        if p8<128 then
                                                            J8,r8=(H8-128)*16384+(y8-128)+p8*128,T+3;
                                                        else
                                                            local z8=F(l8,T+3);
                                                            J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,T+4;
                                                        end;
                                                    end;
                                                end;
                                                T,H8=d*16843009,r8+J8;
                                                local y8=H8-J8%4;
                                                for J8=r8,y8-1,4 do
                                                    o(l8,J8,(G(S(l8,J8),T)));
                                                end;
                                                for T=y8,H8-1,1 do
                                                    M(l8,T,(G(F(l8,T),d)));
                                                end;
                                                V[N]=51;
                                                z[N]=35;
                                                f[N]=148;
                                                H[N]=75;
                                            end;
                                        else
                                            if A<133 then
                                                _[z[N]]=_[f[N]]==p[N];
                                            else
                                                if A~=134 then
                                                    g=V[N];
                                                    _[g],_[g+1]=_[z[N]],_[f[N]];
                                                else
                                                    g,D,X=z[N],V[N],f[N];
                                                    k=_[g];
                                                    n(_,g+1,g+D,X+1,k);
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=141 then
                                            if A>=142 then
                                                if A==143 then
                                                    _[z[N]]=p[N].._[f[N]];
                                                else
                                                    g=V[N];
                                                    _[g],_[g+1]=f[N],z[N];
                                                end;
                                            else
                                                _[z[N]],_[f[N]]=_[V[N]]();
                                            end;
                                        else
                                            if A<139 then
                                                _[f[N]]=_[V[N]](_[z[N]]);
                                            else
                                                if A==140 then
                                                    g=j[f[N]];
                                                    _[z[N]]=g[4][g[6]][_[V[N]]];
                                                else
                                                    _[V[N]]=G(Z[N],_[f[N]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=126 then
                                        if A>=129 then
                                            if A<130 then
                                                g,D,X,k=V[N],G(I,x(W(I,14),262143),(x(W(I,28),15))),f[N],z[N];
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                a,Y=W(X,c),x(X,R(1,c)-1);
                                                f[N]=G(Y,95,(x(W(D,14),127)));
                                                H[N]=G(a,108,(x(W(D,21),127)));
                                                z[N]=G(k,45,(x(W(D,7),127)));
                                                V[N]=G(g,67,(x(D,127)));
                                                N=N-1;
                                            else
                                                if A==131 then
                                                    _[V[N]][J[N]]=Z[N];
                                                else
                                                    _[z[N]][p[N]]=_[f[N]];
                                                end;
                                            end;
                                        else
                                            if A<127 then
                                                _[z[N]]=_[V[N]]<=_[f[N]];
                                            else
                                                if A==128 then
                                                    N=if J[N]<=_[V[N]]then N else z[N];
                                                else
                                                    _[V[N]]=_[z[N]]==_[f[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=123 then
                                            if A<124 then
                                                _[z[N]]();elseif A~=125 then
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8=m(l8);
                                                                n(_,T,T+l8-1,1,H8);
                                                                d[4]=H8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[V[N]],Z[N];
                                            else
                                                _[f[N]]=u;
                                            end;
                                        else
                                            if A>=121 then
                                                if A==122 then
                                                    g=f[N];
                                                    _[g],_[g+1]=Z[N],V[N];
                                                else
                                                    _[z[N]](_[V[N]]);
                                                end;
                                            else
                                                N=if _[f[N]]then z[N]else V[N];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if A>=48 then
                            if A<72 then
                                if A<60 then
                                    if A<54 then
                                        if A>=51 then
                                            if A>=52 then
                                                if A~=53 then
                                                    y=i;
                                                    i,g={[8]=e,[6]=v,[9]=O,[7]=U,[5]=y},V[N];
                                                    O,v=_[g+2]+0,_[g+1]+0;
                                                    U=_[g]-O;
                                                    N=z[N];
                                                else
                                                    _[V[N]][z[N]]=J[N];
                                                end;
                                            else
                                                _[f[N]]=_[z[N]]~=_[V[N]];
                                            end;
                                        else
                                            if A>=49 then
                                                if A~=50 then
                                                    g=f[N];
                                                    _[g],_[g+1]=_[V[N]],z[N];
                                                else
                                                    U,v=i[7],i[6];
                                                    O,e,i=i[9],i[8],i[5];
                                                end;
                                            else
                                                _[z[N]]=_[f[N]]>=_[V[N]];
                                            end;
                                        end;
                                    else
                                        if A<57 then
                                            if A<55 then
                                                if b then
                                                    for y in L,b,nil do
                                                        local T=b[y];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[y];
                                                            T[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,T in L,C,nil do
                                                        local d=T[5];
                                                        if C then
                                                            T=C[y];
                                                            if T then
                                                                local l8,H8=y+d-1,m(d);
                                                                n(_,y,l8,1,H8);
                                                                T[4]=H8;
                                                                T[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return P(_[f[N]],1,_[f[N]].n);elseif A==56 then
                                                _[V[N]]=_[z[N]](J[N]);
                                            else
                                                g,D,X,k=z[N],V[N],G(I,x(W(I,14),262143),(x(W(I,28),15))),f[N];
                                                c=g<2097152 and 7 or 14;
                                                a,Y=W(g,c),x(g,R(1,c)-1);
                                                H[N]=G(a,101,(x(W(X,21),127)));
                                                z[N]=G(Y,107,(x(W(X,7),127)));
                                                V[N]=G(D,42,(x(X,127)));
                                                f[N]=G(k,28,(x(W(X,14),127)));
                                                N=N-1;
                                            end;
                                        else
                                            if A>=58 then
                                                if A~=59 then
                                                    g,D,X=f[N],V[N],z[N];
                                                    k=g+D;
                                                    c=_[k];
                                                    a=c.n;
                                                    Y=D+a-1;
                                                    c.n=Y;
                                                    n(c,1,a,D,c);
                                                    n(_,g+1,k-1,1,c);
                                                    _[g]=B(_[g](P(c,1,c.n)));
                                                else
                                                    _[f[N]]=V[N]*_[z[N]];
                                                end;
                                            else
                                                if b then
                                                    for y in L,b,nil do
                                                        local T=b[y];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[y];
                                                            T[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,T in L,C,nil do
                                                        local d=T[5];
                                                        if C then
                                                            T=C[y];
                                                            if T then
                                                                local l8=m(d);
                                                                n(_,y,y+d-1,1,l8);
                                                                T[4]=l8;
                                                                T[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return p[N],J[N];
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=66 then
                                        if A<69 then
                                            if A<67 then
                                                _[z[N]]=p[N]+J[N];
                                            else
                                                if A~=68 then
                                                    g,D,X=z[N],V[N],f[N];
                                                    k,c=_[g],g+D;
                                                    a=_[c];
                                                    n(_,g+1,c-1,X+1,k);
                                                    n(a,1,a.n,X+D,k);
                                                else
                                                    local y,T,d=f[N],Z[N],p[N];
                                                    local l8,H8=x(T,4294967295),x(d,4294967295);
                                                    local T,J8,r8,y8=x(l8,65535),W(l8,16),x(H8,65535),W(H8,16);
                                                    l8=x(T*r8+R(x(T*y8+J8*r8,65535),16),4294967295);
                                                    d=nil;
                                                    repeat
                                                        T=l8%4294967296;
                                                        if T~=T then
                                                            d=0;
                                                            break;
                                                        end;
                                                        d=T-T%1;
                                                    until true;
                                                    _[y]=d;
                                                end;
                                            end;
                                        else
                                            if A<70 then
                                                j[V[N]][J[N]]=Z[N];
                                            else
                                                if A~=71 then
                                                    for y=z[N],f[N],1 do
                                                        _[y]=nil;
                                                    end;
                                                else
                                                    N=if _[V[N]]<J[N]then N else z[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=63 then
                                            if A>=64 then
                                                if A~=65 then
                                                    _[z[N]]=s[J[N]][p[N]];
                                                else
                                                    _[f[N]]=w(_[z[N]]);
                                                end;
                                            else
                                                _[V[N]]=_[f[N]]/Z[N];
                                            end;
                                        else
                                            if A>=61 then
                                                if A==62 then
                                                    _[V[N]]=Z[N]+_[f[N]];
                                                else
                                                    _[f[N]](_[z[N]],p[N]);
                                                end;
                                            else
                                                g=z[N];
                                                _[g],_[g+1]=V[N],J[N];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<84 then
                                    if A>=78 then
                                        if A<81 then
                                            if A>=79 then
                                                if A~=80 then
                                                    _[f[N]]=Q;
                                                    _[V[N+1]]=V;
                                                    _[V[N+2]]=z;
                                                    N+=2;
                                                else
                                                    _[V[N]]=V;
                                                end;
                                            else
                                                _[f[N]]=x(_[V[N]],_[z[N]]);
                                            end;
                                        else
                                            if A<82 then
                                                _[V[N]]=z;elseif A==83 then
                                                _[f[N]]=j[z[N]][p[N]];
                                            else
                                                if b then
                                                    for y in L,b,nil do
                                                        local T=b[y];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[y];
                                                            T[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,T in L,C,nil do
                                                        local d=T[5];
                                                        if C then
                                                            T=C[y];
                                                            if T then
                                                                local l8=m(d);
                                                                n(_,y,y+d-1,1,l8);
                                                                T[4]=l8;
                                                                T[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return p[N];
                                            end;
                                        end;
                                    else
                                        if A<75 then
                                            if A>=73 then
                                                if A~=74 then
                                                    _[f[N]]=Q;
                                                    _[V[N+1]]=V;
                                                    _[V[N+2]]=z;
                                                    _[V[N+3]]=f;
                                                    N+=3;
                                                else
                                                    local y,T,d=z[N],f[N],_[V[N]];
                                                    local l8,H8=x(T,4294967295),x(d,4294967295);
                                                    local T,J8,r8,y8=x(l8,65535),W(l8,16),x(H8,65535),W(H8,16);
                                                    l8=x(T*r8+R(x(T*y8+J8*r8,65535),16),4294967295);
                                                    d=nil;
                                                    repeat
                                                        y8=l8%4294967296;
                                                        if y8~=y8 then
                                                            d=0;
                                                            break;
                                                        end;
                                                        d=y8-y8%1;
                                                    until true;
                                                    _[y]=d;
                                                end;
                                            else
                                                _[f[N]]=Q;
                                            end;
                                        else
                                            if A>=76 then
                                                if A~=77 then
                                                    _[f[N]]=_[z[N]]/V[N];
                                                else
                                                    _[z[N]]=x(_[f[N]],V[N]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=90 then
                                        if A>=93 then
                                            if A<94 then
                                                _[V[N]]=_[f[N]]-_[z[N]];
                                            else
                                                if A==95 then
                                                    N=if _[V[N]]then f[N]else z[N];
                                                else
                                                    _[z[N]]=-_[f[N]];
                                                end;
                                            end;
                                        else
                                            if A>=91 then
                                                if A~=92 then
                                                    _[f[N]]=_[V[N]]%_[z[N]];
                                                else
                                                    _[z[N]]=l[f[N]];
                                                end;
                                            else
                                                _[V[N]]=_[z[N]]%J[N];
                                            end;
                                        end;
                                    else
                                        if A<87 then
                                            if A>=85 then
                                                if A==86 then
                                                    _[z[N]]=H;
                                                else
                                                    g=j[f[N]];
                                                    g[4][g[6]]=_[z[N]];
                                                end;
                                            else
                                                if b then
                                                    for y in L,b,nil do
                                                        local T=b[y];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[y];
                                                            T[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,T in L,C,nil do
                                                        local d=T[5];
                                                        if C then
                                                            T=C[y];
                                                            if T then
                                                                local l8,H8=y+d-1,m(d);
                                                                n(_,y,l8,1,H8);
                                                                T[4]=H8;
                                                                T[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[V[N]](_[z[N]],J[N]);
                                            end;
                                        else
                                            if A>=88 then
                                                if A~=89 then
                                                    local y,T,d=f[N],Z[N],_[V[N]];
                                                    local l8,H8=x(T,4294967295),x(d,4294967295);
                                                    local T,J8,r8,y8=x(l8,65535),W(l8,16),x(H8,65535),W(H8,16);
                                                    l8=x(T*r8+R(x(T*y8+J8*r8,65535),16),4294967295);
                                                    H8=nil;
                                                    repeat
                                                        d=l8%4294967296;
                                                        if d~=d then
                                                            H8=0;
                                                            break;
                                                        end;
                                                        H8=d-d%1;
                                                    until true;
                                                    _[y]=H8;
                                                else
                                                    _[z[N]]=f[N]+_[V[N]];
                                                end;
                                            else
                                                _[f[N]]=G(_[z[N]],_[V[N]]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A>=24 then
                                if A<36 then
                                    if A<30 then
                                        if A>=27 then
                                            if A<28 then
                                                _[f[N]]=G(_[V[N]],z[N]);
                                            else
                                                if A~=29 then
                                                    if b then
                                                        for y in L,b,nil do
                                                            local T=b[y];
                                                            if T then
                                                                T[4]=T;
                                                                T[5]=_[y];
                                                                T[6]=5;
                                                                b[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for y,T in L,C,nil do
                                                            local d=T[5];
                                                            if C then
                                                                T=C[y];
                                                                if T then
                                                                    local l8=m(d);
                                                                    n(_,y,y+d-1,1,l8);
                                                                    T[4]=l8;
                                                                    T[6]=1;
                                                                    C[y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[V[N]](_[f[N]],_[z[N]]);
                                                else
                                                    N=if z[N]<=_[f[N]]then N else V[N];
                                                end;
                                            end;
                                        else
                                            if A<25 then
                                                _[z[N]]=_[f[N]][p[N]];elseif A==26 then
                                                _[z[N]][_[f[N]]]=_[V[N]];
                                            else
                                                _[z[N]]=_[f[N]].._[V[N]];
                                            end;
                                        end;
                                    else
                                        local y=N;
                                        if A<33 then
                                            if A>=31 then
                                                if A==32 then
                                                    _[V[y]]=_[f[y]]*_[z[y]];
                                                else
                                                    _[V[y]][J[y]]=z[y];
                                                end;
                                            else
                                                A8=V[y];
                                                N=f[y]+1;
                                                break;
                                            end;elseif A>=34 then
                                            if A~=35 then
                                                _[f[y]]=_[V[y]]>Z[y];
                                            else
                                                _[V[y]]=I;
                                            end;
                                        else
                                            local T,d,l8=V[y],_[z[y]],_[f[y]];
                                            local H8,J8=x(d,4294967295),x(l8,4294967295);
                                            local d,r8,y8,p8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                            l8=x(d*y8+R(x(d*p8+r8*y8,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                H8=l8%4294967296;
                                                if H8~=H8 then
                                                    d=0;
                                                    break;
                                                end;
                                                d=H8-H8%1;
                                            until true;
                                            _[T]=d;
                                        end;
                                        N=y;
                                    end;
                                else
                                    if A<42 then
                                        if A>=39 then
                                            if A>=40 then
                                                if A==41 then
                                                    _[f[N]]=K(Z[N],_[V[N]]);
                                                else
                                                    g,D=V[N],_[z[N]];
                                                    _[g+1]=D;
                                                    _[g]=D[J[N]];
                                                end;
                                            else
                                                s[J[N]]=_[z[N]];
                                            end;
                                        else
                                            if A<37 then
                                                _[f[N]]=B(_[V[N]](P(_[z[N]],1,_[z[N]].n)));elseif A~=38 then
                                                local y,T,d=V[N],_[f[N]];
                                                repeat
                                                    local l8=T%4294967296;
                                                    if l8~=l8 then
                                                        d=0;
                                                        break;
                                                    end;
                                                    d=l8-l8%1;
                                                until true;
                                                _[y]=d;
                                            else
                                                _[f[N]]=G(_[V[N]],Z[N]);
                                            end;
                                        end;
                                    else
                                        if A<45 then
                                            if A<43 then
                                                _[z[N]]=_[f[N]]//V[N];
                                            else
                                                if A~=44 then
                                                    _[V[N]]=_[z[N]]();
                                                else
                                                    N=if _[f[N]]<=_[V[N]]then N else z[N];
                                                end;
                                            end;
                                        else
                                            if A>=46 then
                                                if A~=47 then
                                                    _[V[N]][f[N]]=_[z[N]];
                                                else
                                                    if b then
                                                        for y in L,b,nil do
                                                            local T=b[y];
                                                            if T then
                                                                T[4]=T;
                                                                T[5]=_[y];
                                                                T[6]=5;
                                                                b[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for y,T in L,C,nil do
                                                            local d=T[5];
                                                            if C then
                                                                T=C[y];
                                                                if T then
                                                                    local l8=m(d);
                                                                    n(_,y,y+d-1,1,l8);
                                                                    T[4]=l8;
                                                                    T[6]=1;
                                                                    C[y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[V[N]];
                                                end;
                                            else
                                                _[V[N]]=_[z[N]]+f[N];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A>=12 then
                                    if A<18 then
                                        if A<15 then
                                            if A>=13 then
                                                if A==14 then
                                                    u=_[z[N]];
                                                else
                                                    _[V[N]]=K(f[N],_[z[N]]);
                                                end;
                                            else
                                                N=if _[V[N]]~=Z[N]then f[N]else N;
                                            end;
                                        else
                                            if A<16 then
                                                _[f[N]]=_[z[N]]+p[N];elseif A==17 then
                                                if b then
                                                    for y in L,b,nil do
                                                        local T=b[y];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[y];
                                                            T[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,T in L,C,nil do
                                                        local d=T[5];
                                                        if C then
                                                            T=C[y];
                                                            if T then
                                                                local l8,H8=y+d,m(d);
                                                                n(_,y,l8-1,1,H8);
                                                                T[4]=H8;
                                                                T[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[V[N]],_[z[N]];
                                            else
                                                _[f[N]]=not _[z[N]];
                                            end;
                                        end;
                                    else
                                        if A<21 then
                                            if A<19 then
                                                g=V[N];
                                                _[g],_[g+1]=z[N],_[f[N]];
                                            else
                                                if A==20 then
                                                    I=_[V[N]];
                                                else
                                                    _[f[N]]=_[z[N]]*p[N];
                                                end;
                                            end;
                                        else
                                            if A<22 then
                                                g,D,X=z[N],V[N],f[N];
                                                k,c,a=g+X-1,g+D,B(_[g](P(_,g+1,g+D)));
                                                n(a,1,X,g,_);
                                            else
                                                if A~=23 then
                                                    _[V[N]]={};
                                                else
                                                    _[z[N]](J[N],p[N]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<6 then
                                        if A>=3 then
                                            if A>=4 then
                                                if A==5 then
                                                    _[z[N]+_[V[N]]]=_[f[N]];
                                                else
                                                    _[z[N]]=_[f[N]]/_[V[N]];
                                                end;
                                            else
                                                _[V[N]]=s[J[N]];
                                            end;elseif A>=1 then
                                            if A==2 then
                                                _[f[N]]=_[V[N]]<=z[N];
                                            else
                                                _[z[N]]=J[N];
                                            end;
                                        else
                                            _[f[N]]=z[N]-_[V[N]];
                                        end;
                                    else
                                        if A<9 then
                                            if A>=7 then
                                                if A==8 then
                                                    _[z[N]]=_[f[N]]~=V[N];
                                                else
                                                    g,D,X=f[N],V[N],z[N];
                                                    k=g+D;
                                                    _[g]=B(_[g](P(_,g+1,k)));
                                                end;
                                            else
                                                N=if _[V[N]]~=_[f[N]]then z[N]else N;
                                            end;
                                        else
                                            if A>=10 then
                                                if A==11 then
                                                    _[V[N]]=f;
                                                else
                                                    N=f[N];
                                                end;
                                            else
                                                _[f[N]]=j[z[N]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    N=N+1;
                end;
            else
            end;
            if A8==167 then
                while true do
                    local A,y=z[N];
                    if A<106 then
                        if A>=53 then
                            if A<79 then
                                if A<66 then
                                    if A>=59 then
                                        if A>=62 then
                                            if A>=64 then
                                                if A~=65 then
                                                    _[V[N]]=_[H[N]]+J[N];
                                                end;
                                            else
                                                if A~=63 then
                                                    N=if _[V[N]]~=E[N]then f[N]else N;
                                                else
                                                    _[V[N]]=_[H[N]]*J[N];
                                                end;
                                            end;
                                        else
                                            if A>=60 then
                                                if A~=61 then
                                                    _[f[N]]=E[N]+p[N];
                                                else
                                                    _[H[N]]=m(f[N]);
                                                end;
                                            else
                                                _[f[N]]=_[V[N]](E[N]);
                                            end;
                                        end;
                                    else
                                        if A>=56 then
                                            if A>=57 then
                                                if A==58 then
                                                    g=j[V[N]];
                                                    g[4][g[6]]=E[N];
                                                else
                                                    _[H[N]]=_[f[N]]==p[N];
                                                end;
                                            else
                                                _[H[N]][_[V[N]]]=J[N];
                                            end;
                                        else
                                            if A>=54 then
                                                if A~=55 then
                                                    _[f[N]]=l;
                                                else
                                                    g=V[N];
                                                    local T,d=U();
                                                    if T then
                                                        _[g]=d;
                                                        N=f[N];
                                                    else
                                                        N=H[N];
                                                    end;
                                                    D,X=T,d;
                                                end;
                                            else
                                                A8=H[N];
                                                N=f[N]+1;
                                                break;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<72 then
                                        if A<69 then
                                            if A>=67 then
                                                if A==68 then
                                                    j[f[N]][E[N]]=_[V[N]];
                                                else
                                                    j[V[N]][_[H[N]]]=_[f[N]];
                                                end;
                                            else
                                                _[f[N]]=_[V[N]]/E[N];
                                            end;
                                        else
                                            if A<70 then
                                                local T,d,l8=V[N],G(f[N],(x(G(u,(x(W(u,29),7))),536870911))),Q[5];
                                                local H8=G(l8[T],203489886);
                                                l8[T]=H8;
                                                T,l8=Q[4],H8+1;
                                                H8=F(T,l8);
                                                local J8,r8;
                                                if H8<128 then
                                                    J8,r8=H8,l8+1;
                                                else
                                                    local y8=F(T,l8+1);
                                                    if y8<128 then
                                                        J8,r8=(H8-128)*128+y8,l8+2;
                                                    else
                                                        local p8=F(T,l8+2);
                                                        if p8<128 then
                                                            J8,r8=(H8-128)*16384+(y8-128)+p8*128,l8+3;
                                                        else
                                                            local z8=F(T,l8+3);
                                                            J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,l8+4;
                                                        end;
                                                    end;
                                                end;
                                                l8,H8=d*16843009,r8+J8;
                                                local y8=H8-J8%4;
                                                for J8=r8,y8-1,4 do
                                                    o(T,J8,(G(S(T,J8),l8)));
                                                end;
                                                for l8=y8,H8-1,1 do
                                                    M(T,l8,(G(F(T,l8),d)));
                                                end;
                                                V[N]=128;
                                                f[N]=84;
                                                H[N]=14;
                                                z[N]=65;
                                            else
                                                if A~=71 then
                                                    _[f[N]]=_[H[N]]>_[V[N]];
                                                else
                                                    local T;
                                                    local d,l8,H8=H[N],_[V[N]],J[N];
                                                    local J8=H8[-1];
                                                    if J8 then
                                                        local r8=#J8/3;
                                                        if r8>0 then
                                                            T={};
                                                            local y8,p8=b,C;
                                                            for z8=1,r8,1 do
                                                                local r8=(z8-1)*3;
                                                                local V8,E8=J8[r8+1],J8[r8+3];
                                                                if V8==3 then
                                                                    y8=y8 or{};
                                                                    local Q8=y8[E8];
                                                                    if Q8 then
                                                                     else
                                                                        Q8={[6]=E8,[4]=_};
                                                                        y8[E8]=Q8;
                                                                    end;
                                                                    T[z8]=Q8;
                                                                else
                                                                    if V8==1 then
                                                                        T[z8]=_[E8];
                                                                    else
                                                                        if V8==0 then
                                                                            T[z8]=j[E8];
                                                                        else
                                                                            if V8==2 then
                                                                                p8=p8 or{};
                                                                                local V8=p8[E8];
                                                                                if V8 then
                                                                                 else
                                                                                    V8={[5]=J8[r8+2],[6]=E8,[4]=_};
                                                                                    p8[E8]=V8;
                                                                                end;
                                                                                T[z8]=V8;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            b,C=y8,p8;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    J8=H8[0];
                                                    H8[J8]=T;
                                                    local T=l8(P(H8,1,H8[-2]));
                                                    H8[J8]=nil;
                                                    _[d]=T;
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=75 then
                                            if A<77 then
                                                if A~=76 then
                                                    g=j[f[N]];
                                                    _[V[N]]=g[4][g[6]][E[N]];
                                                else
                                                    local T,d,l8=V[N],E[N],_[f[N]];
                                                    local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                    local r8,y8,p8,z8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                    H8=x(r8*p8+R(x(r8*z8+y8*p8,65535),16),4294967295);
                                                    d=nil;
                                                    repeat
                                                        l8=H8%4294967296;
                                                        if l8~=l8 then
                                                            d=0;
                                                            break;
                                                        end;
                                                        d=l8-l8%1;
                                                    until true;
                                                    _[T]=d;
                                                end;
                                            else
                                                if A~=78 then
                                                    local T,d,l8=H[N],f[N],Q[5];
                                                    local H8=G(l8[T],203489886);
                                                    l8[T]=H8;
                                                    T,l8=Q[4],H8+1;
                                                    H8=F(T,l8);
                                                    local J8,r8;
                                                    if H8<128 then
                                                        J8,r8=H8,l8+1;
                                                    else
                                                        local y8=F(T,l8+1);
                                                        if y8<128 then
                                                            J8,r8=(H8-128)*128+y8,l8+2;
                                                        else
                                                            local p8=F(T,l8+2);
                                                            if p8<128 then
                                                                J8,r8=(H8-128)*16384+(y8-128)+p8*128,l8+3;
                                                            else
                                                                local z8=F(T,l8+3);
                                                                J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,l8+4;
                                                            end;
                                                        end;
                                                    end;
                                                    H8,l8=d*16843009,r8+J8;
                                                    local y8=l8-J8%4;
                                                    for J8=r8,y8-1,4 do
                                                        o(T,J8,(G(S(T,J8),H8)));
                                                    end;
                                                    for H8=y8,l8-1,1 do
                                                        M(T,H8,(G(F(T,H8),d)));
                                                    end;
                                                    H[N]=107;
                                                    f[N]=98;
                                                    V[N]=40;
                                                    z[N]=65;
                                                else
                                                    _[V[N]]=_;
                                                end;
                                            end;
                                        else
                                            if A>=73 then
                                                if A~=74 then
                                                    _[H[N]]=_[V[N]]();
                                                else
                                                    _[H[N]]=J[N]%_[V[N]];
                                                end;
                                            else
                                                _[f[N]][_[V[N]]]=_[H[N]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<92 then
                                    if A>=85 then
                                        if A<88 then
                                            if A>=86 then
                                                if A~=87 then
                                                    local T,d,l8=V[N],J[N],E[N];
                                                    local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                    local d,l8,r8,y8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                    J8=x(d*r8+R(x(d*y8+l8*r8,65535),16),4294967295);
                                                    H8=nil;
                                                    repeat
                                                        l8=J8%4294967296;
                                                        if l8~=l8 then
                                                            H8=0;
                                                            break;
                                                        end;
                                                        H8=l8-l8%1;
                                                    until true;
                                                    _[T]=H8;
                                                else
                                                    _[H[N]]=_[f[N]]*_[V[N]];
                                                end;
                                            else
                                                _[V[N]]=f[N]^_[H[N]];
                                            end;
                                        else
                                            if A<90 then
                                                if A==89 then
                                                    _[f[N]]=R(_[V[N]],H[N]);
                                                else
                                                    _[H[N]]=Q;
                                                    _[V[N+1]]=V;
                                                    _[V[N+2]]=z;
                                                    N+=2;
                                                end;
                                            else
                                                if A~=91 then
                                                    g=H[N];
                                                    D,X,k,c=_[g],_[g+1],_[g+2],_[g+3];
                                                    _[g]=D(X,k,c);
                                                else
                                                    N=if _[f[N]]<=_[H[N]]then N else V[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<82 then
                                            if A>=80 then
                                                if A==81 then
                                                    _[f[N]]=G(_[H[N]],p[N]);
                                                else
                                                    _[H[N]]=_[f[N]]~=_[V[N]];
                                                end;
                                            else
                                                D,g=(G(f[N],(x(G(u,(x(W(u,29),7))),536870911)))),V[N]+1;
                                                for T=1,H[N],1 do
                                                    D=x(G(D,(R(D,13))),536870911);
                                                    D=G(D,(W(D,13)));
                                                    D=x(G(D,(R(D,14))),536870911);
                                                    V[g]=G(V[g],(x(W(D,0),127)));
                                                    f[g]=G(f[g],(x(W(D,7),127)));
                                                    H[g]=G(H[g],(x(W(D,14),127)));
                                                    z[g]=G(z[g],(x(W(D,21),127)));
                                                    g=g+1;
                                                end;
                                                z[N]=65;
                                            end;
                                        else
                                            if A<83 then
                                                j[V[N]][E[N]]=J[N];
                                            else
                                                if A~=84 then
                                                    N=if _[V[N]]~=H[N]then f[N]else N;
                                                else
                                                    _[H[N]]=x(_[f[N]],_[V[N]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=99 then
                                        if A>=102 then
                                            if A<104 then
                                                if A==103 then
                                                    g,D,X=f[N],H[N],V[N];
                                                    k,c=_[g],g+D;
                                                    a=_[c];
                                                    n(_,g+1,c-1,X+1,k);
                                                    n(a,1,a.n,X+D,k);
                                                else
                                                    g=_[V[N]];
                                                    _[H[N]]=B(P(g,f[N],g.n));
                                                end;
                                            else
                                                if A==105 then
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8,J8=T+l8,m(l8);
                                                                    n(_,T,H8-1,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[f[N]]();
                                                else
                                                    g=j[f[N]];
                                                    _[H[N]]=g[4][g[6]][_[V[N]]];
                                                end;
                                            end;
                                        else
                                            if A<100 then
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8=m(l8);
                                                                n(_,T,T+l8-1,1,H8);
                                                                d[4]=H8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[H[N]],J[N];elseif A==101 then
                                                N=if _[H[N]]then f[N]else V[N];
                                            else
                                                _[f[N]]=s[E[N]][p[N]];
                                            end;
                                        end;
                                    else
                                        if A>=95 then
                                            if A>=97 then
                                                if A~=98 then
                                                    _[f[N]]=K(V[N],_[H[N]]);
                                                else
                                                    _[H[N]]=_[V[N]].._[f[N]];
                                                end;elseif A~=96 then
                                                l[H[N]]=_[f[N]];
                                            else
                                                _[H[N]]=_[f[N]]>=V[N];
                                            end;
                                        else
                                            if A>=93 then
                                                if A==94 then
                                                    _[V[N]]=z;
                                                else
                                                    N=if _[V[N]]<E[N]then N else f[N];
                                                end;
                                            else
                                                _[V[N]]=_[H[N]]-f[N];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A>=26 then
                                if A>=39 then
                                    if A>=46 then
                                        if A>=49 then
                                            if A>=51 then
                                                if A~=52 then
                                                    _[V[N]]=_[H[N]]%_[f[N]];
                                                else
                                                    N=if _[H[N]]<_[V[N]]then N else f[N];
                                                end;
                                            else
                                                if A==50 then
                                                    _[f[N]]=K(_[V[N]],E[N]);
                                                else
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8,J8=T+l8,m(l8);
                                                                    n(_,T,H8-1,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return p[N];
                                                end;
                                            end;
                                        else
                                            if A>=47 then
                                                if A~=48 then
                                                    _[H[N]]=_[V[N]]+_[f[N]];
                                                else
                                                    _[V[N]]=B(_[H[N]](_[f[N]]));
                                                end;
                                            else
                                                _[f[N]](_[H[N]],p[N]);
                                            end;
                                        end;
                                    else
                                        if A>=42 then
                                            if A<44 then
                                                if A~=43 then
                                                    l[E[N]]=p[N];
                                                else
                                                    _[f[N]]=l[H[N]];
                                                end;
                                            else
                                                if A==45 then
                                                    _[H[N]]=_[V[N]]<=f[N];
                                                else
                                                    D,g=f[N],V[N]+1;
                                                    for T=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        V[g]=G(V[g],(x(W(D,0),127)));
                                                        f[g]=G(f[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        z[g]=G(z[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    z[N]=65;
                                                end;
                                            end;
                                        else
                                            if A>=40 then
                                                if A~=41 then
                                                    local T,d,l8=f[N],_[V[N]],H[N];
                                                    local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                    local r8,y8,p8,z8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                    l8=x(r8*p8+R(x(r8*z8+y8*p8,65535),16),4294967295);
                                                    y8=nil;
                                                    repeat
                                                        d=l8%4294967296;
                                                        if d~=d then
                                                            y8=0;
                                                            break;
                                                        end;
                                                        y8=d-d%1;
                                                    until true;
                                                    _[T]=y8;
                                                else
                                                    _[V[N]]=G(H[N],_[f[N]]);
                                                end;
                                            else
                                                _[V[N]]=I;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<32 then
                                        if A>=29 then
                                            if A<30 then
                                                j[V[N]][E[N]]=f[N];
                                            else
                                                if A~=31 then
                                                    g=f[N];
                                                    _[g],_[g+1]=E[N],p[N];
                                                else
                                                    _[H[N]]=_[f[N]]~=p[N];
                                                end;
                                            end;
                                        else
                                            if A>=27 then
                                                if A~=28 then
                                                    _[H[N]]=Q;
                                                else
                                                    _[f[N]]=_[H[N]]<=p[N];
                                                end;
                                            else
                                                g=j[V[N]];
                                                g[4][g[6]]=_[H[N]];
                                            end;
                                        end;
                                    else
                                        if A>=35 then
                                            if A>=37 then
                                                if A~=38 then
                                                    local T,d,l8=f[N],_[V[N]],E[N];
                                                    local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                    local d,r8,y8,p8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                    l8=x(d*y8+R(x(d*p8+r8*y8,65535),16),4294967295);
                                                    H8=nil;
                                                    repeat
                                                        d=l8%4294967296;
                                                        if d~=d then
                                                            H8=0;
                                                            break;
                                                        end;
                                                        H8=d-d%1;
                                                    until true;
                                                    _[T]=H8;
                                                else
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8=m(l8);
                                                                    n(_,T,T+l8-1,1,H8);
                                                                    d[4]=H8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[V[N]],_[H[N]];
                                                end;
                                            else
                                                if A==36 then
                                                    _[f[N]]=j[V[N]][_[H[N]]];
                                                else
                                                    N=if _[V[N]]<=f[N]then N else H[N];
                                                end;
                                            end;
                                        else
                                            if A>=33 then
                                                if A==34 then
                                                    _[V[N]](J[N]);
                                                else
                                                    g,D=f[N],_[V[N]];
                                                    _[g+1]=D;
                                                    _[g]=D[E[N]];
                                                end;
                                            else
                                                _[V[N]]=f;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<13 then
                                    if A<6 then
                                        if A>=3 then
                                            if A>=4 then
                                                if A~=5 then
                                                    _[V[N]]=#_[f[N]];
                                                else
                                                    _[V[N]][E[N]]=J[N];
                                                end;
                                            else
                                                _[f[N]]=V[N]-_[H[N]];
                                            end;elseif A<1 then
                                            if b then
                                                for T in L,b,nil do
                                                    local d=b[T];
                                                    if d then
                                                        d[4]=d;
                                                        d[5]=_[T];
                                                        d[6]=5;
                                                        b[T]=nil;
                                                    end;
                                                end;
                                            end;
                                            if C then
                                                for T,d in L,C,nil do
                                                    local l8=d[5];
                                                    if C then
                                                        d=C[T];
                                                        if d then
                                                            local H8,J8=T+l8-1,m(l8);
                                                            n(_,T,H8,1,J8);
                                                            d[4]=J8;
                                                            d[6]=1;
                                                            C[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;elseif A==2 then
                                            _[H[N]]=j[V[N]][f[N]];
                                        else
                                            _[f[N]]=_[V[N]]<_[H[N]];
                                        end;
                                    else
                                        if A>=9 then
                                            if A>=11 then
                                                if A~=12 then
                                                    N=_[V[N]];
                                                else
                                                    _[H[N]]();
                                                end;
                                            else
                                                if A~=10 then
                                                    _[V[N]](_[f[N]],P(_[H[N]],1,_[H[N]].n));
                                                else
                                                    _[f[N]]=_[V[N]]-E[N];
                                                end;
                                            end;
                                        else
                                            if A<7 then
                                                _[H[N]][p[N]]=f[N];elseif A~=8 then
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8=m(l8);
                                                                n(_,T,T+l8-1,1,H8);
                                                                d[4]=H8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return P(_[f[N]],1,_[f[N]].n);
                                            else
                                                _[V[N]]=G(J[N],E[N]);
                                            end;
                                        end;
                                    end;
                                else
                                    if A<19 then
                                        if A>=16 then
                                            if A<17 then
                                                g=j[V[N]];
                                                g[4][g[6]][_[f[N]]]=_[H[N]];
                                            else
                                                if A~=18 then
                                                    _[f[N]][V[N]]=H[N];
                                                else
                                                    _[V[N]]=j[f[N]][E[N]];
                                                end;
                                            end;
                                        else
                                            if A<14 then
                                                g=f[N];
                                                _[g],_[g+1]=p[N],_[H[N]];
                                            else
                                                if A==15 then
                                                    _[f[N]]=_[V[N]]*H[N];
                                                else
                                                    N=if _[f[N]]then H[N]else V[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=22 then
                                            if A<24 then
                                                if A==23 then
                                                    y=i;
                                                    i,g={[8]=e,[6]=v,[9]=O,[7]=U,[5]=y},f[N];
                                                    O,v=_[g+2]+0,_[g+1]+0;
                                                    U=_[g]-O;
                                                    N=V[N];
                                                else
                                                    N=if _[f[N]]~=_[H[N]]then V[N]else N;
                                                end;
                                            else
                                                if A~=25 then
                                                    N=if _[V[N]]<H[N]then N else f[N];
                                                else
                                                    _[V[N]][H[N]]=_[f[N]];
                                                end;
                                            end;
                                        else
                                            if A<20 then
                                                _[f[N]]=p[N]*_[H[N]];elseif A~=21 then
                                                local T,d,l8=V[N],G(f[N],(x(G(I,(x(W(I,29),7))),536870911))),Q[5];
                                                local H8=G(l8[T],203489886);
                                                l8[T]=H8;
                                                l8,T=Q[4],H8+1;
                                                H8=F(l8,T);
                                                local J8,r8;
                                                if H8<128 then
                                                    J8,r8=H8,T+1;
                                                else
                                                    local y8=F(l8,T+1);
                                                    if y8<128 then
                                                        J8,r8=(H8-128)*128+y8,T+2;
                                                    else
                                                        local p8=F(l8,T+2);
                                                        if p8<128 then
                                                            J8,r8=(H8-128)*16384+(y8-128)+p8*128,T+3;
                                                        else
                                                            local z8=F(l8,T+3);
                                                            J8,r8=(H8-128)*128+(y8-128)*16384+(p8-128)+z8%128*2097152+(z8-z8%128)*2097152,T+4;
                                                        end;
                                                    end;
                                                end;
                                                T,H8=d*16843009,r8+J8;
                                                local y8=H8-J8%4;
                                                for J8=r8,y8-1,4 do
                                                    o(l8,J8,(G(S(l8,J8),T)));
                                                end;
                                                for T=y8,H8-1,1 do
                                                    M(l8,T,(G(F(l8,T),d)));
                                                end;
                                                V[N]=191;
                                                f[N]=52;
                                                H[N]=45;
                                                z[N]=65;
                                            else
                                                _[H[N]]=-_[f[N]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if A>=159 then
                            if A>=186 then
                                if A<199 then
                                    if A>=192 then
                                        if A>=195 then
                                            if A>=197 then
                                                if A==198 then
                                                    if b then
                                                        local T=V[N];
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                        d=H[N];
                                                        T=b[d];
                                                        if T then
                                                            T[4]=T;
                                                            T[5]=_[d];
                                                            T[6]=5;
                                                            b[d]=nil;
                                                        end;
                                                    end;
                                                else
                                                    _[V[N]]=K(_[H[N]],_[f[N]]);
                                                end;elseif A==196 then
                                                _[f[N]]=_[H[N]]~=V[N];
                                            else
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8,J8=T+l8-1,m(l8);
                                                                n(_,T,H8,1,J8);
                                                                d[4]=J8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[V[N]],P(_[f[N]],1,_[f[N]].n);
                                            end;elseif A<193 then
                                            _[H[N]]=_[f[N]][V[N]];elseif A~=194 then
                                            if b then
                                                local T=H[N];
                                                local d=b[T];
                                                if d then
                                                    d[4]=d;
                                                    d[5]=_[T];
                                                    d[6]=5;
                                                    b[T]=nil;
                                                end;
                                                T=V[N];
                                                d=b[T];
                                                if d then
                                                    d[4]=d;
                                                    d[5]=_[T];
                                                    d[6]=5;
                                                    b[T]=nil;
                                                end;
                                                T=f[N];
                                                d=b[T];
                                                if d then
                                                    d[4]=d;
                                                    d[5]=_[T];
                                                    d[6]=5;
                                                    b[T]=nil;
                                                end;
                                            end;
                                        else
                                            _[V[N]]=H[N]*_[f[N]];
                                        end;
                                    else
                                        if A<189 then
                                            if A<187 then
                                                g=j[f[N]];
                                                _[H[N]]=g[4][g[6]];
                                            else
                                                if A==188 then
                                                    _[H[N]](P(_[V[N]],1,_[V[N]].n));
                                                else
                                                    _[H[N]](_[f[N]]);
                                                end;
                                            end;
                                        else
                                            if A>=190 then
                                                if A~=191 then
                                                    _[V[N]]=E[N];
                                                else
                                                    _[f[N]](p[N],_[H[N]]);
                                                end;
                                            else
                                                _[f[N]]=K(p[N],_[H[N]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=206 then
                                        if A<209 then
                                            if A>=207 then
                                                if A==208 then
                                                    _[H[N]]=Q;
                                                    _[V[N+1]]=V;
                                                    _[V[N+2]]=z;
                                                    _[V[N+3]]=f;
                                                    N+=3;
                                                else
                                                    _[f[N]+_[V[N]]]=_[H[N]];
                                                end;
                                            else
                                                _[V[N]][E[N]]=_[f[N]];
                                            end;
                                        else
                                            if A>=211 then
                                                if A==212 then
                                                    _[H[N]]=W(_[V[N]],f[N]);
                                                else
                                                    _[f[N]]={};
                                                end;elseif A==210 then
                                                _[f[N]]=p[N].._[H[N]];
                                            else
                                                _[V[N]]=E[N]+_[f[N]];
                                            end;
                                        end;
                                    else
                                        if A<202 then
                                            if A>=200 then
                                                if A~=201 then
                                                    _[f[N]]=H;
                                                else
                                                    g,D,X,k=H[N],f[N],V[N],G(u,x(W(u,14),262143),(x(W(u,28),15)));
                                                    c=D<2097152 and 7 or 14;
                                                    a,Y=x(D,R(1,c)-1),W(D,c);
                                                    H[N]=G(g,43,(x(W(k,14),127)));
                                                    V[N]=G(X,110,(x(k,127)));
                                                    f[N]=G(a,78,(x(W(k,7),127)));
                                                    z[N]=G(Y,64,(x(W(k,21),127)));
                                                    N=N-1;
                                                end;
                                            else
                                                _[V[N]]=j[f[N]];
                                            end;
                                        else
                                            if A<204 then
                                                if A~=203 then
                                                    _[H[N]]=_[f[N]]>=_[V[N]];
                                                else
                                                    g=j[H[N]];
                                                    g[4][g[6]][J[N]]=_[V[N]];
                                                end;
                                            else
                                                if A~=205 then
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8,J8=T+l8-1,m(l8);
                                                                    n(_,T,H8,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[V[N]](_[H[N]]);
                                                else
                                                    local T,d,l8=V[N],_[H[N]],_[f[N]];
                                                    local H8,J8=x(d,4294967295),x(l8,4294967295);
                                                    local d,r8,y8,p8=x(H8,65535),W(H8,16),x(J8,65535),W(J8,16);
                                                    J8=x(d*y8+R(x(d*p8+r8*y8,65535),16),4294967295);
                                                    p8=nil;
                                                    repeat
                                                        l8=J8%4294967296;
                                                        if l8~=l8 then
                                                            p8=0;
                                                            break;
                                                        end;
                                                        p8=l8-l8%1;
                                                    until true;
                                                    _[T]=p8;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<172 then
                                    if A<165 then
                                        if A>=162 then
                                            if A>=163 then
                                                if A~=164 then
                                                    N=if V[N]~=_[f[N]]then H[N]else N;
                                                else
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local H8,J8=T+l8-1,m(l8);
                                                                    n(_,T,H8,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return E[N],P(_[f[N]],1,_[f[N]].n);
                                                end;
                                            else
                                                g,D,X=f[N],H[N],V[N];
                                                k=_[g];
                                                n(_,g+1,g+D,X+1,k);
                                            end;
                                        else
                                            if A<160 then
                                                g=f[N];
                                                local T,d,l8=U();
                                                if T then
                                                    _[g]=d;
                                                    _[g+1]=l8;
                                                    N=V[N];
                                                else
                                                    N=H[N];
                                                end;
                                                D,X,k=T,d,l8;
                                            else
                                                if A==161 then
                                                    _[V[N]]=_[f[N]]-_[H[N]];
                                                else
                                                    _[H[N]]=s[p[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=168 then
                                            if A<170 then
                                                if A~=169 then
                                                    _[H[N]]=f[N]/_[V[N]];
                                                else
                                                    _[f[N]]=_[H[N]]%p[N];
                                                end;elseif A~=171 then
                                                _[f[N]]=V[N];
                                            else
                                                _[V[N]]=x(_[H[N]],f[N]);
                                            end;
                                        else
                                            if A<166 then
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8=m(l8);
                                                                n(_,T,T+l8-1,1,H8);
                                                                d[4]=H8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return E[N],_[V[N]];elseif A==167 then
                                                N=if f[N]<_[H[N]]then N else V[N];
                                            else
                                                if b then
                                                    for T in L,b,nil do
                                                        local d=b[T];
                                                        if d then
                                                            d[4]=d;
                                                            d[5]=_[T];
                                                            d[6]=5;
                                                            b[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for T,d in L,C,nil do
                                                        local l8=d[5];
                                                        if C then
                                                            d=C[T];
                                                            if d then
                                                                local H8,J8=T+l8,m(l8);
                                                                n(_,T,H8-1,1,J8);
                                                                d[4]=J8;
                                                                d[6]=1;
                                                                C[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[H[N]];
                                            end;
                                        end;
                                    end;
                                else
                                    if A<179 then
                                        if A<175 then
                                            if A>=173 then
                                                if A==174 then
                                                    N=if p[N]<_[f[N]]then N else H[N];
                                                else
                                                    _[f[N]]=_[V[N]]==H[N];
                                                end;
                                            else
                                                _[H[N]]=not _[f[N]];
                                            end;
                                        else
                                            if A>=177 then
                                                if A~=178 then
                                                    g,D,X=f[N],V[N],H[N];
                                                    k=g+D;
                                                    c=_[k];
                                                    a=c.n;
                                                    Y=D+a-1;
                                                    c.n=Y;
                                                    n(c,1,a,D,c);
                                                    n(_,g+1,k-1,1,c);
                                                    _[g]=B(_[g](P(c,1,c.n)));
                                                else
                                                    g,D,X=f[N],H[N],V[N];
                                                    k,c=g+X-1,g+D;
                                                    a=_[c];
                                                    Y=a.n;
                                                    t=D+Y-1;
                                                    a.n=t;
                                                    n(a,1,Y,D,a);
                                                    n(_,g+1,c-1,1,a);
                                                    r=B(_[g](P(a,1,a.n)));
                                                    n(r,1,X,g,_);
                                                end;
                                            else
                                                if A==176 then
                                                    _[V[N]]=V;
                                                else
                                                    _[f[N]]=E[N]-_[V[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<182 then
                                            if A>=180 then
                                                if A==181 then
                                                    _[H[N]]=G(_[V[N]],_[f[N]]);
                                                else
                                                    g=V[N];
                                                    D,X,k=_[g],_[g+1],_[g+2];
                                                    _[g]=D(X,k);
                                                end;
                                            else
                                                _[V[N]](_[H[N]],_[f[N]]);
                                            end;
                                        else
                                            if A>=184 then
                                                if A==185 then
                                                    g=H[N];
                                                    _[g],_[g+1]=f[N],V[N];
                                                else
                                                    for T=H[N],V[N],1 do
                                                        _[T]=nil;
                                                    end;
                                                end;
                                            else
                                                if A==183 then
                                                    _[H[N]]=_[f[N]]>V[N];
                                                else
                                                    local T,d,l8=V[N],_[f[N]];
                                                    repeat
                                                        local H8=d%4294967296;
                                                        if H8~=H8 then
                                                            l8=0;
                                                            break;
                                                        end;
                                                        l8=H8-H8%1;
                                                    until true;
                                                    _[T]=l8;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local T;
                            if A>=132 then
                                if A<145 then
                                    if A>=138 then
                                        if A<141 then
                                            if A<139 then
                                                _[f[N]]=_[V[N]];elseif A~=140 then
                                                _[f[N]]=l[p[N]];
                                            else
                                                _[V[N]]=_[f[N]](_[H[N]]);
                                            end;elseif A<143 then
                                            if A==142 then
                                                _[V[N]]=_[H[N]]==_[f[N]];
                                            else
                                                _[V[N]]=_[H[N]](P(_[f[N]],1,_[f[N]].n));
                                            end;elseif A==144 then
                                            _[f[N]][H[N]]=p[N];
                                        else
                                            if b then
                                                for d in L,b,nil do
                                                    local l8=b[d];
                                                    if l8 then
                                                        l8[4]=l8;
                                                        l8[5]=_[d];
                                                        l8[6]=5;
                                                        b[d]=nil;
                                                    end;
                                                end;
                                            end;
                                            if C then
                                                for d,l8 in L,C,nil do
                                                    local H8=l8[5];
                                                    if C then
                                                        l8=C[d];
                                                        if l8 then
                                                            local J8,r8=d+H8-1,m(H8);
                                                            n(_,d,J8,1,r8);
                                                            l8[4]=r8;
                                                            l8[6]=1;
                                                            C[d]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return E[N],J[N];
                                        end;
                                    else
                                        if A>=135 then
                                            if A>=136 then
                                                if A==137 then
                                                    _[H[N]]=_[V[N]]//f[N];
                                                else
                                                    _[f[N]]=_[V[N]]<H[N];
                                                end;
                                            else
                                                _[V[N]]=_[H[N]]//_[f[N]];
                                            end;
                                        else
                                            if A<133 then
                                                _[V[N]]=K(_[f[N]],H[N]);
                                            else
                                                if A~=134 then
                                                    N=f[N];
                                                else
                                                    _[V[N]]=_[f[N]]%H[N];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<152 then
                                        if A<148 then
                                            if A<146 then
                                                U+=O;
                                                g=if O<=0 then U>=v else U<=v;
                                                if g then
                                                    _[H[N]]=U;
                                                    N=V[N];
                                                else
                                                    N=f[N];
                                                end;
                                            else
                                                if A~=147 then
                                                    N=if H[N]<=_[V[N]]then N else f[N];
                                                else
                                                    g,D,X=f[N],V[N],H[N];
                                                    k,c,a=g+X-1,g+D,B(_[g](P(_,g+1,g+D)));
                                                    n(a,1,X,g,_);
                                                end;
                                            end;
                                        else
                                            if A>=150 then
                                                if A~=151 then
                                                    local d,l8,H8=H[N],V[N],_[f[N]];
                                                    local J8,r8=x(l8,4294967295),x(H8,4294967295);
                                                    local l8,H8,y8,p8=x(J8,65535),W(J8,16),x(r8,65535),W(r8,16);
                                                    r8=x(l8*y8+R(x(l8*p8+H8*y8,65535),16),4294967295);
                                                    l8=nil;
                                                    repeat
                                                        H8=r8%4294967296;
                                                        if H8~=H8 then
                                                            l8=0;
                                                            break;
                                                        end;
                                                        l8=H8-H8%1;
                                                    until true;
                                                    _[d]=l8;
                                                else
                                                    _[H[N]]=G(_[V[N]],f[N]);
                                                end;
                                            else
                                                if A==149 then
                                                    I=_[V[N]];
                                                else
                                                    _[H[N]]=_[f[N]]/_[V[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        local d=X;
                                        if A>=155 then
                                            if A<157 then
                                                if A==156 then
                                                    D,g=(G(f[N],(x(G(I,(x(W(I,29),7))),536870911)))),V[N]+1;
                                                    for l8=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        V[g]=G(V[g],(x(W(D,0),127)));
                                                        f[g]=G(f[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        z[g]=G(z[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    z[N]=65;
                                                else
                                                    _[H[N]]=_[V[N]]..J[N];
                                                end;
                                            else
                                                if A==158 then
                                                    g=H[N];
                                                    _[g],_[g+1]=J[N],V[N];
                                                else
                                                    _[V[N]]=x(H[N],_[f[N]]);
                                                end;
                                            end;
                                        else
                                            local l8=D;
                                            if A>=153 then
                                                T=g;
                                                if A==154 then
                                                    _[V[N]](E[N],J[N]);
                                                else
                                                    g=f[N];
                                                    X=g+H[N];
                                                    if b then
                                                        for H8 in L,b,nil do
                                                            local J8=b[H8];
                                                            if J8 then
                                                                J8[4]=J8;
                                                                J8[5]=_[H8];
                                                                J8[6]=5;
                                                                b[H8]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for H8,J8 in L,C,nil do
                                                            local r8=J8[5];
                                                            if C then
                                                                J8=C[H8];
                                                                if J8 then
                                                                    local y8=m(r8);
                                                                    n(_,H8,H8+r8-1,1,y8);
                                                                    J8[4]=y8;
                                                                    J8[6]=1;
                                                                    C[H8]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[g](P(_,g+1,X));
                                                end;
                                                g=T;
                                            else
                                                g=H[N];
                                                _[g],_[g+1]=_[f[N]],_[V[N]];
                                            end;
                                            D=l8;
                                        end;
                                        X=d;
                                    end;
                                end;
                            else
                                if A>=119 then
                                    if A<125 then
                                        if A>=122 then
                                            if A<123 then
                                                g=H[N];
                                                _[g],_[g+1]=_[f[N]],V[N];
                                            else
                                                if A~=124 then
                                                    g=f[N];
                                                    _[g],_[g+1]=H[N],p[N];
                                                else
                                                    _[f[N]]=V[N]+_[H[N]];
                                                end;
                                            end;
                                        else
                                            T=g;
                                            if A<120 then
                                                local d;
                                                local l8,H8,J8=H[N],J[N],p[N];
                                                local p=J8[-1];
                                                if p then
                                                    local r8=#p/3;
                                                    if r8>0 then
                                                        d={};
                                                        local y8,p8=b,C;
                                                        for z8=1,r8,1 do
                                                            local r8=(z8-1)*3;
                                                            local V8,E8=p[r8+1],p[r8+3];
                                                            if V8==3 then
                                                                y8=y8 or{};
                                                                local Q8=y8[E8];
                                                                if Q8 then
                                                                 else
                                                                    Q8={[6]=E8,[4]=_};
                                                                    y8[E8]=Q8;
                                                                end;
                                                                d[z8]=Q8;
                                                            else
                                                                if V8==1 then
                                                                    d[z8]=_[E8];
                                                                else
                                                                    if V8==0 then
                                                                        d[z8]=j[E8];
                                                                    else
                                                                        if V8==2 then
                                                                            p8=p8 or{};
                                                                            local V8=p8[E8];
                                                                            if V8 then
                                                                             else
                                                                                V8={[5]=p[r8+2],[6]=E8,[4]=_};
                                                                                p8[E8]=V8;
                                                                            end;
                                                                            d[z8]=V8;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        b,C=y8,p8;
                                                    else
                                                    end;
                                                else
                                                end;
                                                p=J8[0];
                                                J8[p]=d;
                                                local d=H8(P(J8,1,J8[-2]));
                                                J8[p]=nil;
                                                _[l8]=d;
                                            else
                                                if A~=121 then
                                                    _[f[N]]=_[H[N]]/V[N];
                                                else
                                                    if b then
                                                        for p in L,b,nil do
                                                            local d=b[p];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[p];
                                                                d[6]=5;
                                                                b[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for p,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[p];
                                                                if d then
                                                                    local H8,J8=p+l8-1,m(l8);
                                                                    n(_,p,H8,1,J8);
                                                                    d[4]=J8;
                                                                    d[6]=1;
                                                                    C[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    g=V[N];
                                                    return P(_,g,g+f[N]-1);
                                                end;
                                            end;
                                            g=T;
                                        end;
                                    else
                                        if A>=128 then
                                            if A>=130 then
                                                if A==131 then
                                                    if b then
                                                        for p in L,b,nil do
                                                            local T=b[p];
                                                            if T then
                                                                T[4]=T;
                                                                T[5]=_[p];
                                                                T[6]=5;
                                                                b[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for p,T in L,C,nil do
                                                            local d=T[5];
                                                            if C then
                                                                T=C[p];
                                                                if T then
                                                                    local l8,H8=p+d-1,m(d);
                                                                    n(_,p,l8,1,H8);
                                                                    T[4]=H8;
                                                                    T[6]=1;
                                                                    C[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[f[N]](_[V[N]],_[H[N]]);
                                                else
                                                    _[V[N]]=x(_[f[N]],E[N]);
                                                end;elseif A~=129 then
                                                _[H[N]]=u;
                                            else
                                                _[f[N]]=w(_[H[N]]);
                                            end;
                                        else
                                            if A<126 then
                                                g,D,X,k=G(u,x(W(u,14),262143),(x(W(u,28),15))),V[N],f[N],H[N];
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                a,Y=W(X,c),x(X,R(1,c)-1);
                                                f[N]=G(Y,107,(x(W(g,7),127)));
                                                V[N]=G(D,43,(x(g,127)));
                                                z[N]=G(a,52,(x(W(g,21),127)));
                                                H[N]=G(k,113,(x(W(g,14),127)));
                                                N=N-1;
                                            else
                                                if A~=127 then
                                                    _[H[N]]=x(J[N],_[V[N]]);elseif b then
                                                    local p=f[N];
                                                    local T=b[p];
                                                    if T then
                                                        T[4]=T;
                                                        T[5]=_[p];
                                                        T[6]=5;
                                                        b[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<112 then
                                        if A>=109 then
                                            if A<110 then
                                                g,D,X=H[N],f[N],V[N];
                                                k=g+D;
                                                _[g]=B(_[g](P(_,g+1,k)));
                                            else
                                                if A==111 then
                                                    u=_[f[N]];
                                                else
                                                    _[f[N]]=_[H[N]]<=_[V[N]];
                                                end;
                                            end;
                                        else
                                            if A<107 then
                                                y=i;
                                                i,g,D={[8]=e,[6]=v,[9]=O,[7]=U,[5]=y},f[N],h(q);
                                                D(l,_[g],_[g+1],_[g+2]);
                                                e=V[N];
                                                N,U=H[N],D;
                                            else
                                                if A~=108 then
                                                    U,v,O=i[7],i[6],i[9];
                                                    e,i=i[8],i[5];
                                                else
                                                    g=j[V[N]];
                                                    g[4][g[6]][_[f[N]]]=H[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<115 then
                                            if A>=113 then
                                                if A==114 then
                                                    _[H[N]]=_[V[N]][J[N]];
                                                else
                                                    N=_[H[N]];
                                                end;
                                            else
                                                _[f[N]]=_[V[N]]+H[N];
                                            end;
                                        else
                                            if A<117 then
                                                if A==116 then
                                                    g=H[N];
                                                    _[g],_[g+1]=V[N],_[f[N]];
                                                else
                                                    _[V[N]][_[H[N]]]=f[N];
                                                end;
                                            else
                                                if A~=118 then
                                                    _[V[N]]=_[f[N]][_[H[N]]];
                                                else
                                                    _[f[N]]=G(E[N],_[V[N]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    N=N+1;
                end;
            else
            end;
            if A8==130 then
                while true do
                    local A=V[N];
                    if A>=91 then
                        if A>=137 then
                            if A>=160 then
                                if A<171 then
                                    if A>=165 then
                                        if A<168 then
                                            if A>=166 then
                                                if A==167 then
                                                    if b then
                                                        local y=f[N];
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                        p=z[N];
                                                        y=b[p];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[p];
                                                            y[6]=5;
                                                            b[p]=nil;
                                                        end;
                                                    end;
                                                else
                                                    _[f[N]]=_[H[N]]+z[N];
                                                end;
                                            else
                                                u=_[z[N]];
                                            end;
                                        else
                                            if A<169 then
                                                _[H[N]]=s[Z[N]];
                                            else
                                                if A==170 then
                                                    N=if _[f[N]]<=z[N]then N else H[N];
                                                else
                                                    _[f[N]]=_[H[N]]==_[z[N]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<162 then
                                            if A~=161 then
                                                _[z[N]]=_[H[N]]*f[N];
                                            else
                                                N=_[f[N]];
                                            end;
                                        else
                                            if A>=163 then
                                                if A==164 then
                                                    _[f[N]]=_[z[N]+_[H[N]]];
                                                else
                                                    l[f[N]]=_[H[N]];
                                                end;
                                            else
                                                N=if _[z[N]]<=_[H[N]]then N else f[N];
                                            end;
                                        end;
                                    end;
                                else
                                    if A<177 then
                                        if A<174 then
                                            if A<172 then
                                                if b then
                                                    for y in L,b,nil do
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,p in L,C,nil do
                                                        local T=p[5];
                                                        if C then
                                                            p=C[y];
                                                            if p then
                                                                local d=m(T);
                                                                n(_,y,y+T-1,1,d);
                                                                p[4]=d;
                                                                p[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;elseif A~=173 then
                                                _[z[N]]=x(J[N],_[H[N]]);
                                            else
                                                g=f[N];
                                                local y,p,T=U();
                                                if y then
                                                    _[g]=p;
                                                    _[g+1]=T;
                                                    N=z[N];
                                                else
                                                    N=H[N];
                                                end;
                                                D,X,k=y,p,T;
                                            end;
                                        else
                                            if A>=175 then
                                                if A==176 then
                                                    local y,p,T=f[N],G(z[N],(x(G(u,(x(W(u,29),7))),536870911))),Q[5];
                                                    local d=G(T[y],203489886);
                                                    T[y]=d;
                                                    T,y=Q[4],d+1;
                                                    d=F(T,y);
                                                    local l8,A8;
                                                    if d<128 then
                                                        l8,A8=d,y+1;
                                                    else
                                                        local H8=F(T,y+1);
                                                        if H8<128 then
                                                            l8,A8=(d-128)*128+H8,y+2;
                                                        else
                                                            local J8=F(T,y+2);
                                                            if J8<128 then
                                                                l8,A8=(d-128)*16384+(H8-128)+J8*128,y+3;
                                                            else
                                                                local r8=F(T,y+3);
                                                                l8,A8=(d-128)*128+(H8-128)*16384+(J8-128)+r8%128*2097152+(r8-r8%128)*2097152,y+4;
                                                            end;
                                                        end;
                                                    end;
                                                    y,d=p*16843009,A8+l8;
                                                    local H8=d-l8%4;
                                                    for l8=A8,H8-1,4 do
                                                        o(T,l8,(G(S(T,l8),y)));
                                                    end;
                                                    for y=H8,d-1,1 do
                                                        M(T,y,(G(F(T,y),p)));
                                                    end;
                                                    f[N]=240;
                                                    z[N]=192;
                                                    H[N]=208;
                                                    V[N]=148;
                                                else
                                                    _[H[N]]=_[z[N]]~=_[f[N]];
                                                end;
                                            else
                                                local y,p,T=H[N],f[N],Q[5];
                                                local d=G(T[y],203489886);
                                                T[y]=d;
                                                y,T=Q[4],d+1;
                                                d=F(y,T);
                                                local l8,A8;
                                                if d<128 then
                                                    l8,A8=d,T+1;
                                                else
                                                    local H8=F(y,T+1);
                                                    if H8<128 then
                                                        l8,A8=(d-128)*128+H8,T+2;
                                                    else
                                                        local J8=F(y,T+2);
                                                        if J8<128 then
                                                            l8,A8=(d-128)*16384+(H8-128)+J8*128,T+3;
                                                        else
                                                            local r8=F(y,T+3);
                                                            l8,A8=(d-128)*128+(H8-128)*16384+(J8-128)+r8%128*2097152+(r8-r8%128)*2097152,T+4;
                                                        end;
                                                    end;
                                                end;
                                                T,d=p*16843009,A8+l8;
                                                local H8=d-l8%4;
                                                for l8=A8,H8-1,4 do
                                                    o(y,l8,(G(S(y,l8),T)));
                                                end;
                                                for T=H8,d-1,1 do
                                                    M(y,T,(G(F(y,T),p)));
                                                end;
                                                H[N]=134;
                                                f[N]=211;
                                                z[N]=22;
                                                V[N]=148;
                                            end;
                                        end;
                                    else
                                        if A<180 then
                                            if A<178 then
                                                _[H[N]]=x(z[N],_[f[N]]);
                                            else
                                                if A~=179 then
                                                    g,D=z[N],_[f[N]];
                                                    _[g+1]=D;
                                                    _[g]=D[E[N]];
                                                else
                                                    if b then
                                                        for y in L,b,nil do
                                                            local p=b[y];
                                                            if p then
                                                                p[4]=p;
                                                                p[5]=_[y];
                                                                p[6]=5;
                                                                b[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for y,p in L,C,nil do
                                                            local T=p[5];
                                                            if C then
                                                                p=C[y];
                                                                if p then
                                                                    local d=m(T);
                                                                    n(_,y,y+T-1,1,d);
                                                                    p[4]=d;
                                                                    p[6]=1;
                                                                    C[y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[z[N]],_[H[N]];
                                                end;
                                            end;
                                        else
                                            if A>=181 then
                                                if A~=182 then
                                                    U+=O;
                                                    g=if O<=0 then U>=v else U<=v;
                                                    if g then
                                                        _[z[N]]=U;
                                                        N=H[N];
                                                    else
                                                        N=f[N];
                                                    end;
                                                else
                                                    g=f[N];
                                                    _[g],_[g+1]=_[H[N]],z[N];
                                                end;
                                            else
                                                _[H[N]]=u;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A>=148 then
                                    if A<154 then
                                        if A<151 then
                                            if A>=149 then
                                                if A==150 then
                                                    g,D,X=z[N],f[N],H[N];
                                                    k=g+D;
                                                    c=_[k];
                                                    a=c.n;
                                                    Y=D+a-1;
                                                    c.n=Y;
                                                    n(c,1,a,D,c);
                                                    n(_,g+1,k-1,1,c);
                                                    _[g]=B(_[g](P(c,1,c.n)));
                                                else
                                                    U,v,O,e=i[7],i[6],i[9],i[8];
                                                    i=i[5];
                                                end;
                                            else
                                            end;
                                        else
                                            if A<152 then
                                                _[z[N]]=G(H[N],_[f[N]]);elseif A~=153 then
                                                for y=f[N],H[N],1 do
                                                    _[y]=nil;
                                                end;
                                            else
                                                _[f[N]]=_[H[N]];
                                            end;
                                        end;
                                    else
                                        if A<157 then
                                            if A>=155 then
                                                if A==156 then
                                                    _[f[N]]=z[N]^_[H[N]];
                                                else
                                                    _[z[N]][_[H[N]]]=_[f[N]];
                                                end;
                                            else
                                                _[H[N]]=_[z[N]]/f[N];
                                            end;elseif A>=158 then
                                            if A==159 then
                                                _[f[N]]=_[H[N]]*_[z[N]];
                                            else
                                                _[f[N]]=_[z[N]]-E[N];
                                            end;
                                        else
                                            _[z[N]]=_[f[N]]==H[N];
                                        end;
                                    end;
                                else
                                    if A>=142 then
                                        if A<145 then
                                            if A<143 then
                                                _[z[N]]=_[H[N]](_[f[N]]);elseif A~=144 then
                                                _[z[N]]=_[f[N]]-_[H[N]];
                                            else
                                                _[f[N]]=#_[z[N]];
                                            end;
                                        else
                                            if A<146 then
                                                g=j[H[N]];
                                                g[4][g[6]]=_[f[N]];
                                            else
                                                if A~=147 then
                                                    if b then
                                                        for y in L,b,nil do
                                                            local p=b[y];
                                                            if p then
                                                                p[4]=p;
                                                                p[5]=_[y];
                                                                p[6]=5;
                                                                b[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for y,p in L,C,nil do
                                                            local T=p[5];
                                                            if C then
                                                                p=C[y];
                                                                if p then
                                                                    local d=m(T);
                                                                    n(_,y,y+T-1,1,d);
                                                                    p[4]=d;
                                                                    p[6]=1;
                                                                    C[y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[f[N]](P(_[H[N]],1,_[H[N]].n));
                                                else
                                                    N=if J[N]<=_[H[N]]then N else z[N];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A<139 then
                                            if A==138 then
                                                if b then
                                                    for y in L,b,nil do
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,p in L,C,nil do
                                                        local T=p[5];
                                                        if C then
                                                            p=C[y];
                                                            if p then
                                                                local d=m(T);
                                                                n(_,y,y+T-1,1,d);
                                                                p[4]=d;
                                                                p[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[f[N]];
                                            else
                                                _[z[N]]=_[H[N]]+J[N];
                                            end;elseif A<140 then
                                            _[H[N]]=_[f[N]]..Z[N];elseif A~=141 then
                                            _[H[N]]=W(_[f[N]],z[N]);
                                        else
                                            _[z[N]]=B(_[f[N]](P(_[H[N]],1,_[H[N]].n)));
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A>=114 then
                                if A<125 then
                                    if A<119 then
                                        if A<116 then
                                            if A~=115 then
                                                _[H[N]](_[f[N]]);
                                            else
                                                if b then
                                                    for y in L,b,nil do
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,p in L,C,nil do
                                                        local T=p[5];
                                                        if C then
                                                            p=C[y];
                                                            if p then
                                                                local d,l8=y+T-1,m(T);
                                                                n(_,y,d,1,l8);
                                                                p[4]=l8;
                                                                p[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[z[N]](_[H[N]],_[f[N]]);
                                            end;elseif A<117 then
                                            _[f[N]]=z;elseif A~=118 then
                                            _[z[N]]=j[f[N]][E[N]];elseif b then
                                            local y=z[N];
                                            local p=b[y];
                                            if p then
                                                p[4]=p;
                                                p[5]=_[y];
                                                p[6]=5;
                                                b[y]=nil;
                                            end;
                                            y=f[N];
                                            p=b[y];
                                            if p then
                                                p[4]=p;
                                                p[5]=_[y];
                                                p[6]=5;
                                                b[y]=nil;
                                            end;
                                            p=H[N];
                                            y=b[p];
                                            if y then
                                                y[4]=y;
                                                y[5]=_[p];
                                                y[6]=5;
                                                b[p]=nil;
                                            end;
                                        end;
                                    else
                                        if A>=122 then
                                            if A<123 then
                                                N=z[N];
                                            else
                                                if A==124 then
                                                    _[H[N]][_[z[N]]]=J[N];
                                                else
                                                    _[f[N]]=z[N];
                                                end;
                                            end;
                                        else
                                            if A>=120 then
                                                if A~=121 then
                                                    _[f[N]]=H[N]+_[z[N]];
                                                else
                                                    N=if J[N]<_[z[N]]then N else H[N];
                                                end;
                                            else
                                                _[z[N]](P(_[f[N]],1,_[f[N]].n));
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=131 then
                                        if A<134 then
                                            if A<132 then
                                                _[z[N]]=_[f[N]]();
                                            else
                                                if A==133 then
                                                    g,D,X,k=G(u,x(W(u,14),262143),(x(W(u,28),15))),f[N],z[N],H[N];
                                                    c=X<2097152 and 7 or 14;
                                                    a,Y=W(X,c),x(X,R(1,c)-1);
                                                    V[N]=G(a,108,(x(W(g,21),127)));
                                                    H[N]=G(k,118,(x(W(g,14),127)));
                                                    f[N]=G(D,44,(x(g,127)));
                                                    z[N]=G(Y,95,(x(W(g,7),127)));
                                                    N=N-1;
                                                else
                                                    _[f[N]]=x(_[H[N]],_[z[N]]);
                                                end;
                                            end;
                                        else
                                            if A<135 then
                                                _[z[N]]=_[H[N]]%_[f[N]];elseif A==136 then
                                                local y,p,T=f[N],z[N],_[H[N]];
                                                local d,l8=x(p,4294967295),x(T,4294967295);
                                                local p,A8,H8,J8=x(d,65535),W(d,16),x(l8,65535),W(l8,16);
                                                T=x(p*H8+R(x(p*J8+A8*H8,65535),16),4294967295);
                                                H8=nil;
                                                repeat
                                                    d=T%4294967296;
                                                    if d~=d then
                                                        H8=0;
                                                        break;
                                                    end;
                                                    H8=d-d%1;
                                                until true;
                                                _[y]=H8;
                                            else
                                                _[f[N]]=_[H[N]](Z[N]);
                                            end;
                                        end;
                                    else
                                        local y,p=D,X;
                                        if A<128 then
                                            if A>=126 then
                                                if A==127 then
                                                    g=j[H[N]];
                                                    g[4][g[6]][_[f[N]]]=_[z[N]];
                                                else
                                                    g=f[N];
                                                    X=g+z[N];
                                                    if b then
                                                        for T in L,b,nil do
                                                            local d=b[T];
                                                            if d then
                                                                d[4]=d;
                                                                d[5]=_[T];
                                                                d[6]=5;
                                                                b[T]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for T,d in L,C,nil do
                                                            local l8=d[5];
                                                            if C then
                                                                d=C[T];
                                                                if d then
                                                                    local A8=m(l8);
                                                                    n(_,T,T+l8-1,1,A8);
                                                                    d[4]=A8;
                                                                    d[6]=1;
                                                                    C[T]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[g](P(_,g+1,X));
                                                end;
                                            else
                                                _[z[N]]=J[N].._[H[N]];
                                            end;
                                        else
                                            if A>=129 then
                                                if A==130 then
                                                    _[H[N]]=x(_[z[N]],J[N]);
                                                else
                                                    _[H[N]]=z[N]-_[f[N]];
                                                end;
                                            else
                                                _[H[N]]=l[f[N]];
                                            end;
                                        end;
                                        D,X=y,p;
                                    end;
                                end;
                            else
                                if A<102 then
                                    if A<96 then
                                        if A>=93 then
                                            if A>=94 then
                                                if A~=95 then
                                                    I=_[f[N]];
                                                else
                                                    N=if _[H[N]]~=Z[N]then f[N]else N;
                                                end;
                                            else
                                                _[f[N]]=V;
                                            end;
                                        else
                                            N=if A~=92 then if _[f[N]]~=H[N]then z[N]else N else if _[H[N]]<_[z[N]]then N else f[N];
                                        end;
                                    else
                                        if A>=99 then
                                            if A<100 then
                                                g=f[N];
                                                local y,p=U();
                                                if y then
                                                    _[g]=p;
                                                    N=z[N];
                                                else
                                                    N=H[N];
                                                end;
                                                D,X=y,p;
                                            else
                                                if A==101 then
                                                    N=if z[N]<_[H[N]]then N else f[N];
                                                else
                                                    local y,p,T=f[N],_[z[N]],_[H[N]];
                                                    local d,l8=x(p,4294967295),x(T,4294967295);
                                                    local p,T,A8,H8=x(d,65535),W(d,16),x(l8,65535),W(l8,16);
                                                    d=x(p*A8+R(x(p*H8+T*A8,65535),16),4294967295);
                                                    l8=nil;
                                                    repeat
                                                        p=d%4294967296;
                                                        if p~=p then
                                                            l8=0;
                                                            break;
                                                        end;
                                                        l8=p-p%1;
                                                    until true;
                                                    _[y]=l8;
                                                end;
                                            end;
                                        else
                                            if A>=97 then
                                                if A==98 then
                                                    l[J[N]]=_[z[N]];
                                                else
                                                    _[z[N]]=K(_[f[N]],E[N]);
                                                end;
                                            else
                                                _[f[N]]=G(_[z[N]],E[N]);
                                            end;
                                        end;
                                    end;
                                else
                                    if A<108 then
                                        if A<105 then
                                            if A<103 then
                                                _[z[N]][J[N]]=H[N];elseif A==104 then
                                                _[H[N]]=K(J[N],_[z[N]]);
                                            else
                                                _[z[N]]=K(_[H[N]],f[N]);
                                            end;
                                        else
                                            if A<106 then
                                                _[z[N]]=_[H[N]]//_[f[N]];
                                            else
                                                if A==107 then
                                                    _[z[N]]();
                                                else
                                                    g=j[H[N]];
                                                    _[f[N]]=g[4][g[6]][_[z[N]]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if A>=111 then
                                            if A<112 then
                                                g,D,X=H[N],z[N],f[N];
                                                k,c=g+X-1,g+D;
                                                a=_[c];
                                                Y=a.n;
                                                t=D+Y-1;
                                                a.n=t;
                                                n(a,1,Y,D,a);
                                                n(_,g+1,c-1,1,a);
                                                r=B(_[g](P(a,1,a.n)));
                                                n(r,1,X,g,_);
                                            else
                                                if A==113 then
                                                    g=j[z[N]];
                                                    _[f[N]]=g[4][g[6]];
                                                else
                                                    _[H[N]]=G(_[z[N]],_[f[N]]);
                                                end;
                                            end;
                                        else
                                            if A>=109 then
                                                if A~=110 then
                                                    _[z[N]]=_[f[N]]/E[N];
                                                else
                                                    _[z[N]]=_[H[N]]==J[N];
                                                end;
                                            else
                                                local r,y,p=H[N],_[f[N]];
                                                repeat
                                                    local t=y%4294967296;
                                                    if t~=t then
                                                        p=0;
                                                        break;
                                                    end;
                                                    p=t-t%1;
                                                until true;
                                                _[r]=p;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if A>=45 then
                            if A<68 then
                                if A<56 then
                                    if A>=50 then
                                        if A>=53 then
                                            if A<54 then
                                                if b then
                                                    local r=H[N];
                                                    local y=b[r];
                                                    if y then
                                                        y[4]=y;
                                                        y[5]=_[r];
                                                        y[6]=5;
                                                        b[r]=nil;
                                                    end;
                                                end;
                                            else
                                                if A~=55 then
                                                    _[H[N]]=Q;
                                                    _[f[N+1]]=V;
                                                    _[f[N+2]]=z;
                                                    N+=2;
                                                else
                                                    _[H[N]][J[N]]=_[z[N]];
                                                end;
                                            end;
                                        else
                                            if A>=51 then
                                                if A~=52 then
                                                    _[z[N]]=not _[H[N]];
                                                else
                                                    if b then
                                                        for r in L,b,nil do
                                                            local y=b[r];
                                                            if y then
                                                                y[4]=y;
                                                                y[5]=_[r];
                                                                y[6]=5;
                                                                b[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r,y in L,C,nil do
                                                            local p=y[5];
                                                            if C then
                                                                y=C[r];
                                                                if y then
                                                                    local t,T=r+p,m(p);
                                                                    n(_,r,t-1,1,T);
                                                                    y[4]=T;
                                                                    y[6]=1;
                                                                    C[r]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return Z[N],J[N];
                                                end;
                                            else
                                                if b then
                                                    for r in L,b,nil do
                                                        local y=b[r];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[r];
                                                            y[6]=5;
                                                            b[r]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r,y in L,C,nil do
                                                        local p=y[5];
                                                        if C then
                                                            y=C[r];
                                                            if y then
                                                                local t,T=r+p-1,m(p);
                                                                n(_,r,t,1,T);
                                                                y[4]=T;
                                                                y[6]=1;
                                                                C[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return P(_[z[N]],1,_[z[N]].n);
                                            end;
                                        end;
                                    else
                                        if A<47 then
                                            if A==46 then
                                                _[f[N]]=w(_[z[N]]);
                                            else
                                                _[f[N]]=G(Z[N],_[H[N]]);
                                            end;elseif A>=48 then
                                            if A==49 then
                                                _[z[N]]=E[N]+_[f[N]];
                                            else
                                                local r,y,p=f[N],G(z[N],(x(G(I,(x(W(I,29),7))),536870911))),Q[5];
                                                local t=G(p[r],203489886);
                                                p[r]=t;
                                                p,r=Q[4],t+1;
                                                t=F(p,r);
                                                local T,d;
                                                if t<128 then
                                                    T,d=t,r+1;
                                                else
                                                    local w=F(p,r+1);
                                                    if w<128 then
                                                        T,d=(t-128)*128+w,r+2;
                                                    else
                                                        local l8=F(p,r+2);
                                                        if l8<128 then
                                                            T,d=(t-128)*16384+(w-128)+l8*128,r+3;
                                                        else
                                                            local A8=F(p,r+3);
                                                            T,d=(t-128)*128+(w-128)*16384+(l8-128)+A8%128*2097152+(A8-A8%128)*2097152,r+4;
                                                        end;
                                                    end;
                                                end;
                                                t,r=y*16843009,d+T;
                                                local w=r-T%4;
                                                for T=d,w-1,4 do
                                                    o(p,T,(G(S(p,T),t)));
                                                end;
                                                for t=w,r-1,1 do
                                                    M(p,t,(G(F(p,t),y)));
                                                end;
                                                f[N]=211;
                                                z[N]=110;
                                                H[N]=106;
                                                V[N]=148;
                                            end;
                                        else
                                            _[f[N]](E[N],Z[N]);
                                        end;
                                    end;
                                else
                                    if A<62 then
                                        if A<59 then
                                            if A>=57 then
                                                if A~=58 then
                                                    _[z[N]]=l;
                                                else
                                                    _[f[N]][Z[N]]=E[N];
                                                end;
                                            else
                                                _[z[N]]=B(_[H[N]]());
                                            end;elseif A>=60 then
                                            if A==61 then
                                                _[H[N]]=_[z[N]][J[N]];
                                            else
                                                _[H[N]]=_[f[N]]*Z[N];
                                            end;
                                        else
                                            _[z[N]](E[N]);
                                        end;
                                    else
                                        if A<65 then
                                            if A<63 then
                                                g,D,X=H[N],f[N],z[N];
                                                k,c=_[g],g+D;
                                                a=_[c];
                                                n(_,g+1,c-1,X+1,k);
                                                n(a,1,a.n,X+D,k);
                                            else
                                                if A~=64 then
                                                    g=f[N];
                                                    _[g],_[g+1]=H[N],_[z[N]];
                                                else
                                                    _[f[N]][z[N]]=_[H[N]];
                                                end;
                                            end;
                                        else
                                            if A<66 then
                                                _[f[N]]=-_[z[N]];
                                            else
                                                if A==67 then
                                                    D,g=z[N],f[N]+1;
                                                    for r=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        f[g]=G(f[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=148;
                                                else
                                                    _[f[N]]=G(_[z[N]],H[N]);
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<79 then
                                    if A>=73 then
                                        local r=g;
                                        if A<76 then
                                            if A<74 then
                                                _[f[N]]=_[z[N]]>H[N];elseif A~=75 then
                                                if b then
                                                    for y in L,b,nil do
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,p in L,C,nil do
                                                        local t=p[5];
                                                        if C then
                                                            p=C[y];
                                                            if p then
                                                                local T,d=y+t,m(t);
                                                                n(_,y,T-1,1,d);
                                                                p[4]=d;
                                                                p[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                g=f[N];
                                                return P(_,g,g+H[N]-1);
                                            else
                                                if b then
                                                    for y in L,b,nil do
                                                        local p=b[y];
                                                        if p then
                                                            p[4]=p;
                                                            p[5]=_[y];
                                                            p[6]=5;
                                                            b[y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for y,p in L,C,nil do
                                                        local t=p[5];
                                                        if C then
                                                            p=C[y];
                                                            if p then
                                                                local T=m(t);
                                                                n(_,y,y+t-1,1,T);
                                                                p[4]=T;
                                                                p[6]=1;
                                                                C[y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[f[N]],_[H[N]],_[z[N]];
                                            end;elseif A>=77 then
                                            if A==78 then
                                                _[f[N]]=_[H[N]].._[z[N]];
                                            else
                                                _[z[N]](_[f[N]],E[N]);
                                            end;
                                        else
                                            _[f[N]]=f;
                                        end;
                                        g=r;
                                    else
                                        if A>=70 then
                                            if A<71 then
                                                j[f[N]][_[H[N]]]=_[z[N]];
                                            else
                                                if A==72 then
                                                    _[f[N]](_[z[N]],P(_[H[N]],1,_[H[N]].n));
                                                else
                                                    N=if _[z[N]]<H[N]then N else f[N];
                                                end;
                                            end;
                                        else
                                            if A~=69 then
                                                _[f[N]]=_[z[N]]<=_[H[N]];
                                            else
                                                g,D,X=f[N],z[N],H[N];
                                                k=g+D;
                                                _[g]=B(_[g](P(_,g+1,k)));
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=85 then
                                        if A>=88 then
                                            if A<89 then
                                                _[z[N]]=f[N]*_[H[N]];elseif A~=90 then
                                                if b then
                                                    for r in L,b,nil do
                                                        local y=b[r];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[r];
                                                            y[6]=5;
                                                            b[r]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r,y in L,C,nil do
                                                        local p=y[5];
                                                        if C then
                                                            y=C[r];
                                                            if y then
                                                                local t=m(p);
                                                                n(_,r,r+p-1,1,t);
                                                                y[4]=t;
                                                                y[6]=1;
                                                                C[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return Z[N],_[H[N]];
                                            else
                                                _[H[N]](Z[N],_[f[N]]);
                                            end;
                                        else
                                            if A>=86 then
                                                if A~=87 then
                                                    g=H[N];
                                                    _[g],_[g+1]=z[N],J[N];
                                                else
                                                    if b then
                                                        for r in L,b,nil do
                                                            local y=b[r];
                                                            if y then
                                                                y[4]=y;
                                                                y[5]=_[r];
                                                                y[6]=5;
                                                                b[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r,y in L,C,nil do
                                                            local p=y[5];
                                                            if C then
                                                                y=C[r];
                                                                if y then
                                                                    local t,T=r+p-1,m(p);
                                                                    n(_,r,t,1,T);
                                                                    y[4]=T;
                                                                    y[6]=1;
                                                                    C[r]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[f[N]]();
                                                end;
                                            else
                                                _[H[N]](_[z[N]],_[f[N]]);
                                            end;
                                        end;
                                    else
                                        if A<82 then
                                            if A<80 then
                                                _[f[N]]=_[z[N]][H[N]];elseif A~=81 then
                                                _[z[N]]=J[N];
                                            else
                                                _[H[N]]=Q;
                                            end;
                                        else
                                            if A>=83 then
                                                if A~=84 then
                                                    j[f[N]][E[N]]=Z[N];
                                                else
                                                    D,g=(G(z[N],(x(G(I,(x(W(I,29),7))),536870911)))),f[N]+1;
                                                    for r=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        f[g]=G(f[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=148;
                                                end;
                                            else
                                                _[z[N]]=x(_[H[N]],f[N]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A>=22 then
                                if A<33 then
                                    if A>=27 then
                                        if A<30 then
                                            if A>=28 then
                                                if A==29 then
                                                    _[f[N]]=_[H[N]]~=z[N];
                                                else
                                                    g,D,X=H[N],f[N],z[N];
                                                    k=_[g];
                                                    n(_,g+1,g+D,X+1,k);
                                                end;
                                            else
                                                _[z[N]]=_[f[N]]%E[N];
                                            end;
                                        else
                                            if A>=31 then
                                                if A~=32 then
                                                    _[H[N]]={};
                                                else
                                                    if b then
                                                        for r in L,b,nil do
                                                            local y=b[r];
                                                            if y then
                                                                y[4]=y;
                                                                y[5]=_[r];
                                                                y[6]=5;
                                                                b[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r,y in L,C,nil do
                                                            local p=y[5];
                                                            if C then
                                                                y=C[r];
                                                                if y then
                                                                    local t=m(p);
                                                                    n(_,r,r+p-1,1,t);
                                                                    y[4]=t;
                                                                    y[6]=1;
                                                                    C[r]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return _[f[N]](_[z[N]]);
                                                end;
                                            else
                                                N=if _[z[N]]then f[N]else H[N];
                                            end;
                                        end;
                                    else
                                        if A<24 then
                                            if A==23 then
                                                _[z[N]]=l[J[N]];
                                            else
                                                _[f[N]]=j[z[N]];
                                            end;
                                        else
                                            if A<25 then
                                                if b then
                                                    for r in L,b,nil do
                                                        local y=b[r];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[r];
                                                            y[6]=5;
                                                            b[r]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r,y in L,C,nil do
                                                        local p=y[5];
                                                        if C then
                                                            y=C[r];
                                                            if y then
                                                                local t=m(p);
                                                                n(_,r,r+p-1,1,t);
                                                                y[4]=t;
                                                                y[6]=1;
                                                                C[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[z[N]],J[N];elseif A~=26 then
                                                _[z[N]]=_[H[N]][_[f[N]]];
                                            else
                                                _[H[N]]=Q;
                                                _[f[N+1]]=V;
                                                _[f[N+2]]=z;
                                                _[f[N+3]]=f;
                                                N+=3;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=39 then
                                        if A<42 then
                                            if A<40 then
                                                _[H[N]]=B(_[f[N]](_[z[N]]));
                                            else
                                                if A==41 then
                                                    N=if _[f[N]]then z[N]else H[N];
                                                else
                                                    j[H[N]][J[N]]=_[z[N]];
                                                end;
                                            end;
                                        else
                                            if A>=43 then
                                                if A==44 then
                                                    _[z[N]]=H;
                                                else
                                                    _[f[N]]=I;
                                                end;
                                            else
                                                _[z[N]]=_[H[N]]-f[N];
                                            end;
                                        end;
                                    else
                                        if A<36 then
                                            if A<34 then
                                                _[f[N]]=_[z[N]]+_[H[N]];
                                            else
                                                if A~=35 then
                                                    _[z[N]]=_[f[N]]//H[N];
                                                else
                                                    local r;
                                                    local y,p,Q=f[N],E[N],Z[N];
                                                    local t=Q[-1];
                                                    if t then
                                                        local I=#t/3;
                                                        if I>0 then
                                                            r={};
                                                            local T,d=b,C;
                                                            for F=1,I,1 do
                                                                local I=(F-1)*3;
                                                                local o,S=t[I+1],t[I+3];
                                                                if o==3 then
                                                                    T=T or{};
                                                                    local M=T[S];
                                                                    if M then
                                                                     else
                                                                        M={[6]=S,[4]=_};
                                                                        T[S]=M;
                                                                    end;
                                                                    r[F]=M;
                                                                else
                                                                    if o==1 then
                                                                        r[F]=_[S];
                                                                    else
                                                                        if o==0 then
                                                                            r[F]=j[S];
                                                                        else
                                                                            if o==2 then
                                                                                d=d or{};
                                                                                local o=d[S];
                                                                                if o then
                                                                                 else
                                                                                    o={[5]=t[I+2],[6]=S,[4]=_};
                                                                                    d[S]=o;
                                                                                end;
                                                                                r[F]=o;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            b,C=T,d;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    t=Q[0];
                                                    Q[t]=r;
                                                    local r=p(P(Q,1,Q[-2]));
                                                    Q[t]=nil;
                                                    _[y]=r;
                                                end;
                                            end;
                                        else
                                            if A>=37 then
                                                if A~=38 then
                                                    g,D,X=z[N],H[N],f[N];
                                                    k,c,a=g+X-1,g+D,B(_[g](P(_,g+1,g+D)));
                                                    n(a,1,X,g,_);
                                                else
                                                    D,g=(G(z[N],(x(G(u,(x(W(u,29),7))),536870911)))),f[N]+1;
                                                    for r=1,H[N],1 do
                                                        D=x(G(D,(R(D,13))),536870911);
                                                        D=G(D,(W(D,13)));
                                                        D=x(G(D,(R(D,14))),536870911);
                                                        f[g]=G(f[g],(x(W(D,0),127)));
                                                        z[g]=G(z[g],(x(W(D,7),127)));
                                                        H[g]=G(H[g],(x(W(D,14),127)));
                                                        V[g]=G(V[g],(x(W(D,21),127)));
                                                        g=g+1;
                                                    end;
                                                    V[N]=148;
                                                end;
                                            else
                                                g=f[N];
                                                _[g],_[g+1]=H[N],z[N];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A<11 then
                                    if A<5 then
                                        if A>=2 then
                                            if A<3 then
                                                _[f[N]]=_[z[N]]<=H[N];elseif A~=4 then
                                                _[H[N]]=s[J[N]][Z[N]];
                                            else
                                                local r,y,p=z[N],J[N],E[N];
                                                local Q,t=x(y,4294967295),x(p,4294967295);
                                                local p,I,T,d=x(Q,65535),W(Q,16),x(t,65535),W(t,16);
                                                y=x(p*T+R(x(p*d+I*T,65535),16),4294967295);
                                                Q=nil;
                                                repeat
                                                    I=y%4294967296;
                                                    if I~=I then
                                                        Q=0;
                                                        break;
                                                    end;
                                                    Q=I-I%1;
                                                until true;
                                                _[r]=Q;
                                            end;
                                        else
                                            if A==1 then
                                                N=if _[H[N]]~=_[f[N]]then z[N]else N;
                                            else
                                                if b then
                                                    for r in L,b,nil do
                                                        local y=b[r];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[r];
                                                            y[6]=5;
                                                            b[r]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for r,y in L,C,nil do
                                                        local p=y[5];
                                                        if C then
                                                            y=C[r];
                                                            if y then
                                                                local Q,t=r+p-1,m(p);
                                                                n(_,r,Q,1,t);
                                                                y[4]=t;
                                                                y[6]=1;
                                                                C[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return _[H[N]],P(_[z[N]],1,_[z[N]].n);
                                            end;
                                        end;
                                    else
                                        if A<8 then
                                            if A<6 then
                                                g,D,X,k=H[N],f[N],z[N],G(u,x(W(u,14),262143),(x(W(u,28),15)));
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                a,Y=W(X,c),x(X,R(1,c)-1);
                                                z[N]=G(Y,42,(x(W(k,7),127)));
                                                f[N]=G(D,93,(x(k,127)));
                                                H[N]=G(g,15,(x(W(k,14),127)));
                                                V[N]=G(a,85,(x(W(k,21),127)));
                                                N=N-1;
                                            else
                                                if A==7 then
                                                    g=j[f[N]];
                                                    g[4][g[6]]=Z[N];
                                                else
                                                    local r,y,p=H[N],Z[N],_[f[N]];
                                                    local V,Q=x(y,4294967295),x(p,4294967295);
                                                    local p,k,X,a=x(V,65535),W(V,16),x(Q,65535),W(Q,16);
                                                    y=x(p*X+R(x(p*a+k*X,65535),16),4294967295);
                                                    k=nil;
                                                    repeat
                                                        a=y%4294967296;
                                                        if a~=a then
                                                            k=0;
                                                            break;
                                                        end;
                                                        k=a-a%1;
                                                    until true;
                                                    _[r]=k;
                                                end;
                                            end;
                                        else
                                            if A<9 then
                                                g=H[N];
                                                _[g],_[g+1]=J[N],Z[N];
                                            else
                                                if A==10 then
                                                    if b then
                                                        for r in L,b,nil do
                                                            local y=b[r];
                                                            if y then
                                                                y[4]=y;
                                                                y[5]=_[r];
                                                                y[6]=5;
                                                                b[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if C then
                                                        for r,y in L,C,nil do
                                                            local p=y[5];
                                                            if C then
                                                                y=C[r];
                                                                if y then
                                                                    local V=m(p);
                                                                    n(_,r,r+p-1,1,V);
                                                                    y[4]=V;
                                                                    y[6]=1;
                                                                    C[r]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return E[N];
                                                else
                                                    _[z[N]]=j[f[N]][_[H[N]]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    local r;
                                    if A<16 then
                                        if A>=13 then
                                            if A<14 then
                                                _[z[N]]=_[H[N]]%f[N];
                                            else
                                                if A~=15 then
                                                    _[H[N]]=W(_[z[N]],_[f[N]]);
                                                else
                                                    r=i;
                                                    i,g,D={[8]=e,[6]=v,[9]=O,[7]=U,[5]=r},z[N],h(q);
                                                    D(l,_[g],_[g+1],_[g+2]);
                                                    e=f[N];
                                                    N,U=H[N],D;
                                                end;
                                            end;
                                        else
                                            if A==12 then
                                                if b then
                                                    for l in L,b,nil do
                                                        local y=b[l];
                                                        if y then
                                                            y[4]=y;
                                                            y[5]=_[l];
                                                            y[6]=5;
                                                            b[l]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if C then
                                                    for l,y in L,C,nil do
                                                        local p=y[5];
                                                        if C then
                                                            y=C[l];
                                                            if y then
                                                                local V,Q=l+p-1,m(p);
                                                                n(_,l,V,1,Q);
                                                                y[4]=Q;
                                                                y[6]=1;
                                                                C[l]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return E[N],P(_[z[N]],1,_[z[N]].n);
                                            else
                                                g=H[N];
                                                _[g],_[g+1]=J[N],z[N];
                                            end;
                                        end;
                                    else
                                        if A>=19 then
                                            if A<20 then
                                                _[H[N]]=K(_[z[N]],_[f[N]]);
                                            else
                                                if A==21 then
                                                    r=i;
                                                    i,g={[8]=e,[6]=v,[9]=O,[7]=U,[5]=r},f[N];
                                                    O,v=_[g+2]+0,_[g+1]+0;
                                                    U=_[g]-O;
                                                    N=H[N];
                                                else
                                                    _[z[N]]=_[f[N]]~=E[N];
                                                end;
                                            end;
                                        else
                                            if A>=17 then
                                                if A~=18 then
                                                    _[H[N]]=_[f[N]](P(_[z[N]],1,_[z[N]].n));
                                                else
                                                    _[H[N]]=K(f[N],_[z[N]]);
                                                end;
                                            else
                                                g=z[N];
                                                _[g],_[g+1]=_[H[N]],_[f[N]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    N=N+1;
                end;
            end;
        end;
    end;
end,dE=function(l,...)
    local A,H,J,r,y,p,z,V,E,Q,Z,f=l:vx();
    local k,b,X,v,a,g,U,i,t,D,O,C=H,J,l[36](...),r,y,p,z,V,E,Q,Z,f;
    while A do
        if k<=17 then
            if k<=8 then
                if k<=3 then
                    k,a,U,t=l:px(t,a,k,i,O,D,U,v);
                else
                    k,a,U,t=l:Tx(a,v,t,U,k,i);
                end;elseif k<=12 then
                if k<=10 then
                    k,a,i,D=l:Yx(v,k,t,a,i,D);
                else
                    k,g,C=l:ax(a,C,g,k,b,v);
                end;
            else
                k,b,a,U,i,t=l:kx(D,i,b,g,U,k,a,v,t);
            end;elseif k<=26 then
            if k<=21 then
                k,a,t,D,O=l:Fx(k,a,v,O,t,D);elseif k<=23 then
                k,a,i,D=l:ex(v,D,a,i,t,k);
            else
                k,a,U,D=l:Dx(k,t,v,a,i,g,U,D);
            end;elseif k<=31 then
            k,b,v,a,U,i,O=l:Nx(i,a,k,U,g,t,v,O,b);
        else
            E,J=l.rx,l;
            Z,f,H,y,Q,z,V,p,r=E(J,g,U,C,O,k,i,b,D,v,a,l:Hx(X));
            if Z==2 then
                k,b,v,a,g,U,i,D=f,H,y,Q,z,V,p,r;elseif Z==1 then
                return v;
            end;
        end;
    end;
end,[58]=buffer.writef32,[28]=function(l,l,l,l)
    return function(l,A)
        local A=l[1];
        local H=l[2];
        local J=l[3];
        return function()
            local l=1;
            while true do
                if l<=0 then
                    return;
                else
                    A[4][A[6]]=true;
                    H[4][H[6]]=H[4][H[6]]-H[4][H[6]]%2+1;
                    J[4][J[6]],l=(681499*J[4][J[6]]+42281611)%268435456,0;
                end;
            end;
        end;
    end;
end,rd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if V<=33 then
        r[z]=l[0](Q,z*E);
        return 144,Q,H,E;elseif V<=34 then
        local V,b,X=l[45](r,Q+3),128*(H-128),16384*(A-128);
        local v=z-128+(b+(V%128*2097152+2097152*(V-V%128)+X));
        return 85,Q+4,v,E;
    else
        J(Z,f,(y(E,k,p)));
        local J=1;
        l[52](l.cE,J,(l[0]((k*A+z)%256,l[45](r,J+H),E)));
        return 114,Q,H,(l[14](l.cE,Q));
    end;
end,Gd=function(l,A,H,J,r,y,p,z,V)
    if p<=203 then
        local p,E,Q,Z=l[45](J,H+3),(V-128)*128,16384*(r-128),A-128;
        local f=2097152*(p%128)+(2097152*(p-p%128)+(E+Q)+Z);
        return 250,J,y,H+4,f;
    else
        local p=l[45](J,3+y);
        local l,J,E,Q,Z=128*(r-128),16384*(A-128),z-128,2097152*(p%128),(p-p%128)*2097152;
        return 60,J+(E+Q+(l+Z)),y+4,H,V;
    end;
end,id=function(l,A,H,J,r,y,p,z,V)
    if H<=28 then
        if H<=27 then
            local E,Q,Z=J[5],J[3],J[1];
            local f,k=E+Q,Q<=0;
            E,Q=f>=Z,f<=Z;
            Z=k and E or not k and Q;
            J[5]=f;
            if Z then
                return 12,J,y,f,r;
            else
                return 25,J,y,A,r;
            end;
        else
            local E=l[45](V,2+y);
            return 128<=E and 1 or 10,J,y,A,E;
        end;elseif H<=29 then
        return 18,J[3],y,A,r;
    else
        local H,E,Q,Z=l[45](V,y+3),128*(A-128),(p-128)*16384,z-128;
        local l=2097152*(H%128)+(Q+(E+2097152*(H-H%128)+Z));
        return 17,J,4+y,l,r;
    end;
end,nx=function(l,A,H,J,r,y,p,z,V)
    if J<=165 then
        local E=1+z;
        local Q=l[45](y,E);
        return Q>=128 and 185 or 124,E,Q,H;elseif J<=166 then
        local J=(H-128)*128+r;
        return 130,p,2+z,J;
    else
        local J=l[45](y,p+3);
        local l,r,y,E,Q=(z-128)*128,(A-128)*16384,V-128,J%128*2097152,J%128;
        local A=(J-Q)*2097152;
        J=r+E+(y+A+l);
        return 183,4+p,J,H;
    end;
end,[110]=vector.create,Jd=function(l,A,H,J,r,y,p,z,V)
    if p<=240 then
        if p<=239 then
            return 81,r[3],H,J,A;
        else
            return 145,r[2],H,J,A;
        end;elseif p<=241 then
        local p=l[45](z,H);
        return 128<=p and 3 or 80,r,H,p,A;
    else
        local l=16384*(A-128);
        local A=y-128+(l+V*128);
        return 183,r,H+3,J,A;
    end;
end,[94]=string.match,Ax=function(l,A,H,J,r,y,p,z,V,E,Q)
    if p<=182 then
        if p<=180 then
            local Z=(Q*J+H)%256;
            l[52](z,V,(l[0](Z,A,(l[45](E,y+V)))));
            return 46,y,Z,A;elseif p<=181 then
            return 130,y+1,Q,A;
        else
            local H=V[Q];
            if H then
                return 114,y,H,A;
            else
                return 1,y,Q,A;
            end;
        end;elseif p<=183 then
        return 123,l[118](y,l[45](E,r),1+r),Q,A;elseif p<=184 then
        local A=l[45](z,1+y);
        return 128>A and 27 or 78,y,Q,A;
    else
        local A=l[45](E,r+1);
        return A<128 and 14 or 84,y,Q,A;
    end;
end,Vd=function(l,A,H,J,r,y,p,z,V,E,Q)
    if y<=200 then
        if y<=199 then
            local Z=l[45](V,H+3);
            local l,V,f,k,b=128*(z-128),(E-128)*16384,p-128,2097152*(Z%128),Z%128;
            local p=2097152*(Z-b);
            b=f+(k+V)+(l+p);
            return 7,A,4+H,b;
        else
            Q[J]=r;
            return 163,A,H,z;
        end;elseif y<=201 then
        return 241,A[2],H,z;
    else
        return 58,A,H+1,z;
    end;
end,Lx=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k)
    if Z<=126 then
        local b,X,X=V+1,0,(33+(23+z)%256*49)%256;
        l[52](l.cE,0,(l[0](X,l[45](Q,b+0),23)));
        return 123,r,-l[45](l.cE,H),z,k,y,A,f,p,J;elseif Z<=127 then
        local Z=(p+k*f)%256;
        l[52](J,V,(l[0](l[45](Q,E+V),y,Z)));
        return 152,r,V,z,Z,y,A,f,p,J;
    else
        local A,J,y=(185+z)%256,l[111](H),H-H%4;
        local l,H=y-1,4+0;
        return 64,{H,r,nil,0-H,l+0},V,A,185,49,33,J,3115956665,y;
    end;
end,[127]=bit32.lrotate,[106]=(0),UE={},[65]=buffer.readi32,qd=function(l,A,H,J,r,y,p,z,V,E)
    if r<=244 then
        if r<=243 then
            local Q=l[45](V,A);
            return 128<=Q and 92 or 220,E,Q,z,J;
        else
            local A=l[45](V,E);
            return 128<=A and 251 or 91,E,y,A,J;
        end;elseif r<=245 then
        local A=l[45](V,3+E);
        local r,Q,Z,f=128*(J-128),16384*(H-128),p-128,A%128*2097152;
        local H=(A-A%128)*2097152+Q+(Z+f+r);
        return 146,4+E,y,z,H;
    else
        local A=l[45](V,1+E);
        return A>=128 and 100 or 194,E,y,A,J;
    end;
end,ld=function(l,A,H,J,r,y,p,z,V,E)
    if H<=183 then
        if H<=182 then
            local Q=l[45](p,y);
            return Q<128 and 35 or 17,z,y,V,E,Q,A;
        else
            local p=r-42184;
            local Q,Z,f=l[118](p),l[118](p),1+0;
            local l=1-f;
            return 4,{p+0,z,l,f,nil},y,V,E,Q,Z;
        end;elseif H<=184 then
        return 53,z,y+1,V,E,r,A;
    else
        local l=(E-128)*16384;
        local H=J-128+(r*128+l);
        return 31,z,y,V+3,H,r,A;
    end;
end,K={49061,983359643,2728229590,678206788,2218559838,2794788242,3969248401,3004505075,748774135},Ed=function(l,A,H,J,r,y,p,z,V,E,Q,Z)
    if E<=252 then
        if E<=251 then
            local f=l[45](z,A+1);
            return f>=128 and 115 or 79,z,A,p,Z,y,f;
        else
            local f,k=(y-128)*16384,H-128;
            local b=V*128+f+k;
            return 182,z,3+A,p,Z,b,H;
        end;elseif E<=253 then
        return 158,z,A,1+p,Z,y,H;
    else
        Z[-2]=J;
        Z[-1]={};
        l[19](Z,Q);
        return 208,p,A,p,l[r](l,Z),y,H;
    end;
end,y=function(l,A,H,J,r,y,p,z,V,E)
    if z<=155 then
        if z<=154 then
            local Q=l[45](A,y);
            if 128>Q then
                return 222,Q,y,r,H,E,p;
            else
                return 124,A,y,r,H,E,Q;
            end;
        else
            local Q=l[45](A,y+2);
            return 128>Q and 10 or 164,A,y,r,Q,E,p;
        end;elseif z<=156 then
        local z=128*(E-128)+J;
        return 196,A,2+y,r,H,z,p;
    else
        local J=l[45](A,2+V);
        return J>=128 and 162 or 9,A,y,J,H,E,p;
    end;
end,Qd=function(l,l,A,H,J,r,y,p,z)
    if H<=44 then
        if H<=42 then
            return 0~=r and 102 or 112,y,z,A,l,p;elseif H<=43 then
            local r=y[2];
            A[l]=J;
            return 109,r,z,A,l,p;
        else
            local J=p[l];
            if J then
                return 114,y,z,A,J,p;
            else
                return 165,y,z,A,l,p;
            end;
        end;elseif H<=45 then
        local J=(A-128)*128+l;
        return 183,y,z+2,J,l,p;elseif H<=46 then
        local H,J,r=y[4],y[3],y[2];
        local V,E=H+J,J<=0;
        H,J=V>=r,V<=r;
        r=E and H or not E and J;
        y[4]=V;
        if r then
            return 180,y,z,A,l,V;
        else
            return 131,y,z,A,l,p;
        end;
    else
        return 2,y,z+1,A,l,p;
    end;
end,m=function(l,A,H,J,r,y,p,z,V)
    if H<=53 then
        if H<=52 then
            local E,Q,Z=(z-128)*16384,r-128,A*128;
            local f=Q+E+Z;
            return 259,y,J,3+V,f,r,A,p;
        else
            local E=A-42184;
            local Q,Z,f=l[118](E),l[118](E),1+0;
            return 212,{1-f,y,nil,f,E+0},J,V,z,r,Q,Z;
        end;elseif H<=54 then
        local l,H=16384*(r-128),A-128;
        local E=128*p+H+l;
        return 38,y,J+3,V,z,E,A,p;
    else
        return 121,y,J,1+V,z,r,A,p;
    end;
end,xd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if p<=60 then
        return 122,z[3],V,J,Z,H,A,Q,r,y;elseif p<=61 then
        local p=l[45](H,1+E);
        return 128<=p and 5 or 25,z,V,J,p,H,A,Q,r,y;
    else
        local A,H,J,r=l[61],(66+f)%256,l[111](E),E-E%4;
        local l,y=r-1,4+0;
        return 103,{0-y,nil,y,z,l+0},H,66,A,49,33,J,1111638594,r;
    end;
end,[13]=1.565069038E9,cE=buffer.create(16),U=function(l,...)
    return(...)[...];
end,[29]=coroutine.close,Dx=function(l,A,H,J,r,y,p,z,V)
    if A<=24 then
        local E=(p*J+r)%256;
        local Q=(r+E*J)%256;
        local Z=(Q*J+r)%256;
        local f=(Z*J+r)%256;
        l.UE[p]=Q*256+(Z*65536+f*16777216)+E;
        l.bE[p]=f;
        return 11,r,z,V;elseif A<=25 then
        local A,p=16384*(z-128),y-128;
        local y=A+H*128+p;
        return 27,r+3,y,V;
    else
        local A=l[45](J,1+r);
        return A<128 and 18 or 19,r,z,A;
    end;
end,ix=function(l,A,H,J,r,y,p,z,V,E,Q)
    if r<=186 then
        local Z,f,k=l[86],l.cE,l[107](E,p+V);
        Z(f,V,(l[0](l.UE[y],J,k)));
        Z,k=l.bE[y],l.cE;
        local V,Z=l[21](k,z),l[21](k,4);
        return 123,l[10408](V,Z),y,A;elseif r<=187 then
        local r,z=(A-128)*16384,Q-128;
        local V=128*H+r+z;
        return 104,3+J,y,V;
    else
        local H=l[45](E,p+1);
        return H<128 and 8 or 139,J,H,A;
    end;
end,[51]=table.clear,dx=function(l,A,H,J,r,y,p,z)
    if r<=99 then
        local V=l[45](A,1+y);
        return V>=128 and 151 or 113,p,y,V;elseif r<=100 then
        local A,r=16384*(y-128),z-128;
        local y=A+H*128+r;
        return 0,3+p,y,H;
    else
        local A=l[45](J,1);
        return 128<=A and 142 or 38,p,A,H;
    end;
end,bd=function(l,A,H,J,r,y,p,z,V,E)
    if E<=171 then
        if E<=170 then
            local Q=l[45](H,p);
            return 128>Q and 73 or 23,p,r,y,Q;
        else
            local Q=l[45](H,3+p);
            local Z,f,k,b=128*(y-128),(V-128)*16384,z-128,2097152*(Q%128);
            local z=2097152*(Q-Q%128)+(Z+f+(k+b));
            return 196,4+p,r,z,V;
        end;elseif E<=172 then
        return A>=128 and 186 or 135,p,r,y,V;
    else
        local A=l[45](H,J+1);
        return 128<=A and 56 or 226,p,A,y,V;
    end;
end,Bd=function(l,A,H,J,r,y,p,z,V,E,Q)
    if A<=12 then
        if A<=11 then
            local Z=Q+(J-128)*128;
            return 19,y,E+2,z,r,p,Z,Q;
        else
            local Z=(Q+J*y)%256;
            l[52](H,p,(l[0](E,Z,(l[45](z,r+p)))));
            return 27,Z,E,z,r,p,J,Q;
        end;elseif A<=13 then
        local A=l[45](H,E+1);
        return 128>A and 11 or 28,y,E,z,r,p,J,A;
    else
        local A,H=V[5][y],V[4];
        local r=1+A;
        A=l[45](H,r);
        return 128>A and 9 or 2,y,E,H,r,A,J,Q;
    end;
end,Jx=function(l,A,H,J,r,y)
    if r<=138 then
        return A<=231 and 44 or 93,H;elseif r<=139 then
        local r=l[45](y,J+2);
        return 128<=r and 117 or 40,r;
    else
        return A>172 and 58 or 105,H;
    end;
end,[45]=buffer.readu8,[12]=UDim2.new,[113]=function(l,l,l,l)
    return function(l,A,A)
        local A=l[1];
        local H=l[2];
        local J=l[3];
        local r=l[4];
        local y=l[5];
        return function()
            local l=1;
            while true do
                if l<=0 then
                    return;
                else
                    A[4][A[6]]=true;
                    local A=H[4][H[6]][nil];
                    J[4][J[6]](124707899,4);
                    r[4][r[6]]=309439709;
                    y[4][y[6]]();
                    l=0;
                end;
            end;
        end;
    end;
end,kd=function(l,l,A,H,J,r)
    if J<=15 then
        return H==248 and 76 or 82,A;elseif J<=16 then
        local H,J,y=r[5],r[2],r[4];
        local p,z=H+J,J<=0;
        H,J=p>=y,p<=y;
        y=z and H or not z and J;
        r[5]=p;
        if y then
            return 55,p;
        else
            return 60,A;
        end;
    else
        return l>=168 and 52 or 154,A;
    end;
end,zd=function(l,l,A,H,J,r,y,p,z,V,E)
    if y<=232 then
        if y<=231 then
            return 32,z,A+1,J,r,V,l;
        else
            local Q;
            local Z=H[6];
            if J==1 then
                return 109,z,Z,J,r,V,l;
            else
                return 30,z,A,J,Q,Z,l;
            end;
        end;elseif y<=233 then
        return 101,(E-128)*128+z,A,2+J,r,V,l;
    else
        local H=p+(l-128)*128;
        return 46,z,A,2+J,r,V,H;
    end;
end,Dd=function(l,A,H,J,r,y,p,z,V)
    if H<=26 then
        if H<=24 then
            local E=z+1;
            return 106,J,z,r,p,V;elseif H<=25 then
            local E=(V-128)*128+y;
            return 104,J,2+z,r,p,E;
        else
            local y,E=16384*(r-128),A-128;
            local Q,Z=y+128*p+E,z+3;
            return 106,J,z,Q,p,V;
        end;elseif H<=27 then
        local y=A+(p-128)*128;
        return 118,J,z+2,r,y,V;elseif H<=28 then
        local H=A+128*(r-128);
        return 128,J,z+2,H,p,V;
    else
        local A=1+z;
        local H=l[45](p,A);
        return 128>H and 155 or 145,A,H,r,p,V;
    end;
end,[11]=coroutine.create,Wx=function(l,A,H,J,r,y,p,z)
    if r<=174 then
        return 65<A and 65 or 120,p,z,J;elseif r<=175 then
        local r=(z-128)*16384+(A-128+H*128);
        return 2,3+p,r,J;
    else
        local A=l[45](y,p+2);
        return A>=128 and 132 or 100,p,z,A;
    end;
end,Tx=function(l,A,H,J,r,y,p)
    if y<=5 then
        if y<=4 then
            local z=l[45](H,A+3);
            local V,E,Q,Z=(r-128)*128,16384*(p-128),J-128,z%128*2097152;
            local p=2097152*(z-z%128)+Q+(E+(Z+V));
            return 27,4+A,p,J;
        else
            local p=l[45](H,A+1);
            return p<128 and 14 or 9,A,r,p;
        end;elseif y<=6 then
        local p=l[45](H,A);
        return 128<=p and 26 or 21,A,4,p;elseif y<=7 then
        local y=l[45](H,A+2);
        return y<128 and 25 or 4,A,r,y;
    else
        return 17,1+A,r,J;
    end;
end,cd=function(l,A,H,J,r,y,p,z,V,E)
    if A<=187 then
        if A<=186 then
            local Q=l[45](z,H+2);
            return 128>Q and 167 or 152,E,p,J,Q;
        else
            local H=l[45](z,E+1);
            return H<128 and 234 or 155,E,p,H,V;
        end;elseif A<=188 then
        local A=16384*(p-128)+(r-128+128*y);
        return 230,3+E,A,J,V;
    else
        local A=l[45](z,1+E);
        return 128<=A and 180 or 181,E,p,A,V;
    end;
end,[90]=function(l,l,l,l)
    return function(l,l,A)
        local A=l[1];
        local H=l[2];
        return function()
            local l=1;
            while true do
                if l<=0 then
                    return;
                else
                    A[4][A[6]]=A[4][A[6]]-A[4][A[6]]%2+1;
                    H[4][H[6]],l=(499303*H[4][H[6]]+58712931)%268435456,0;
                end;
            end;
        end;
    end;
end,Xd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f)
    if f<=50 then
        if f<=48 then
            return 118,Q,Z,A+1,H,E,V;elseif f<=49 then
            l[86](J,r,(l[0](p,l[107](y,A+r),l.UE[H])));
            return 64,Q,Z,A,l.bE[H],E,V;
        else
            local J,r=(A-128)*16384,z-128;
            local p=128*V+(r+J);
            return 62,Q,Z+3,p,H,E,V;
        end;elseif f<=51 then
        return 89,Q[4],Z,A,H,E,V;elseif f<=52 then
        local J,r,p,z=A+1,(114+H)%256,1920103026,0;
        local f,k,b=l[86],l.cE,l[107](y,J+z);
        f(k,z,(l[0](l.UE[r],p,b)));
        return 177,Q,Z,J,r,p,V;
    else
        local J=l[45](y,2+Z);
        return J>=128 and 11 or 175,Q,Z,A,H,E,J;
    end;
end,Hd=function(l,A,H,J,r,y,p,z,V,E,Q,Z,f,k,b,X)
    if Z<=38 then
        if Z<=36 then
            local v,a=l[86],l[107](E,k+A);
            v(H,A,(l[0](l.UE[J],V,a)));
            return 103,z,k,p,r,f,l.bE[J],Q,X,b,y,H,V;elseif Z<=37 then
            return 123,z[4],k,p,r,f,J,Q,X,b,y,H,V;
        else
            return 94,z,p+128*(k-128),2,r,f,J,Q,X,b,y,H,V;
        end;elseif Z<=39 then
        r[0]=f;
        r[-1]=E;
        return 63,z,k,p,r,f,J,Q,X,b,y,H,V;elseif Z<=40 then
        local A,Z=(p-128)*16384,r-128;
        local v=f*128+(Z+A);
        return 67,z,k+3,v,r,f,J,Q,X,b,y,H,V;
    else
        local A,H,J=1+p,49,33;
        local y,p=0,((r+248)%256*H+J)%256;
        return 35,z,k,A,248,H,J,y,p,l[52],l.cE,l[45](E,A+y),l[0];
    end;
end,[92]=error,jx=function(l,A,H,J,r,y,p)
    if A<=114 then
        return 123,H,y;elseif A<=115 then
        return 45<r and 22 or 137,p,y;
    else
        local A=l[45](J,p);
        return 128>A and 181 or 69,p,A;
    end;
end},{}):dE(...);