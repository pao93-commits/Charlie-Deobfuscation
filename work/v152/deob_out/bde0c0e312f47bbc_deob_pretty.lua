return setmetatable({hZ=function(T,D,h,x,J,u,Q,S,E,m)
    if x<=96 then
        if x<=95 then
            return 72>=h and 183 or 77,E,D,Q,J;
        else
            T[4](m,u,(T[73](T[105](J,D+u),S,T.jQ[Q])));
            return 181,E,D,T.bQ[Q],J;
        end;elseif x<=97 then
        local x=128*(D-128);
        local u=(J-128)*16384+(x+h);
        return 127,E+3,u,Q,J;
    else
        local h,x=T[0](m,D),1+D;
        if h>77 then
            return 87,E,h,Q,x;
        else
            return 28,E,x,Q,J;
        end;
    end;
end,_Q=function(T,D,h,x,J,u,Q,S,E)
    if u<=28 then
        if u<=27 then
            E[h]=Q;
            return 24,J,S,x,E,D;
        else
            local Q=1+0;
            local m=0-Q;
            return 9,{255+0,m,Q,nil,J},21,155,E,D;
        end;elseif u<=29 then
        return 0,J,S,1+x,E,D;elseif u<=30 then
        local u=(E-128)*128+h;
        return 35,J,S,x+2,u,D;
    else
        local D=T[0](S,1+x);
        return D<128 and 36 or 15,J,S,x,E,D;
    end;
end,[19]=buffer.writef32,[88]=coroutine.wrap,E=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n,v,B,G,_,M,k)
    if b<=7 then
        local K={};
        M[-1]=w;
        u[-1]=n;
        _[-1]=S;
        B[-1]=D;
        M[-2]=K;
        u[-2]=K;
        _[-2]=K;
        B[-2]=K;
        T[74](M,k);
        T[74](u,k);
        T[74](_,k);
        T[74](B,k);
        return 17,x,T[E](T,u,S,n,m,nil,M,h,nil,w,B,nil,Q,_,D,v,R),B,S;elseif b<=8 then
        local D=T[0](G,1+J);
        return D<128 and 141 or 34,G,u,D,S;
    else
        local D=T[0](G,J+1);
        return D<128 and 156 or 151,G,u,B,D;
    end;
end,n={},AQ=function(T,D,h,x,J,u,Q,S,E,m)
    if m<=192 then
        local b,w=Q[4],u(h);
        S[D]=w;
        return 198,b,w,D;elseif m<=193 then
        local h,u,m=Q[4],Q[3],Q[2];
        local b,w=h+u,u<=0;
        u,h=b>=m,b<=m;
        m=w and u or not w and h;
        Q[4]=b;
        if m then
            return 137,Q,b,D;
        else
            return 22,Q,S,D;
        end;
    else
        local h,u,m,b=T[0](x,3+S),16384*(D-128),(J-128)*2097152,E-128;
        local T,D=128*(h%128)+2097152*(h-h%128)+(m+b)+u,S+4;
        return 153,Q,S,T;
    end;
end,[12]=string.char,[62]=coroutine.running,[34]=Vector3.new,ZQ=buffer.create(16),[87]=coroutine.resume,[56]=pcall,[72]=function(T,T,T,T)
    return function(T,D)
        local D=T[1];
        local h=T[2];
        local x=T[3];
        return function()
            local T=0;
            while true do
                if T<=0 then
                    D[4][D[6]]=true;
                    h[4][h[6]]=h[4][h[6]]-h[4][h[6]]%2+1;
                    x[4][x[6]]=(1022617*x[4][x[6]]+59986495)%268435456;
                    x[4][x[6]],T=(882441*x[4][x[6]]+136192647)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[17]=rawset,c=function(T,D,h,x,J,u,Q,S,E)
    if E<=157 then
        local m=T[0](S,3+h);
        local T,S,b,w=(D-128)*16384,(u-128)*2097152,x-128,128*(m%128);
        local x=T+((m-m%128)*2097152+w)+(b+S);
        return 72,4+h,Q,x;elseif E<=158 then
        return 19,h+1,Q,D;
    else
        local T,x,u=J[2],J[3],J[5];
        local S,E=T+x,x<=0;
        x,T=S>=u,S<=u;
        u=E and x or not E and T;
        J[2]=S;
        if u then
            return 54,h,S,D;
        else
            return 62,h,Q,D;
        end;
    end;
end,SQ=function(T,D,h,x)
    local J,u,Q,S,E,m,b,w=T[65],T[83],T[66],2,D,x,h;
    while true do
        if S<=3 then
            if S<=1 then
                if S<=0 then
                    J(E,0);
                    S=4;
                else
                    J(E,1);
                    S=4;
                end;elseif S<=2 then
                S=u(E)=="string"and 6 or 1;
            else
                D=m[b];
                if D then
                    S,m,b,w=5,J,"LPH:",D;
                else
                    S,m,b=7,J,"LPH:";
                end;
            end;elseif S<=5 then
            if S<=4 then
                return;
            else
                m(b..w..": "..E,0);
                S=4;
            end;elseif S<=6 then
            S=Q(E,"%:[^%c%C]?([%d]%d*)[^%c%C]-[\13\10:][^%s%S]-")and 3 or 0;
        else
            S,w=5,"?";
        end;
    end;
end,A=function(T,D,h,x,J,u,Q)
    if Q<=5 then
        local Q=x+128*(h-128);
        return 3,D+2,Q,u;
    else
        local x=T[0](J,D);
        return 128>x and 61 or 32,D,h,x;
    end;
end,[71]=buffer.writeu16,[8]=buffer.writei16,[89]=bit32.bnot,JZ=function(T,D,h,x,J,u,Q,S,E)
    if u<=58 then
        local m=1+x;
        local b=T[0](h,m);
        return 128<=b and 8 or 113,m,b,J;elseif u<=59 then
        local h=T[0](E,3);
        local u,E,m,b,w=(Q-128)*16384,(x-128)*2097152,S-128,h%128*128,2097152*(h-h%128);
        return 155,E+(m+u+w+b),4,J;
    else
        local h=T[0](D,2+Q);
        return h<128 and 97 or 70,Q,x,h;
    end;
end,[83]=type,B=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if h<=118 then
        if h<=116 then
            local n=T[0](R,m);
            return 128<=n and 135 or 1,R,m,w,b,S,Q,n;elseif h<=117 then
            local n=T[0](R,m);
            return 128>n and 137 or 74,R,m,w,b,S,n,J;
        else
            local n=128*(S-128);
            local v=x+(16384*(E-128)+n);
            return 52,R,3+m,w,b,v,Q,J;
        end;elseif h<=119 then
        local x=T[0](R,m);
        if x<128 then
            return 140,x,m,w,b,S,Q,J;
        else
            return 111,R,m,w,x,S,Q,J;
        end;elseif h<=120 then
        w[b]=D;
        return 133,R,m,w,b,S,Q,J;
    else
        local T,h=128*(w-128),16384*(u-128);
        local x=D+T+h;
        return 20,R,m+3,x,b,S,Q,J;
    end;
end,bZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if E<=76 then
        if E<=74 then
            local n=S[Q];
            if n then
                return 198,n,Q,b,w;
            else
                return 121,S,Q,b,w;
            end;elseif E<=75 then
            local n=128*(w-128);
            local v=x+16384*(u-128)+n;
            return 1,S,Q,3+b,v;
        else
            local x=T[0](b,2+R);
            return 128<=x and 132 or 170,S,x,b,w;
        end;elseif E<=77 then
        return D<77 and 163 or 36,S,Q,b,w;elseif E<=78 then
        J[h+2]=w;
        J[h+1]=D;
        J[h+3]=m;
        return 0,S,Q,b,w;
    else
        return 198,J*4294967296+R,Q,b,w;
    end;
end,sQ=function(T,D,h,x,J,u,Q,S,E,m)
    if S<=171 then
        if S<=170 then
            local b,w=128*(Q-128),(J-128)*16384;
            local R=E+b+w;
            return 152,h+3,R,J,D,x;
        else
            local E=T[0](D,2+h);
            return E>=128 and 169 or 47,h,Q,J,D,E;
        end;elseif S<=172 then
        local S=T[0](m,2);
        return S<128 and 186 or 59,h,Q,S,D,x;
    else
        local D=T[0](u,1+J);
        return D<128 and 184 or 27,h,Q,J,D,x;
    end;
end,UQ=function(T,D)
    return T[107](D,1,D.n);
end,JQ=function(T,D,h)
    local x,J,u,Q,S,E,m,b,w,R,n,v,B,G,_,M,k,K,N,d,V,t,r=T:d();
    local H,y,s,U,W,O,z,c,l,q,j,Y,L,p,I,o,C,g,a,e,Z,F,A,i=J,u,h,D,Q,S,E,m,b,w,R,n,v,B,G,_,M,k,K,N,d,V,t,r;
    while x do
        if H<=80 then
            if H<=39 then
                if H<=19 then
                    if H<=9 then
                        if H<=4 then
                            H,W,O,q=T:N(H,s,Y,z,O,L,q,c,W);elseif H<=6 then
                            H,O,L,I=T:A(O,L,p,s,I,H);
                        else
                            H,s,c,j,Y=T:E(q,U,I,O,c,L,Y,C,g,H,a,W,z,o,j,s,p,e,l);
                        end;elseif H<=14 then
                        H,W,O,Y,C,g=T:M(I,e,F,g,s,C,a,p,Y,W,Z,H,O);
                    else
                        m,u,D,M,k,v=T:e(i,O,W,q,j,H,z,c,s);
                        if m==1 then
                            H,W,O,c,i=u,D,M,k,v;elseif m==2 then
                            return c,s,O;
                        end;
                    end;elseif H<=29 then
                    if H<=24 then
                        H,y,s,O,z,c,q,j=T:H(q,j,s,O,W,H,z,y,c,l);elseif H<=26 then
                        H,W,O,F=T:O(W,z,O,c,H,s,F);
                    else
                        H,W,I,a=T:R(W,a,s,y,H,z,O,I);
                    end;elseif H<=34 then
                    if H<=31 then
                        H,O,z,q=T:x(H,q,c,O,s,z);
                    else
                        H,Y,o,g=T:U(H,o,O,s,g,Y);
                    end;
                else
                    H,O,q,C,A=T:i(H,Y,q,g,O,z,s,C,A,a,j);
                end;elseif H<=59 then
                if H<=49 then
                    if H<=44 then
                        H,y,O,q,F=T:P(q,O,j,Y,z,o,H,I,s,F,A,i,y);
                    else
                        H,s,W,O,c,Y,C=T:_(H,O,q,s,Y,j,l,z,C,c,W);
                    end;elseif H<=54 then
                    if H<=51 then
                        H,O,g=T:D(p,O,L,e,H,g,Y,a,s);
                    else
                        H,y,O,z,Y,p=T:q(H,s,p,z,c,y,O,Y);
                    end;
                else
                    H,y,W,O,C=T:J(c,g,O,y,H,s,z,C,a,W);
                end;elseif H<=69 then
                if H<=64 then
                    H,y,O,q=T:t(s,C,y,q,O,H);
                else
                    H,O,c,j,I,o,C=T:S(O,I,z,H,C,j,o,s,c,g);
                end;elseif H<=74 then
                H,y,O,z,Y,p,I,a,e=T:a(p,I,s,z,e,O,y,H,Y,a,o);elseif H<=77 then
                H,O,c,j=T:j(O,j,H,s,c);
            else
                H,O,z,q,a=T:b(q,j,Y,O,e,z,s,a,H);
            end;elseif H<=121 then
            if H<=100 then
                if H<=90 then
                    if H<=85 then
                        if H<=82 then
                            H,O,c,o=T:T(c,H,s,O,g,C,o);
                        else
                            H,s,O,z,j,I=T:C(H,C,j,O,I,s,o,z);
                        end;elseif H<=87 then
                        H,W,O,q=T:Z(q,O,Y,W,j,H,z,s);
                    else
                        H,O,z,o,e=T:Q(O,s,o,g,c,H,e,z,C);
                    end;elseif H<=95 then
                    H,O,Y,I,C,F=T:h(s,i,F,H,Y,C,O,I,A);
                else
                    H,y,O,z,j,Y,p,o=T:I(j,o,g,p,Y,y,H,O,C,L,z,s);
                end;elseif H<=110 then
                if H<=105 then
                    H,s,U,O,z,c,l,a=T:X(q,s,l,W,O,z,c,a,H,U);elseif H<=107 then
                    H,y,O,z,c,j=T:f(L,s,z,c,Y,H,O,j,y);
                else
                    H,O,z,Y,o=T:y(l,Y,s,o,H,z,C,O,c);
                end;elseif H<=115 then
                H,s,O,z,q,L,g=T:g(z,L,O,g,H,I,s,q,p);
            else
                H,s,O,z,l,Y,L,g=T:B(q,H,I,g,c,L,Y,p,O,l,z,s);
            end;elseif H<=141 then
            if H<=131 then
                if H<=126 then
                    H,O,z,Y,p,o,g=T:z(s,a,g,O,Y,z,H,c,y,o,p,C);
                else
                    H,O,l,q=T:F(j,y,q,O,s,H,l);
                end;elseif H<=136 then
                H,y,O,l,o,a=T:m(s,O,a,l,H,y,o);
            else
                H,y,O,q,o=T:K(o,H,O,y,j,q,s);
            end;elseif H<=151 then
            if H<=146 then
                d=H<=143;
                B,t,h,G=T:G(Y,s,d,I,H,y,O,Z,o,L,C);
                H,O,I,Z=B,t,h,G;
            else
                H,O,z,L,C,g,F=T:v(A,g,F,O,H,L,z,c,s,C);
            end;elseif H<=156 then
            H,y,O,j,Y,L,a=T:u(Y,e,y,p,j,a,Z,L,H,O,s,I);elseif H<=159 then
            H,O,p,a=T:c(a,O,Z,y,e,p,s,H);
        else
            H,O,e,Z=T:p(s,Z,O,e,H,y);
        end;
    end;
end,DQ=function(T,D,h,x,J,u,Q)
    if x<=32 then
        local x=T[0](Q,3+h);
        local T,Q,S,E,m=16384*(D-128),2097152*(J-128),u-128,x%128*128,x%128;
        local u=2097152*(x-m);
        m=T+Q+(E+u)+S;
        return 35,h+4,m;
    else
        local T=128*(D-128)+J;
        return 22,2+h,T;
    end;
end,lQ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if Q then
        if m<=174 then
            local Q=T[0](w,2+b);
            return 128<=Q and 167 or 75,E,h,R,b,J,u,Q;elseif m<=175 then
            local Q,w,n,v=T[0](b,3+h),16384*(R-128),(x-128)*2097152,J-128;
            local x=Q%128*128+((Q-Q%128)*2097152+v)+(n+w);
            return 134,E,4+h,x,b,J,u,S;
        else
            local x=T[0](b,2+h);
            if x>=128 then
                return 105,E,h,R,b,x,u,S;
            else
                return 107,E,h,R,x,J,u,S;
            end;
        end;elseif m<=177 then
        return 155,(E-128)*128+h,2,R,b,J,u,S;elseif m<=178 then
        return 142,E+1,h,R,b,J,u,S;
    else
        local T=D+(u-128)*128;
        return 1,E,h,R,2+b,J,T,S;
    end;
end,L=function(T,D,h,x,J,u,Q)
    if J<=1 then
        if J<=0 then
            return 9,1+Q,u,h;
        else
            local S=T[0](D,2+Q);
            return S<128 and 10 or 21,Q,u,S;
        end;elseif J<=2 then
        local T=128*(u-128)+h;
        return 30,Q+2,T,h;
    else
        local T=128*(u-128);
        local D=(h-128)*16384+x+T;
        return 30,Q+3,D,h;
    end;
end,uZ=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if E<=136 then
        local R,n,v,B=1+m,(132+b)%256,2223277188,0;
        T[4](T.ZQ,B,(T[73](T[105](h,R+B),v,T.jQ[n])));
        local G=T.bQ[n];
        B=4;
        return 145,R,v,G,B,T[4],T.ZQ,T[105](h,R+B),T.jQ[G],T[73];elseif E<=137 then
        local E=(x+b*u)%256;
        T[100](Q,D,(T[73](E,T[0](h,D+m),S)));
        return 193,m,D,E,S,u,x,Q,J,w;
    else
        local J=T[0](Q,h);
        return 128<=J and 68 or 146,m,D,b,S,u,x,Q,J,w;
    end;
end,[49]=buffer.fromstring,[100]=buffer.writeu8,[43]=function(T,T,T)
    return function(T,T)
        local D=T[1];
        local h=T[2];
        return function()
            local T=0;
            while true do
                if T<=0 then
                    D[4][D[6]](h[4][h[6]]);
                    T=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,sZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if J<=25 then
        if J<=24 then
            local w,R=T[4],T[105](b,S+m);
            w(E,m,(T[73](Q,T.jQ[D],R)));
            return 1,15,T.bQ[D],u,x;
        else
            return 2;
        end;elseif J<=26 then
        local J=T[0](E,3+u);
        local T,S,E,m,b=16384*(x-128),(h-128)*2097152,Q-128,J%128*128,J%128;
        local Q=(J-b)*2097152;
        b=m+E+S+(T+Q);
        return 1,30,D,4+u,b;
    else
        return 1,128<=h and 8 or 2,D,u,x;
    end;
end,w=function(T,...)
    return(...)[...];
end,[127]=UDim2.new,p=function(T,D,h,x,J,u,Q)
    if u<=160 then
        return 24,1+x,J,h;elseif u<=161 then
        local u,S,E=Q[2],Q[5],Q[4];
        local m,b=u+S,S<=0;
        u,S=m>=E,m<=E;
        E=b and u or not b and S;
        Q[2]=m;
        if E then
            return 26,x,J,m;
        else
            return 56,x,J,h;
        end;
    else
        local J=T[0](D,x+1);
        return J<128 and 79 or 146,x,J,h;
    end;
end,qQ=function(T,D,h,x,J,u,Q,S)
    if u<=34 then
        local E=T[0](x,S+3);
        local m,b,w,R,n=16384*(h-128),2097152*(D-128),Q-128,128*(E%128),E%128;
        local Q=2097152*(E-n);
        E=m+(R+(w+b+Q));
        return 0,4+S,J,E;elseif u<=35 then
        local u=T[0](x,S);
        return u<128 and 29 or 6,S,4,u;
    else
        local T=128*(h-128)+D;
        return 27,2+S,J,T;
    end;
end,[55]=typeof,W=function(T,...)
    (...)[...]=nil;
end,[101]=string.sub,[40]=buffer.fill,[98]=bit32.bor,UZ=function(T,D,h,x,J,u,Q,S,E)
    if Q<=39 then
        return 209>=u and 117 or 6,x,E;elseif Q<=40 then
        local u,Q=S-1,1+0;
        return 141,{J-Q,nil,Q,x,u+0},E;
    else
        local J=T[0](h,D+2);
        return J>=128 and 115 or 33,x,J;
    end;
end,[30]=string.gsub,[0]=buffer.readu8,oZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if x<=146 then
        if x<=145 then
            h(S,E,(u(D,b,R)));
            local D,h=T.bQ[J],8;
            T[4](T.ZQ,h,(T[73](b,T[105](w,Q+h),T.jQ[D])));
            local h,h=T.bQ[D],T.ZQ;
            local D,u,S=T[52](h,m),T[52](h,4),T[52](h,8);
            return 198,Q,T[34](D,u,S),w;
        else
            return 1,Q,b,w+1;
        end;elseif x<=147 then
        local D=T[0](w,3+Q);
        local h,x,u,S,m=16384*(b-128),(J-128)*2097152,E-128,128*(D%128),D%128;
        local J=(D-m)*2097152;
        D=x+h+u+(J+S);
        return 118,4+Q,D,w;
    else
        local D=T.r;
        if Q<=0 then
            return 42,D,b,w;
        else
            return 123,Q,b,w;
        end;
    end;
end,jQ={},RQ=function(T,T,D,h,x,J,u,Q)
    if J<=13 then
        local J,S=(h-128)*128,(x-128)*16384;
        local x=J+T+S;
        return 0,u+3,D,x;
    else
        local T=(D-128)*128+((Q-128)*16384+h);
        return 35,3+u,T,h;
    end;
end,x=function(T,D,h,x,J,u,Q)
    if D<=30 then
        local D=T[0](u,J);
        return D<128 and 112 or 66,J,Q,D;
    else
        local D=T[0](u,3+J);
        local T,u,S,E=16384*(Q-128),(x-128)*2097152,h-128,128*(D%128);
        local x=(D-D%128)*2097152+T+(E+S+u);
        return 20,J+4,x,h;
    end;
end,[9]=table.pack,N=function(T,D,h,x,J,u,Q,S,E,m)
    if D<=1 then
        if D<=0 then
            return 84,m,1+J,S;
        else
            return 101,m,u+1,S;
        end;elseif D<=2 then
        local b=T[0](h,3+J);
        local w,R,n,v=16384*(m-128),(u-128)*2097152,E-128,b%128*128;
        return 113,2097152*(b-b%128)+(R+(w+(v+n))),4+J,S;elseif D<=3 then
        S[x]=Q;
        return 124,m,u,S;
    else
        local D=T[0](h,u);
        return 128<=D and 8 or 160,m,u,D;
    end;
end,[27]=coroutine.isyieldable,D=function(T,D,h,x,J,u,Q,S,E,m)
    if u<=50 then
        x[S]=D-D%1;
        return 46,h,Q;
    else
        local D=T[0](m,h+3);
        local T,x,u,S=16384*(Q-128),(E-128)*2097152,J-128,128*(D%128);
        local J=2097152*(D-D%128)+u+S+(x+T);
        return 101,h+4,J;
    end;
end,[21]=function(T,D,D,h,x,J,J,u,Q,Q,S,E,E,E,m,b,w,R)
    local R,n,v,B,G,_,M,k,K,N,d,V,t,r,H,y,s,U=T[117],T[73],T[0],T[4],T[105],T[100],T[2],T[80],T[111],T[98],T[79],T[9],T[107],T[119],T[88],T.tQ,T[44],T[89];
    return function(W,O,z)
        local c,l,q,j,Y,L,p,I,o,C,g,a,e,Z,F,A,i,P=R,n,v,B,G,_,M,k,K,N,d,V,t,r,H,y,s,U;
        return function(...)
            local R,n,v,B,G,_,M,k,K,N,d,V,t,r,H,y;
            local s,U=b==74,c(w);
            local w,X,f,TI;
            if s then
                w,X,f,TI=x,z,b,O;
                while true do
                    local DI=h[w];
                    if DI>=40 then
                        if DI>=60 then
                            if DI<70 then
                                if DI<65 then
                                    if DI<62 then
                                        if DI==61 then
                                            U[D[w]]=U[m[w]][Q[w]];
                                        else
                                            U[m[w]]=U[D[w]]//U[Q[w]];
                                        end;elseif DI>=63 then
                                        if DI~=64 then
                                            U[m[w]]=U[D[w]]-J[w];
                                        else
                                            local hI,xI,JI=D[w],Q[w],u[5];
                                            local uI=l(JI[hI],221202151);
                                            JI[hI]=uI;
                                            JI,hI=u[4],uI+1;
                                            uI=q(JI,hI);
                                            local QI,SI;
                                            if uI<128 then
                                                QI,SI=uI,hI+1;
                                            else
                                                local EI=q(JI,hI+1);
                                                if EI<128 then
                                                    QI,SI=(uI-128)*128+EI,hI+2;
                                                else
                                                    local mI=q(JI,hI+2);
                                                    if mI<128 then
                                                        QI,SI=(uI-128)*128+(EI-128)*16384+mI,hI+3;
                                                    else
                                                        local bI=q(JI,hI+3);
                                                        QI,SI=(uI-128)*16384+(EI-128)*2097152+(mI-128)+bI%128*128+(bI-bI%128)*2097152,hI+4;
                                                    end;
                                                end;
                                            end;
                                            hI,uI=xI*16843009,SI+QI;
                                            local EI=uI-QI%4;
                                            for QI=SI,EI-1,4 do
                                                j(JI,QI,(l(Y(JI,QI),hI)));
                                            end;
                                            for hI=EI,uI-1,1 do
                                                L(JI,hI,(l(q(JI,hI),xI)));
                                            end;
                                            D[w]=142;
                                            Q[w]=111;
                                            m[w]=108;
                                            h[w]=20;
                                        end;
                                    else
                                        U[m[w]]=U[D[w]]-U[Q[w]];
                                    end;
                                else
                                    if DI<67 then
                                        if DI~=66 then
                                            U[D[w]]=l(U[m[w]],U[Q[w]]);
                                        else
                                            w=if U[m[w]]<Q[w]then w else D[w];
                                        end;
                                    else
                                        if DI>=68 then
                                            if DI==69 then
                                                U[Q[w]]();
                                            else
                                                U[D[w]]=X;
                                            end;
                                        else
                                            w=if U[m[w]]~=Q[w]then D[w]else w;
                                        end;
                                    end;
                                end;
                            else
                                if DI<75 then
                                    if DI<72 then
                                        if DI==71 then
                                            w=m[w];
                                        else
                                            K=W[m[w]];
                                            U[D[w]]=K[4][K[6]][U[Q[w]]];
                                        end;
                                    else
                                        local hI=w;
                                        if DI>=73 then
                                            if DI~=74 then
                                                f=D[hI];
                                                w=m[hI]+1;
                                                break;
                                            else
                                                local xI,JI,uI=m[hI],l(D[hI],(I(l(TI,(I(p(TI,29),7))),536870911))),u[5];
                                                local QI=l(uI[xI],221202151);
                                                uI[xI]=QI;
                                                uI,xI=u[4],QI+1;
                                                QI=q(uI,xI);
                                                local SI,EI;
                                                if QI<128 then
                                                    SI,EI=QI,xI+1;
                                                else
                                                    local mI=q(uI,xI+1);
                                                    if mI<128 then
                                                        SI,EI=(QI-128)*128+mI,xI+2;
                                                    else
                                                        local bI=q(uI,xI+2);
                                                        if bI<128 then
                                                            SI,EI=(QI-128)*128+(mI-128)*16384+bI,xI+3;
                                                        else
                                                            local wI=q(uI,xI+3);
                                                            SI,EI=(QI-128)*16384+(mI-128)*2097152+(bI-128)+wI%128*128+(wI-wI%128)*2097152,xI+4;
                                                        end;
                                                    end;
                                                end;
                                                xI,QI=JI*16843009,EI+SI;
                                                local mI=QI-SI%4;
                                                for SI=EI,mI-1,4 do
                                                    j(uI,SI,(l(Y(uI,SI),xI)));
                                                end;
                                                for xI=mI,QI-1,1 do
                                                    L(uI,xI,(l(q(uI,xI),JI)));
                                                end;
                                                m[hI]=112;
                                                D[hI]=244;
                                                Q[hI]=137;
                                                h[hI]=20;
                                            end;
                                        else
                                            U[m[hI]]=W[D[hI]][U[Q[hI]]];
                                        end;
                                        w=hI;
                                    end;
                                else
                                    if DI<77 then
                                        if DI==76 then
                                            N,K=(l(D[w],(I(l(TI,(I(p(TI,29),7))),536870911)))),m[w]+1;
                                            for hI=1,Q[w],1 do
                                                N=I(l(N,(o(N,13))),536870911);
                                                N=l(N,(p(N,13)));
                                                N=I(l(N,(o(N,14))),536870911);
                                                m[K]=l(m[K],(I(p(N,0),127)));
                                                D[K]=l(D[K],(I(p(N,7),127)));
                                                Q[K]=l(Q[K],(I(p(N,14),127)));
                                                h[K]=l(h[K],(I(p(N,21),127)));
                                                K=K+1;
                                            end;
                                            h[w]=20;
                                        else
                                            return;
                                        end;
                                    else
                                        if DI>=78 then
                                            if DI==79 then
                                                TI=U[D[w]];
                                            else
                                                N,K=(l(D[w],(I(l(X,(I(p(X,29),7))),536870911)))),m[w]+1;
                                                for hI=1,Q[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    m[K]=l(m[K],(I(p(N,0),127)));
                                                    D[K]=l(D[K],(I(p(N,7),127)));
                                                    Q[K]=l(Q[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=20;
                                            end;
                                        else
                                            return J[w];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if DI>=50 then
                                if DI<55 then
                                    if DI<52 then
                                        if DI==51 then
                                            U[Q[w]]=W[m[w]];
                                        else
                                            X=U[m[w]];
                                        end;
                                    else
                                        if DI>=53 then
                                            if DI~=54 then
                                                U[Q[w]]=C(U[m[w]],E[w]);
                                            else
                                                U[m[w]]=U[D[w]]-Q[w];
                                            end;
                                        else
                                            U[D[w]][m[w]]=U[Q[w]];
                                        end;
                                    end;
                                else
                                    if DI<57 then
                                        if DI==56 then
                                            U[m[w]]=U[D[w]]+J[w];
                                        else
                                            U[Q[w]]=D[w]+U[m[w]];
                                        end;
                                    else
                                        if DI>=58 then
                                            if DI~=59 then
                                                U[m[w]]=l(J[w],E[w]);
                                            else
                                                U[D[w]]=U[m[w]]%Q[w];
                                            end;
                                        else
                                            N,K=m[w],D[w]+1;
                                            for hI=1,Q[w],1 do
                                                N=I(l(N,(o(N,13))),536870911);
                                                N=l(N,(p(N,13)));
                                                N=I(l(N,(o(N,14))),536870911);
                                                m[K]=l(m[K],(I(p(N,0),127)));
                                                D[K]=l(D[K],(I(p(N,7),127)));
                                                Q[K]=l(Q[K],(I(p(N,14),127)));
                                                h[K]=l(h[K],(I(p(N,21),127)));
                                                K=K+1;
                                            end;
                                            h[w]=20;
                                        end;
                                    end;
                                end;
                            else
                                if DI<45 then
                                    if DI>=42 then
                                        if DI<43 then
                                            w=if m[w]<U[D[w]]then w else Q[w];
                                        else
                                            if DI==44 then
                                                w=if U[Q[w]]<=m[w]then w else D[w];
                                            else
                                                U[Q[w]]=T;
                                            end;
                                        end;
                                    else
                                        w=if DI~=41 then U[m[w]]else U[Q[w]];
                                    end;
                                else
                                    if DI<47 then
                                        if DI~=46 then
                                            y,K={[5]=y,[6]=_,[9]=G,[8]=t,[7]=B},m[w];
                                            G,_=U[K+2]+0,U[K+1]+0;
                                            B=U[K]-G;
                                            w=D[w];
                                        else
                                            U[D[w]][U[Q[w]]]=U[m[w]];
                                        end;
                                    else
                                        if DI>=48 then
                                            if DI==49 then
                                                U[Q[w]]=U[m[w]]*D[w];
                                            else
                                                U[Q[w]]=TI;
                                            end;
                                        else
                                            U[Q[w]]=U[m[w]]+U[D[w]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if DI<20 then
                            if DI>=10 then
                                if DI>=15 then
                                    if DI<17 then
                                        if DI~=16 then
                                            local hI,xI,JI=m[w],U[Q[w]],U[D[w]];
                                            local uI,QI=I(xI,4294967295),I(JI,4294967295);
                                            local xI,JI,SI,EI=I(uI,65535),p(uI,16),I(QI,65535),p(QI,16);
                                            QI=I(xI*SI+o(I(xI*EI+JI*SI,65535),16),4294967295);
                                            JI=nil;
                                            repeat
                                                SI=QI%4294967296;
                                                if SI~=SI then
                                                    JI=0;
                                                    break;
                                                end;
                                                JI=SI-SI%1;
                                            until true;
                                            U[hI]=JI;
                                        else
                                            U[D[w]]=I(U[m[w]],U[Q[w]]);
                                        end;
                                    else
                                        if DI<18 then
                                            local hI,xI,JI=m[w],l(D[w],(I(l(X,(I(p(X,29),7))),536870911))),u[5];
                                            local uI=l(JI[hI],221202151);
                                            JI[hI]=uI;
                                            hI,JI=u[4],uI+1;
                                            uI=q(hI,JI);
                                            local QI,SI;
                                            if uI<128 then
                                                QI,SI=uI,JI+1;
                                            else
                                                local EI=q(hI,JI+1);
                                                if EI<128 then
                                                    QI,SI=(uI-128)*128+EI,JI+2;
                                                else
                                                    local mI=q(hI,JI+2);
                                                    if mI<128 then
                                                        QI,SI=(uI-128)*128+(EI-128)*16384+mI,JI+3;
                                                    else
                                                        local bI=q(hI,JI+3);
                                                        QI,SI=(uI-128)*16384+(EI-128)*2097152+(mI-128)+bI%128*128+(bI-bI%128)*2097152,JI+4;
                                                    end;
                                                end;
                                            end;
                                            uI,JI=xI*16843009,SI+QI;
                                            local EI=JI-QI%4;
                                            for QI=SI,EI-1,4 do
                                                j(hI,QI,(l(Y(hI,QI),uI)));
                                            end;
                                            for uI=EI,JI-1,1 do
                                                L(hI,uI,(l(q(hI,uI),xI)));
                                            end;
                                            m[w]=79;
                                            D[w]=39;
                                            Q[w]=241;
                                            h[w]=20;
                                        else
                                            if DI~=19 then
                                                B,_,G,t=y[7],y[6],y[9],y[8];
                                                y=y[5];
                                            else
                                                K=Q[w];
                                                U[K],U[K+1]=D[w],U[m[w]];
                                            end;
                                        end;
                                    end;
                                else
                                    if DI>=12 then
                                        if DI<13 then
                                            U[Q[w]]=U[D[w]](U[m[w]]);
                                        else
                                            if DI~=14 then
                                                K,N={...},D[w];
                                                g(K,1,m[w],N,U);
                                            else
                                                K,N,R,V=l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w],Q[w],m[w];
                                                r=N<16384 and 7 or(N<2097152 and 14 or 21);
                                                n,k=I(N,o(1,r)-1),p(N,r);
                                                Q[w]=l(R,50,(I(p(K,14),127)));
                                                h[w]=l(k,1,(I(p(K,21),127)));
                                                D[w]=l(n,85,(I(p(K,7),127)));
                                                m[w]=l(V,125,(I(K,127)));
                                                w=w-1;
                                            end;
                                        end;
                                    else
                                        if DI==11 then
                                            U[m[w]]=C(U[Q[w]],U[D[w]]);
                                        else
                                            U[Q[w]]=U[D[w]][S[w]];
                                        end;
                                    end;
                                end;
                            else
                                if DI>=5 then
                                    if DI>=7 then
                                        if DI>=8 then
                                            if DI==9 then
                                                U[Q[w]]=l(U[D[w]],m[w]);
                                            else
                                                U[m[w]]=U[D[w]]%U[Q[w]];
                                            end;
                                        else
                                            w=if U[Q[w]]then D[w]else m[w];
                                        end;
                                    else
                                        if DI==6 then
                                            local hI,xI,JI=m[w],U[Q[w]],D[w];
                                            local uI,QI=I(xI,4294967295),I(JI,4294967295);
                                            local xI,SI,EI,mI=I(uI,65535),p(uI,16),I(QI,65535),p(QI,16);
                                            QI=I(xI*EI+o(I(xI*mI+SI*EI,65535),16),4294967295);
                                            EI=nil;
                                            repeat
                                                JI=QI%4294967296;
                                                if JI~=JI then
                                                    EI=0;
                                                    break;
                                                end;
                                                EI=JI-JI%1;
                                            until true;
                                            U[hI]=EI;
                                        else
                                            U[m[w]](U[Q[w]]);
                                        end;
                                    end;
                                else
                                    if DI<2 then
                                        if DI~=1 then
                                            U[D[w]]=U[Q[w]]//m[w];
                                        else
                                            U[D[w]]=Q[w];
                                        end;
                                    else
                                        if DI>=3 then
                                            if DI==4 then
                                                U[Q[w]]=l(U[m[w]],E[w]);
                                            else
                                                U[Q[w]]=U[m[w]]+D[w];
                                            end;
                                        else
                                            K,N=D[w],m[w];
                                            R={n=N-K+1};
                                            g(U,K,N,1,R);
                                            U[Q[w]]=R;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if DI>=30 then
                                if DI>=35 then
                                    if DI>=37 then
                                        if DI>=38 then
                                            if DI==39 then
                                                U[Q[w]]=U[m[w]]<D[w];
                                            else
                                                K=W[D[w]];
                                                U[m[w]]=K[4][K[6]];
                                            end;
                                        else
                                            U[m[w]]=U[Q[w]]~=D[w];
                                        end;
                                    else
                                        if DI==36 then
                                            K,N,R=m[w],D[w],Q[w];
                                            V,r,n=K+R-1,K+N,a(U[K](e(U,K+1,K+N)));
                                            g(n,1,R,K,U);
                                        else
                                            U[m[w]]=T[Q[w]];
                                        end;
                                    end;
                                else
                                    if DI<32 then
                                        if DI~=31 then
                                            U[D[w]]=Q[w]*U[m[w]];
                                        else
                                            w=if U[D[w]]then m[w]else Q[w];
                                        end;
                                    else
                                        if DI<33 then
                                            local hI,xI,JI=m[w],U[D[w]];
                                            repeat
                                                local uI=xI%4294967296;
                                                if uI~=uI then
                                                    JI=0;
                                                    break;
                                                end;
                                                JI=uI-uI%1;
                                            until true;
                                            U[hI]=JI;
                                        else
                                            if DI==34 then
                                                U[Q[w]]=U[m[w]][U[D[w]]];
                                            else
                                                B+=G;
                                                K=if G<=0 then B>=_ else B<=_;
                                                if K then
                                                    U[D[w]]=B;
                                                    w=Q[w];
                                                else
                                                    w=m[w];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if DI<25 then
                                    if DI<22 then
                                        if DI==21 then
                                            U[D[w]]=I(U[m[w]],Q[w]);
                                        end;
                                    else
                                        if DI<23 then
                                            K,N,R,V=l(X,I(p(X,14),262143),(I(p(X,28),15))),m[w],Q[w],D[w];
                                            r=N<2097152 and 7 or 14;
                                            n,k=p(N,r),I(N,o(1,r)-1);
                                            h[w]=l(n,101,(I(p(K,21),127)));
                                            m[w]=l(k,18,(I(K,127)));
                                            D[w]=l(V,91,(I(p(K,7),127)));
                                            Q[w]=l(R,81,(I(p(K,14),127)));
                                            w=w-1;
                                        else
                                            if DI~=24 then
                                                K=W[Q[w]];
                                                K[4][K[6]]=U[D[w]];
                                            else
                                                U[m[w]]=U[Q[w]];
                                            end;
                                        end;
                                    end;
                                else
                                    if DI<27 then
                                        if DI~=26 then
                                            U[m[w]]=-U[D[w]];
                                        else
                                            U[Q[w]]={};
                                        end;
                                    else
                                        if DI>=28 then
                                            if DI~=29 then
                                                K,N,R=Q[w],{...},D[w];
                                                g(N,1,K-1,R,U);
                                                U[R+K-1]=a(Z(K,...));
                                            else
                                                K=m[w];
                                                U[K],U[K+1]=U[D[w]],U[Q[w]];
                                            end;
                                        else
                                            K=Q[w];
                                            N,R,V=U[K],U[K+1],U[K+2];
                                            U[K]=N(R,V);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    w=w+1;
                end;
            else
                TI,X,w,f=O,z,x,b;
            end;
            if f==97 then
                while true do
                    local x,b=h[w];
                    if x>=44 then
                        if x<66 then
                            if x<55 then
                                if x<49 then
                                    if x>=46 then
                                        if x<47 then
                                            U[m[w]]=U[D[w]]==U[Q[w]];elseif x~=48 then
                                            local O,z,Z=m[w],U[D[w]];
                                            repeat
                                                s=z%4294967296;
                                                if s~=s then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=s-s%1;
                                            until true;
                                            U[O]=Z;
                                        else
                                            U[Q[w]][U[D[w]]]=U[m[w]];
                                        end;elseif x==45 then
                                        U[m[w]]=I(U[D[w]],J[w]);
                                    else
                                        U[m[w]]=u;
                                    end;
                                else
                                    if x<52 then
                                        local O=w;
                                        if x<50 then
                                            U[Q[O]]=I(U[m[O]],U[D[O]]);elseif x==51 then
                                            U[m[O]]=U[D[O]]%Q[O];
                                        else
                                            f=m[O];
                                            w=Q[O]+1;
                                            break;
                                        end;
                                        w=O;
                                    else
                                        if x>=53 then
                                            if x~=54 then
                                                U[Q[w]]=p(U[D[w]],m[w]);
                                            else
                                                U[D[w]]=U[Q[w]];
                                            end;
                                        else
                                            w=if U[D[w]]then m[w]else Q[w];
                                        end;
                                    end;
                                end;
                            else
                                if x>=60 then
                                    if x>=63 then
                                        if x>=64 then
                                            if x~=65 then
                                                K=W[Q[w]];
                                                K[4][K[6]]=S[w];
                                            else
                                                K,N,R=Q[w],D[w],m[w];
                                                V,r,n=K+R-1,K+N,a(U[K](e(U,K+1,K+N)));
                                                g(n,1,R,K,U);
                                            end;
                                        else
                                            X=U[m[w]];
                                        end;
                                    else
                                        if x>=61 then
                                            if x==62 then
                                                K,N,R,V=l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w],m[w],Q[w];
                                                r=N<16384 and 7 or(N<2097152 and 14 or 21);
                                                n,k=p(N,r),I(N,o(1,r)-1);
                                                D[w]=l(k,59,(I(p(K,14),127)));
                                                m[w]=l(R,104,(I(K,127)));
                                                Q[w]=l(V,73,(I(p(K,7),127)));
                                                h[w]=l(n,0,(I(p(K,21),127)));
                                                w=w-1;
                                            else
                                                local O,z=Q[w];
                                                local Z,DI=S[w],E[w];
                                                local hI=DI[0];
                                                if hI then
                                                    local xI=#hI/3;
                                                    if xI>0 then
                                                        z={};
                                                        local JI,uI=H,v;
                                                        for QI=1,xI,1 do
                                                            local xI=(QI-1)*3;
                                                            local SI,EI=hI[xI+1],hI[xI+3];
                                                            if SI==2 then
                                                                JI=JI or{};
                                                                local mI=JI[EI];
                                                                if mI then
                                                                 else
                                                                    mI={[6]=EI,[4]=U};
                                                                    JI[EI]=mI;
                                                                end;
                                                                z[QI]=mI;
                                                            else
                                                                if SI==0 then
                                                                    z[QI]=U[EI];
                                                                else
                                                                    if SI==3 then
                                                                        z[QI]=W[EI];
                                                                    else
                                                                        if SI==1 then
                                                                            uI=uI or{};
                                                                            local SI=uI[EI];
                                                                            if SI then
                                                                             else
                                                                                SI={[6]=EI,[5]=hI[xI+2],[4]=U};
                                                                                uI[EI]=SI;
                                                                            end;
                                                                            z[QI]=SI;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        H,v=JI,uI;
                                                    else
                                                    end;
                                                else
                                                end;
                                                hI=DI[-2];
                                                DI[hI]=z;
                                                local z=Z(e(DI,1,DI[-1]));
                                                DI[hI]=nil;
                                                U[O]=z;
                                            end;
                                        else
                                            w=U[D[w]];
                                        end;
                                    end;
                                else
                                    if x<57 then
                                        if x==56 then
                                            w=if Q[w]<U[m[w]]then w else D[w];
                                        else
                                            U[Q[w]]=U[m[w]](U[D[w]]);
                                        end;
                                    else
                                        if x>=58 then
                                            if x~=59 then
                                                U[D[w]]=h;
                                            else
                                                N,K=(l(Q[w],(I(l(TI,(I(p(TI,29),7))),536870911)))),m[w]+1;
                                                for O=1,D[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    m[K]=l(m[K],(I(p(N,0),127)));
                                                    Q[K]=l(Q[K],(I(p(N,7),127)));
                                                    D[K]=l(D[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=38;
                                            end;
                                        else
                                            local O,z,Z=m[w],Q[w],u[5];
                                            local DI=l(Z[O],221202151);
                                            Z[O]=DI;
                                            Z,O=u[4],DI+1;
                                            DI=q(Z,O);
                                            local hI,xI;
                                            if DI<128 then
                                                hI,xI=DI,O+1;
                                            else
                                                local JI=q(Z,O+1);
                                                if JI<128 then
                                                    hI,xI=(DI-128)*128+JI,O+2;
                                                else
                                                    local uI=q(Z,O+2);
                                                    if uI<128 then
                                                        hI,xI=(DI-128)*128+(JI-128)*16384+uI,O+3;
                                                    else
                                                        local QI=q(Z,O+3);
                                                        hI,xI=(DI-128)*16384+(JI-128)*2097152+(uI-128)+QI%128*128+(QI-QI%128)*2097152,O+4;
                                                    end;
                                                end;
                                            end;
                                            DI,O=z*16843009,xI+hI;
                                            local JI=O-hI%4;
                                            for hI=xI,JI-1,4 do
                                                j(Z,hI,(l(Y(Z,hI),DI)));
                                            end;
                                            for DI=JI,O-1,1 do
                                                L(Z,DI,(l(q(Z,DI),z)));
                                            end;
                                            m[w]=135;
                                            Q[w]=154;
                                            D[w]=119;
                                            h[w]=38;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if x>=77 then
                                if x<83 then
                                    if x>=80 then
                                        if x>=81 then
                                            if x~=82 then
                                                if H then
                                                    local O=Q[w];
                                                    local z=H[O];
                                                    if z then
                                                        z[4]=z;
                                                        z[5]=U[O];
                                                        z[6]=5;
                                                        H[O]=nil;
                                                    end;
                                                end;
                                            else
                                                U[Q[w]]=l(U[D[w]],U[m[w]]);
                                            end;elseif H then
                                            local O=D[w];
                                            local z=H[O];
                                            if z then
                                                z[4]=z;
                                                z[5]=U[O];
                                                z[6]=5;
                                                H[O]=nil;
                                            end;
                                            z=m[w];
                                            O=H[z];
                                            if O then
                                                O[4]=O;
                                                O[5]=U[z];
                                                O[6]=5;
                                                H[z]=nil;
                                            end;
                                        end;
                                    else
                                        if x<78 then
                                            U[Q[w]]=l(U[D[w]],S[w]);
                                        else
                                            if x==79 then
                                                K=D[w];
                                                local O,z=B();
                                                if O then
                                                    U[K]=z;
                                                    w=m[w];
                                                else
                                                    w=Q[w];
                                                end;
                                                N,R=O,z;
                                            else
                                                N,K=(l(Q[w],(I(l(X,(I(p(X,29),7))),536870911)))),m[w]+1;
                                                for O=1,D[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    m[K]=l(m[K],(I(p(N,0),127)));
                                                    Q[K]=l(Q[K],(I(p(N,7),127)));
                                                    D[K]=l(D[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=38;
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=86 then
                                        if x<87 then
                                            w=Q[w];
                                        else
                                            if x~=88 then
                                                U[D[w]]=U[m[w]]+Q[w];
                                            else
                                                U[Q[w]]=U[m[w]]-E[w];
                                            end;
                                        end;
                                    else
                                        if x>=84 then
                                            if x==85 then
                                                U[D[w]]=C(U[m[w]],U[Q[w]]);
                                            else
                                                U[D[w]][J[w]]=U[m[w]];
                                            end;
                                        else
                                            b=y;
                                            y,K,N={[5]=b,[6]=_,[9]=G,[8]=t,[7]=B},Q[w],F(A);
                                            N(T,U[K],U[K+1],U[K+2]);
                                            t=D[w];
                                            w,B=m[w],N;
                                        end;
                                    end;
                                end;
                            else
                                if x<71 then
                                    if x<68 then
                                        if x~=67 then
                                            U[Q[w]]=U[D[w]]+S[w];
                                        else
                                            U[m[w]]=D;
                                        end;
                                    else
                                        if x<69 then
                                            U[Q[w]]=U[D[w]]-U[m[w]];
                                        else
                                            if x==70 then
                                                local O,z,Z=m[w],l(Q[w],(I(l(TI,(I(p(TI,29),7))),536870911))),u[5];
                                                local DI=l(Z[O],221202151);
                                                Z[O]=DI;
                                                O,Z=u[4],DI+1;
                                                DI=q(O,Z);
                                                local hI,xI;
                                                if DI<128 then
                                                    hI,xI=DI,Z+1;
                                                else
                                                    local JI=q(O,Z+1);
                                                    if JI<128 then
                                                        hI,xI=(DI-128)*128+JI,Z+2;
                                                    else
                                                        local uI=q(O,Z+2);
                                                        if uI<128 then
                                                            hI,xI=(DI-128)*128+(JI-128)*16384+uI,Z+3;
                                                        else
                                                            local QI=q(O,Z+3);
                                                            hI,xI=(DI-128)*16384+(JI-128)*2097152+(uI-128)+QI%128*128+(QI-QI%128)*2097152,Z+4;
                                                        end;
                                                    end;
                                                end;
                                                Z,DI=z*16843009,xI+hI;
                                                local JI=DI-hI%4;
                                                for hI=xI,JI-1,4 do
                                                    j(O,hI,(l(Y(O,hI),Z)));
                                                end;
                                                for Z=JI,DI-1,1 do
                                                    L(O,Z,(l(q(O,Z),z)));
                                                end;
                                                m[w]=185;
                                                Q[w]=218;
                                                D[w]=197;
                                                h[w]=38;
                                            else
                                                w=if U[Q[w]]~=U[m[w]]then D[w]else w;
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=74 then
                                        if x<75 then
                                            U[Q[w]]=m[w];elseif x~=76 then
                                            U[m[w]]=not U[Q[w]];
                                        else
                                            U[m[w]]=U[D[w]][Q[w]];
                                        end;
                                    else
                                        if x<72 then
                                            U[m[w]]=E[w];
                                        else
                                            if x~=73 then
                                                N,K=m[w],D[w]+1;
                                                for O=1,Q[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    m[K]=l(m[K],(I(p(N,0),127)));
                                                    Q[K]=l(Q[K],(I(p(N,7),127)));
                                                    D[K]=l(D[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=38;
                                            else
                                                w=if S[w]<=U[D[w]]then w else Q[w];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if x>=22 then
                            if x<33 then
                                if x>=27 then
                                    if x<30 then
                                        if x>=28 then
                                            if x~=29 then
                                                if H then
                                                    for O in i,H,nil do
                                                        local z=H[O];
                                                        if z then
                                                            z[4]=z;
                                                            z[5]=U[O];
                                                            z[6]=5;
                                                            H[O]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if v then
                                                    for O,z in i,v,nil do
                                                        local Z=z[5];
                                                        if v then
                                                            z=v[O];
                                                            if z then
                                                                local DI,hI=O+Z,c(Z);
                                                                g(U,O,DI-1,1,hI);
                                                                z[4]=hI;
                                                                z[6]=1;
                                                                v[O]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return U[D[w]];
                                            else
                                                U[m[w]]=U[D[w]]//Q[w];
                                            end;
                                        else
                                            K,N,R,V=l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w],Q[w],m[w];
                                            r=N<2097152 and 7 or 14;
                                            n,k=I(N,o(1,r)-1),p(N,r);
                                            Q[w]=l(R,90,(I(p(K,7),127)));
                                            D[w]=l(n,78,(I(p(K,14),127)));
                                            h[w]=l(k,17,(I(p(K,21),127)));
                                            m[w]=l(V,37,(I(K,127)));
                                            w=w-1;
                                        end;
                                    else
                                        if x<31 then
                                            w=if U[D[w]]<=m[w]then w else Q[w];
                                        else
                                            if x~=32 then
                                                U[Q[w]]=U[m[w]]+U[D[w]];
                                            else
                                                U[Q[w]]=U[m[w]]==D[w];
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=24 then
                                        if x<25 then
                                            U[D[w]](J[w],S[w]);elseif x~=26 then
                                            U[Q[w]]=U[m[w]]*D[w];
                                        else
                                            U[m[w]]=T[D[w]];
                                        end;
                                    else
                                        if x==23 then
                                            b=y;
                                            y,K={[5]=b,[6]=_,[9]=G,[8]=t,[7]=B},D[w];
                                            G,_=U[K+2]+0,U[K+1]+0;
                                            B=U[K]-G;
                                            w=m[w];
                                        else
                                            B,_,G,t=y[7],y[6],y[9],y[8];
                                            y=y[5];
                                        end;
                                    end;
                                end;
                            else
                                if x>=38 then
                                    if x>=41 then
                                        if x<42 then
                                            U[Q[w]]();
                                        else
                                            w=if x==43 then if U[m[w]]~=D[w]then Q[w]else w else if U[Q[w]]<D[w]then w else m[w];
                                        end;
                                    else
                                        if x>=39 then
                                            if x~=40 then
                                                U[Q[w]]=U[D[w]]~=m[w];
                                            else
                                                K=W[m[w]];
                                                K[4][K[6]]=U[D[w]];
                                            end;
                                        else
                                        end;
                                    end;
                                else
                                    if x>=35 then
                                        if x>=36 then
                                            if x~=37 then
                                                U[m[w]]=l(U[D[w]],Q[w]);
                                            else
                                                U[D[w]]=U[m[w]]*J[w];
                                            end;
                                        else
                                            U[D[w]]=U[Q[w]]-m[w];
                                        end;
                                    else
                                        if x==34 then
                                            U[Q[w]]={};
                                        else
                                            K=D[w];
                                            U[K],U[K+1]=U[Q[w]],U[m[w]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if x>=11 then
                                if x>=16 then
                                    if x>=19 then
                                        if x<20 then
                                            U[m[w]](U[Q[w]]);
                                        else
                                            if x==21 then
                                                U[m[w]]=U[D[w]]<Q[w];
                                            else
                                                B+=G;
                                                K=if G<=0 then B>=_ else B<=_;
                                                if K then
                                                    U[D[w]]=B;
                                                    w=Q[w];
                                                else
                                                    w=m[w];
                                                end;
                                            end;
                                        end;
                                    else
                                        if x>=17 then
                                            if x==18 then
                                                local b,O,z=m[w],U[Q[w]],U[D[w]];
                                                local Z,DI=I(O,4294967295),I(z,4294967295);
                                                local O,z,hI,xI=I(Z,65535),p(Z,16),I(DI,65535),p(DI,16);
                                                DI=I(O*hI+o(I(O*xI+z*hI,65535),16),4294967295);
                                                O=nil;
                                                repeat
                                                    xI=DI%4294967296;
                                                    if xI~=xI then
                                                        O=0;
                                                        break;
                                                    end;
                                                    O=xI-xI%1;
                                                until true;
                                                U[b]=O;
                                            else
                                                U[Q[w]]=X;
                                            end;
                                        else
                                            U[D[w]]=TI;
                                        end;
                                    end;
                                else
                                    if x>=13 then
                                        if x<14 then
                                            K=W[m[w]];
                                            U[D[w]]=K[4][K[6]];
                                        else
                                            if x~=15 then
                                                U[m[w]]=Q;
                                            else
                                                K=W[D[w]];
                                                K[4][K[6]][U[m[w]]]=U[Q[w]];
                                            end;
                                        end;
                                    else
                                        if x==12 then
                                            U[m[w]]=Q[w]*U[D[w]];
                                        else
                                            if H then
                                                for b in i,H,nil do
                                                    local O=H[b];
                                                    if O then
                                                        O[4]=O;
                                                        O[5]=U[b];
                                                        O[6]=5;
                                                        H[b]=nil;
                                                    end;
                                                end;
                                            end;
                                            if v then
                                                for b,O in i,v,nil do
                                                    local z=O[5];
                                                    if v then
                                                        O=v[b];
                                                        if O then
                                                            local Z,DI=b+z-1,c(z);
                                                            g(U,b,Z,1,DI);
                                                            O[4]=DI;
                                                            O[6]=1;
                                                            v[b]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;
                                    end;
                                end;
                            else
                                if x<5 then
                                    if x>=2 then
                                        if x<3 then
                                            U[Q[w]]=U[m[w]][U[D[w]]];elseif x==4 then
                                            U[m[w]][Q[w]]=U[D[w]];
                                        else
                                            U[Q[w]]=U[m[w]]%U[D[w]];
                                        end;
                                    else
                                        if x~=1 then
                                            U[m[w]]=Q[w]+U[D[w]];
                                        else
                                            TI=U[Q[w]];
                                        end;
                                    end;
                                else
                                    if x>=8 then
                                        if x>=9 then
                                            if x~=10 then
                                                U[D[w]]=m;
                                            else
                                                K=W[Q[w]];
                                                K[4][K[6]][U[m[w]]]=E[w];
                                            end;
                                        else
                                            w=if U[Q[w]]then D[w]else m[w];
                                        end;
                                    else
                                        if x>=6 then
                                            if x~=7 then
                                                local x,b,O=m[w],l(Q[w],(I(l(X,(I(p(X,29),7))),536870911))),u[5];
                                                local z=l(O[x],221202151);
                                                O[x]=z;
                                                x,O=u[4],z+1;
                                                z=q(x,O);
                                                local Z,DI;
                                                if z<128 then
                                                    Z,DI=z,O+1;
                                                else
                                                    local hI=q(x,O+1);
                                                    if hI<128 then
                                                        Z,DI=(z-128)*128+hI,O+2;
                                                    else
                                                        local xI=q(x,O+2);
                                                        if xI<128 then
                                                            Z,DI=(z-128)*128+(hI-128)*16384+xI,O+3;
                                                        else
                                                            local JI=q(x,O+3);
                                                            Z,DI=(z-128)*16384+(hI-128)*2097152+(xI-128)+JI%128*128+(JI-JI%128)*2097152,O+4;
                                                        end;
                                                    end;
                                                end;
                                                z,O=b*16843009,DI+Z;
                                                local hI=O-Z%4;
                                                for Z=DI,hI-1,4 do
                                                    j(x,Z,(l(Y(x,Z),z)));
                                                end;
                                                for z=hI,O-1,1 do
                                                    L(x,z,(l(q(x,z),b)));
                                                end;
                                                m[w]=22;
                                                Q[w]=75;
                                                D[w]=136;
                                                h[w]=38;
                                            else
                                                U[m[w]]=U[D[w]]//U[Q[w]];
                                            end;
                                        else
                                            K=W[Q[w]];
                                            U[m[w]]=K[4][K[6]][U[D[w]]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    w=w+1;
                end;
            else
            end;
            if f==46 then
                while true do
                    local x,b=h[w];
                    if x>=92 then
                        if x<138 then
                            if x>=115 then
                                if x<126 then
                                    if x>=120 then
                                        if x>=123 then
                                            if x<124 then
                                                U[D[w]][m[w]]=J[w];elseif x~=125 then
                                                U[Q[w]]=U[D[w]]-m[w];
                                            else
                                                U[m[w]]=I(D[w],U[Q[w]]);
                                            end;elseif x>=121 then
                                            if x~=122 then
                                                U[m[w]]=U[D[w]]==Q[w];
                                            else
                                                U[m[w]]=U[D[w]]*U[Q[w]];
                                            end;
                                        else
                                            U[m[w]](E[w],J[w]);
                                        end;
                                    else
                                        if x>=117 then
                                            if x<118 then
                                                if H then
                                                    s=D[w];
                                                    local O=H[s];
                                                    if O then
                                                        O[4]=O;
                                                        O[5]=U[s];
                                                        O[6]=5;
                                                        H[s]=nil;
                                                    end;
                                                    O=Q[w];
                                                    local z=H[O];
                                                    if z then
                                                        z[4]=z;
                                                        z[5]=U[O];
                                                        z[6]=5;
                                                        H[O]=nil;
                                                    end;
                                                    z=m[w];
                                                    O=H[z];
                                                    if O then
                                                        O[4]=O;
                                                        O[5]=U[z];
                                                        O[6]=5;
                                                        H[z]=nil;
                                                    end;
                                                end;
                                            else
                                                local O,z,Z;
                                                if x~=119 then
                                                    K,O,z,Z=Q[w],B();
                                                    if O then
                                                        U[K]=z;
                                                        U[K+1]=Z;
                                                        w=D[w];
                                                    else
                                                        w=m[w];
                                                    end;
                                                else
                                                    if H then
                                                        for DI in i,H,nil do
                                                            local hI=H[DI];
                                                            if hI then
                                                                hI[4]=hI;
                                                                hI[5]=U[DI];
                                                                hI[6]=5;
                                                                H[DI]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if v then
                                                        for DI,hI in i,v,nil do
                                                            local xI=hI[5];
                                                            if v then
                                                                hI=v[DI];
                                                                if hI then
                                                                    local JI,uI=DI+xI-1,c(xI);
                                                                    g(U,DI,JI,1,uI);
                                                                    hI[4]=uI;
                                                                    hI[6]=1;
                                                                    v[DI]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return S[w];
                                                end;
                                                N,R,V=O,z,Z;
                                            end;
                                        else
                                            if x==116 then
                                                U[D[w]]=U;
                                            else
                                                U[m[w]](E[w],J[w]);
                                                U[m[w+1]]=Q[w+1];
                                                U[D[w+2]]();
                                                w+=2;
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=132 then
                                        if x>=135 then
                                            if x>=136 then
                                                if x~=137 then
                                                    U[m[w]]=-U[Q[w]];
                                                else
                                                    U[D[w]](J[w],U[m[w]]);
                                                end;
                                            else
                                                U[m[w]]=c(Q[w]);
                                            end;elseif x<133 then
                                            U[D[w]]=U[Q[w]]~=S[w];elseif x==134 then
                                            U[D[w]]=U[Q[w]][U[m[w]]];
                                        else
                                            T[D[w]]=U[Q[w]];
                                        end;
                                    else
                                        if x>=129 then
                                            if x>=130 then
                                                if x==131 then
                                                    local O,z,Z=Q[w],D[w],u[5];
                                                    local DI=l(Z[O],221202151);
                                                    Z[O]=DI;
                                                    O,Z=u[4],DI+1;
                                                    DI=q(O,Z);
                                                    local hI,xI;
                                                    if DI<128 then
                                                        hI,xI=DI,Z+1;
                                                    else
                                                        local JI=q(O,Z+1);
                                                        if JI<128 then
                                                            hI,xI=(DI-128)*128+JI,Z+2;
                                                        else
                                                            local uI=q(O,Z+2);
                                                            if uI<128 then
                                                                hI,xI=(DI-128)*128+(JI-128)*16384+uI,Z+3;
                                                            else
                                                                local QI=q(O,Z+3);
                                                                hI,xI=(DI-128)*16384+(JI-128)*2097152+(uI-128)+QI%128*128+(QI-QI%128)*2097152,Z+4;
                                                            end;
                                                        end;
                                                    end;
                                                    DI,Z=z*16843009,xI+hI;
                                                    local JI=Z-hI%4;
                                                    for hI=xI,JI-1,4 do
                                                        j(O,hI,(l(Y(O,hI),DI)));
                                                    end;
                                                    for DI=JI,Z-1,1 do
                                                        L(O,DI,(l(q(O,DI),z)));
                                                    end;
                                                    Q[w]=169;
                                                    D[w]=10;
                                                    m[w]=237;
                                                    h[w]=63;
                                                else
                                                    for O=Q[w],D[w],1 do
                                                        U[O]=nil;
                                                    end;
                                                end;
                                            else
                                                w=U[Q[w]];
                                            end;
                                        else
                                            if x>=127 then
                                                if x~=128 then
                                                    U[D[w]]=C(U[Q[w]],S[w]);
                                                else
                                                    U[Q[w]]=U[m[w]][D[w]];
                                                    U[Q[w+1]]=U[m[w+1]][D[w+1]];
                                                    U[Q[w+2]]=U[m[w+2]][D[w+2]];
                                                    U[D[w+3]]=U[Q[w+3]]+U[m[w+3]];
                                                    U[D[w+4]]=U[Q[w+4]]<=m[w+4];
                                                    U[Q[w+5]]=not U[m[w+5]];
                                                    w+=5;
                                                end;
                                            else
                                                U[Q[w]]=D[w]%U[m[w]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if x>=103 then
                                    if x>=109 then
                                        if x<112 then
                                            if x<110 then
                                                U[D[w]]=C(J[w],U[m[w]]);
                                            else
                                                if x~=111 then
                                                    K=Q[w];
                                                    U[K],U[K+1]=U[m[w]],U[D[w]];
                                                else
                                                    U[Q[w]]=U[m[w]][D[w]];
                                                end;
                                            end;
                                        else
                                            if x>=113 then
                                                if x~=114 then
                                                    K=W[m[w]];
                                                    U[Q[w]]=K[4][K[6]];
                                                    U[m[w+1]](E[w+1],J[w+1]);
                                                    K=W[Q[w+2]];
                                                    K[4][K[6]]=S[w+2];
                                                    K=W[m[w+3]];
                                                    U[Q[w+3]]=K[4][K[6]];
                                                    U[D[w+4]]();
                                                    w=w+4;
                                                else
                                                    B+=G;
                                                    K=if G<=0 then B>=_ else B<=_;
                                                    if K then
                                                        U[Q[w]]=B;
                                                        w=m[w];
                                                    else
                                                        w=D[w];
                                                    end;
                                                end;
                                            else
                                                U[Q[w]]=Vector2;
                                            end;
                                        end;
                                    else
                                        if x>=106 then
                                            if x>=107 then
                                                if x==108 then
                                                    U[D[w]]=I(S[w],U[Q[w]]);
                                                else
                                                    U[m[w]]=D[w]+U[Q[w]];
                                                end;
                                            else
                                                K=D[w];
                                                U[K],U[K+1]=m[w],J[w];
                                            end;
                                        else
                                            if x<104 then
                                                K=W[Q[w]];
                                                K[4][K[6]][U[m[w]]]=D[w];
                                            else
                                                if x==105 then
                                                    U[m[w]]=T;
                                                else
                                                    local O;
                                                    local z,Z,DI=Q[w],E[w],S[w];
                                                    local hI=DI[0];
                                                    if hI then
                                                        local xI=#hI/3;
                                                        if xI>0 then
                                                            O={};
                                                            local JI,uI=H,v;
                                                            for QI=1,xI,1 do
                                                                local xI=(QI-1)*3;
                                                                local SI,EI=hI[xI+1],hI[xI+3];
                                                                if SI==2 then
                                                                    JI=JI or{};
                                                                    local mI=JI[EI];
                                                                    if mI then
                                                                     else
                                                                        mI={[6]=EI,[4]=U};
                                                                        JI[EI]=mI;
                                                                    end;
                                                                    O[QI]=mI;
                                                                else
                                                                    if SI==0 then
                                                                        O[QI]=U[EI];
                                                                    else
                                                                        if SI==3 then
                                                                            O[QI]=W[EI];
                                                                        else
                                                                            if SI==1 then
                                                                                uI=uI or{};
                                                                                local SI=uI[EI];
                                                                                if SI then
                                                                                 else
                                                                                    SI={[6]=EI,[5]=hI[xI+2],[4]=U};
                                                                                    uI[EI]=SI;
                                                                                end;
                                                                                O[QI]=SI;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            H,v=JI,uI;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    hI=DI[-2];
                                                    DI[hI]=O;
                                                    local O=Z(e(DI,1,DI[-1]));
                                                    DI[hI]=nil;
                                                    U[z]=O;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=97 then
                                        if x>=100 then
                                            if x<101 then
                                                T[E[w]]=J[w];elseif x==102 then
                                                U[D[w]]=U[m[w]]/U[Q[w]];
                                            else
                                                U[D[w]]=U[Q[w]]==S[w];
                                            end;
                                        else
                                            if x<98 then
                                                w=U[m[w]];
                                            else
                                                if x~=99 then
                                                    U[Q[w]]=U[m[w]]-U[D[w]];
                                                else
                                                    U[D[w]]=U[m[w]]~=Q[w];
                                                end;
                                            end;
                                        end;
                                    else
                                        if x>=94 then
                                            if x>=95 then
                                                if x~=96 then
                                                    if H then
                                                        local O=Q[w];
                                                        local z=H[O];
                                                        if z then
                                                            z[4]=z;
                                                            z[5]=U[O];
                                                            z[6]=5;
                                                            H[O]=nil;
                                                        end;
                                                    end;
                                                else
                                                    U[Q[w]]=p(U[m[w]],D[w]);
                                                end;
                                            else
                                                local O,z,Z=Q[w],S[w],E[w];
                                                local DI,hI=I(z,4294967295),I(Z,4294967295);
                                                local z,xI,JI,uI=I(DI,65535),p(DI,16),I(hI,65535),p(hI,16);
                                                hI=I(z*JI+o(I(z*uI+xI*JI,65535),16),4294967295);
                                                uI=nil;
                                                repeat
                                                    Z=hI%4294967296;
                                                    if Z~=Z then
                                                        uI=0;
                                                        break;
                                                    end;
                                                    uI=Z-Z%1;
                                                until true;
                                                U[O]=uI;
                                            end;
                                        else
                                            if x==93 then
                                                U[D[w]]=W[Q[w]];
                                            else
                                                w=if U[m[w]]<=D[w]then w else Q[w];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if x<161 then
                                if x>=149 then
                                    if x<155 then
                                        if x>=152 then
                                            if x<153 then
                                                U[Q[w]]=U[m[w]]==U[D[w]];elseif x~=154 then
                                                U[D[w]][U[m[w]]]=Q[w];
                                            else
                                                local O,z,Z=Q[w],U[D[w]];
                                                repeat
                                                    local DI=z%4294967296;
                                                    if DI~=DI then
                                                        Z=0;
                                                        break;
                                                    end;
                                                    Z=DI-DI%1;
                                                until true;
                                                U[O]=Z;
                                            end;
                                        else
                                            if x>=150 then
                                                if x==151 then
                                                    U[m[w]]=l(U[D[w]],J[w]);
                                                else
                                                    b=y;
                                                    y,K={[5]=b,[6]=_,[9]=G,[8]=t,[7]=B},Q[w];
                                                    G,_=U[K+2]+0,U[K+1]+0;
                                                    B=U[K]-G;
                                                    w=D[w];
                                                end;
                                            else
                                                U[D[w]]=U[Q[w]]+m[w];
                                            end;
                                        end;
                                    else
                                        if x<158 then
                                            if x<156 then
                                                K,N=D[w],U[m[w]];
                                                U[K+1]=N;
                                                U[K]=N[J[w]];
                                            else
                                                if x==157 then
                                                    K,N,R=Q[w],D[w],m[w];
                                                    V=K+N;
                                                    U[K]=a(U[K](e(U,K+1,V)));
                                                else
                                                    U[D[w]]=game;
                                                end;
                                            end;
                                        else
                                            if x<159 then
                                                U[D[w]]=I(U[m[w]],U[Q[w]]);elseif x==160 then
                                                U[m[w]]=C(Q[w],U[D[w]]);
                                            else
                                                U[D[w]]=U[Q[w]]%m[w];
                                            end;
                                        end;
                                    end;
                                else
                                    if x<143 then
                                        if x>=140 then
                                            if x<141 then
                                                w=D[w];
                                            else
                                                if x==142 then
                                                    U[Q[w]](U[D[w]],S[w]);
                                                else
                                                    U[m[w]]=Q[w];
                                                end;
                                            end;
                                        else
                                            if x==139 then
                                                w=if U[D[w]]<m[w]then w else Q[w];
                                            else
                                                U[Q[w]]=U[m[w]]*D[w];
                                            end;
                                        end;
                                    else
                                        if x>=146 then
                                            if x<147 then
                                                w=if U[Q[w]]then D[w]else m[w];
                                            else
                                                if x~=148 then
                                                    U[D[w]][S[w]]=Q[w];
                                                else
                                                    local O,z,Z=m[w],U[Q[w]],D[w];
                                                    local DI,hI=I(z,4294967295),I(Z,4294967295);
                                                    local z,Z,xI,JI=I(DI,65535),p(DI,16),I(hI,65535),p(hI,16);
                                                    hI=I(z*xI+o(I(z*JI+Z*xI,65535),16),4294967295);
                                                    z=nil;
                                                    repeat
                                                        JI=hI%4294967296;
                                                        if JI~=JI then
                                                            z=0;
                                                            break;
                                                        end;
                                                        z=JI-JI%1;
                                                    until true;
                                                    U[O]=z;
                                                end;
                                            end;
                                        else
                                            if x>=144 then
                                                if x~=145 then
                                                    K,N,R=D[w],m[w],Q[w];
                                                    V,r,n=K+R-1,K+N,a(U[K](e(U,K+1,K+N)));
                                                    g(n,1,R,K,U);
                                                else
                                                    U[D[w]]=debug;
                                                end;
                                            else
                                                U[Q[w]]=U[m[w]](E[w]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if x<172 then
                                    if x>=166 then
                                        if x<169 then
                                            if x>=167 then
                                                if x==168 then
                                                    U[D[w]]=S[w];
                                                else
                                                    local O,z,Z=Q[w],m[w],E[w];
                                                    local DI,hI=I(z,4294967295),I(Z,4294967295);
                                                    local z,xI,JI,uI=I(DI,65535),p(DI,16),I(hI,65535),p(hI,16);
                                                    hI=I(z*JI+o(I(z*uI+xI*JI,65535),16),4294967295);
                                                    xI=nil;
                                                    repeat
                                                        Z=hI%4294967296;
                                                        if Z~=Z then
                                                            xI=0;
                                                            break;
                                                        end;
                                                        xI=Z-Z%1;
                                                    until true;
                                                    U[O]=xI;
                                                end;
                                            else
                                                U[Q[w]]=scratch;
                                            end;elseif x>=170 then
                                            if x==171 then
                                                U[D[w]](U[Q[w]],e(U[m[w]],1,U[m[w]].n));
                                            else
                                                U[D[w]]=Random;
                                            end;
                                        else
                                            local O,z,Z=Q[w],U[m[w]],E[w];
                                            local DI,hI=I(z,4294967295),I(Z,4294967295);
                                            local z,xI,JI,uI=I(DI,65535),p(DI,16),I(hI,65535),p(hI,16);
                                            DI=I(z*JI+o(I(z*uI+xI*JI,65535),16),4294967295);
                                            Z=nil;
                                            repeat
                                                z=DI%4294967296;
                                                if z~=z then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=z-z%1;
                                            until true;
                                            U[O]=Z;
                                        end;
                                    else
                                        if x<163 then
                                            if x~=162 then
                                                U[D[w]]=U[m[w]][J[w]];
                                            else
                                                if H then
                                                    for O in i,H,nil do
                                                        local z=H[O];
                                                        if z then
                                                            z[4]=z;
                                                            z[5]=U[O];
                                                            z[6]=5;
                                                            H[O]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if v then
                                                    for O,z in i,v,nil do
                                                        local Z=z[5];
                                                        if v then
                                                            z=v[O];
                                                            if z then
                                                                local DI=c(Z);
                                                                g(U,O,O+Z-1,1,DI);
                                                                z[4]=DI;
                                                                z[6]=1;
                                                                v[O]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            end;
                                        else
                                            if x>=164 then
                                                if x==165 then
                                                    U[Q[w]]=T[D[w]];
                                                else
                                                    U[D[w]]=U[Q[w]]<=U[m[w]];
                                                end;
                                            else
                                                U[Q[w]]=T[D[w]];
                                                U[Q[w+1]](U[D[w+1]],S[w+1]);
                                                U[Q[w+2]]=T[D[w+2]];
                                                w+=2;
                                            end;
                                        end;
                                    end;
                                else
                                    if x<178 then
                                        if x>=175 then
                                            if x>=176 then
                                                if x~=177 then
                                                    U[m[w]]=I(U[Q[w]],D[w]);
                                                else
                                                    U[m[w]]=D[w]-U[Q[w]];
                                                end;
                                            else
                                                U[D[w]](U[Q[w]]);
                                            end;
                                        else
                                            if x<173 then
                                                w=if U[m[w]]then Q[w]else D[w];
                                            else
                                                if x~=174 then
                                                    U[Q[w]]=l(U[D[w]],m[w]);
                                                else
                                                    local O,z,Z=Q[w],U[D[w]],U[m[w]];
                                                    local DI,hI=I(z,4294967295),I(Z,4294967295);
                                                    local xI,JI,uI,QI=I(DI,65535),p(DI,16),I(hI,65535),p(hI,16);
                                                    Z=I(xI*uI+o(I(xI*QI+JI*uI,65535),16),4294967295);
                                                    z=nil;
                                                    repeat
                                                        DI=Z%4294967296;
                                                        if DI~=DI then
                                                            z=0;
                                                            break;
                                                        end;
                                                        z=DI-DI%1;
                                                    until true;
                                                    U[O]=z;
                                                end;
                                            end;
                                        end;
                                    else
                                        if x>=181 then
                                            if x>=182 then
                                                if x==183 then
                                                    U[Q[w]]=U[m[w]][D[w]];
                                                    U[Q[w+1]]=U[m[w+1]][D[w+1]];
                                                    U[Q[w+2]]=U[m[w+2]][D[w+2]];
                                                    U[D[w+3]]=U[Q[w+3]]+U[m[w+3]];
                                                    U[D[w+4]]=U[Q[w+4]]<=m[w+4];
                                                    w+=4;
                                                else
                                                    U[D[w]]=Path2DControlPoint;
                                                end;
                                            else
                                                K,N,R=D[w],m[w],Q[w];
                                                V,r=U[K],K+N;
                                                n=U[r];
                                                g(U,K+1,r-1,R+1,V);
                                                g(n,1,n.n,R+N,V);
                                            end;
                                        else
                                            if x>=179 then
                                                if x~=180 then
                                                    K=W[D[w]];
                                                    K[4][K[6]]=U[Q[w]];
                                                else
                                                    U[m[w]][J[w]]=E[w];
                                                end;
                                            else
                                                U[D[w]][U[m[w]]]=J[w];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if x<46 then
                            if x<23 then
                                if x>=11 then
                                    if x>=17 then
                                        if x<20 then
                                            if x>=18 then
                                                if x~=19 then
                                                    K,N,R=m[w],D[w],Q[w];
                                                    V,r=K+R-1,K+N;
                                                    n=U[r];
                                                    k=n.n;
                                                    M=N+k-1;
                                                    n.n=M;
                                                    g(n,1,k,N,n);
                                                    g(U,K+1,r-1,1,n);
                                                    d=a(U[K](e(n,1,n.n)));
                                                    g(d,1,R,K,U);
                                                else
                                                    U[D[w]]=C(U[Q[w]],m[w]);
                                                end;
                                            else
                                                U[Q[w]]=not(U[D[w]]<=m[w]);
                                            end;
                                        else
                                            if x<21 then
                                                U[Q[w]]=U[m[w]]//U[D[w]];elseif x~=22 then
                                                U[D[w]][J[w]]=U[m[w]];
                                            else
                                                U[m[w]]=U[Q[w]]>=U[D[w]];
                                            end;
                                        end;
                                    else
                                        if x<14 then
                                            if x<12 then
                                                K,N,R,V=Q[w],l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w],m[w];
                                                r=K<16384 and 7 or(K<2097152 and 14 or 21);
                                                n,k=I(K,o(1,r)-1),p(K,r);
                                                m[w]=l(V,39,(I(p(N,7),127)));
                                                h[w]=l(k,124,(I(p(N,21),127)));
                                                Q[w]=l(n,19,(I(p(N,14),127)));
                                                D[w]=l(R,8,(I(N,127)));
                                                w=w-1;
                                            else
                                                if x==13 then
                                                    K=W[m[w]];
                                                    U[Q[w]]=K[4][K[6]];
                                                    U[m[w+1]](E[w+1],J[w+1]);
                                                    K=W[Q[w+2]];
                                                    K[4][K[6]]=S[w+2];
                                                    K=W[m[w+3]];
                                                    U[Q[w+3]]=K[4][K[6]];
                                                    w=w+3;
                                                else
                                                    U[D[w]]=U[m[w]](e(U[Q[w]],1,U[Q[w]].n));
                                                end;
                                            end;
                                        else
                                            if x<15 then
                                                U[m[w]]=X;elseif x~=16 then
                                                U[Q[w]]=U[m[w]]~=U[D[w]];
                                            else
                                                U[m[w]]=U[Q[w]]/D[w];
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=5 then
                                        if x<8 then
                                            if x<6 then
                                                if H then
                                                    for O in i,H,nil do
                                                        local z=H[O];
                                                        if z then
                                                            z[4]=z;
                                                            z[5]=U[O];
                                                            z[6]=5;
                                                            H[O]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if v then
                                                    for O,z in i,v,nil do
                                                        local Z=z[5];
                                                        if v then
                                                            z=v[O];
                                                            if z then
                                                                local DI,hI=O+Z,c(Z);
                                                                g(U,O,DI-1,1,hI);
                                                                z[4]=hI;
                                                                z[6]=1;
                                                                v[O]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return U[m[w]];elseif x==7 then
                                                K,N,R=Q[w],D[w],m[w];
                                                V=U[K];
                                                g(U,K+1,K+N,R+1,V);
                                            else
                                                if H then
                                                    local O=Q[w];
                                                    local z=H[O];
                                                    if z then
                                                        z[4]=z;
                                                        z[5]=U[O];
                                                        z[6]=5;
                                                        H[O]=nil;
                                                    end;
                                                    z=m[w];
                                                    O=H[z];
                                                    if O then
                                                        O[4]=O;
                                                        O[5]=U[z];
                                                        O[6]=5;
                                                        H[z]=nil;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if x>=9 then
                                                if x==10 then
                                                    U[m[w]]=utf8;
                                                else
                                                    U[m[w]]=U[Q[w]](U[D[w]]);
                                                end;
                                            else
                                                U[m[w]]=Q[w];
                                                U[Q[w+1]]=U[m[w+1]];
                                                w+=1;
                                            end;
                                        end;
                                    else
                                        if x<2 then
                                            if x==1 then
                                                U[Q[w]]=P(U[D[w]]);
                                            else
                                                U[D[w]](S[w]);
                                            end;
                                        else
                                            if x<3 then
                                                N,K=D[w],Q[w]+1;
                                                for O=1,m[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    D[K]=l(D[K],(I(p(N,0),127)));
                                                    m[K]=l(m[K],(I(p(N,7),127)));
                                                    Q[K]=l(Q[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=63;
                                            else
                                                if x~=4 then
                                                    K=D[w];
                                                    U[K],U[K+1]=m[w],U[Q[w]];
                                                else
                                                    b=y;
                                                    y,K,N={[5]=b,[6]=_,[9]=G,[8]=t,[7]=B},Q[w],F(A);
                                                    N(T,U[K],U[K+1],U[K+2]);
                                                    t=D[w];
                                                    w,B=m[w],N;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if x>=34 then
                                    if x<40 then
                                        if x<37 then
                                            if x>=35 then
                                                if x~=36 then
                                                    U[m[w]]={};
                                                else
                                                    K=W[m[w]];
                                                    U[Q[w]]=K[4][K[6]];
                                                end;
                                            else
                                                U[m[w]]=U[D[w]]+J[w];
                                            end;
                                        else
                                            if x>=38 then
                                                if x~=39 then
                                                    U[m[w]]=math;
                                                else
                                                    w=if U[Q[w]]<U[m[w]]then w else D[w];
                                                end;
                                            else
                                                U[D[w]]=workspace;
                                            end;
                                        end;
                                    else
                                        if x>=43 then
                                            if x>=44 then
                                                if x~=45 then
                                                    U[Q[w]]=TI;
                                                else
                                                    U[m[w]]=o(U[D[w]],Q[w]);
                                                end;
                                            else
                                                U[D[w]]=Vector3;
                                            end;
                                        else
                                            if x>=41 then
                                                if x~=42 then
                                                    TI=U[m[w]];
                                                else
                                                    K=Q[w];
                                                    U[K],U[K+1]=U[D[w]],S[w];
                                                end;
                                            else
                                                U[D[w]](e(U[m[w]],1,U[m[w]].n));
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=28 then
                                        if x>=31 then
                                            if x<32 then
                                                w=if m[w]<=U[D[w]]then w else Q[w];
                                            else
                                                if x~=33 then
                                                    K=W[m[w]];
                                                    U[D[w]]=K[4][K[6]][U[Q[w]]];
                                                else
                                                    U[D[w]]=l(S[w],U[Q[w]]);
                                                end;
                                            end;
                                        else
                                            if x<29 then
                                                U[D[w]]=Instance;
                                            else
                                                if x==30 then
                                                    K=D[w];
                                                    local b,O=B();
                                                    if b then
                                                        U[K]=O;
                                                        w=Q[w];
                                                    else
                                                        w=m[w];
                                                    end;
                                                    N,R=b,O;
                                                else
                                                    w=if U[D[w]]~=m[w]then Q[w]else w;
                                                end;
                                            end;
                                        end;
                                    else
                                        if x<25 then
                                            if x~=24 then
                                                U[Q[w]]=U[D[w]]//m[w];
                                            else
                                                U[D[w]]=S[w]+J[w];
                                            end;elseif x>=26 then
                                            if x~=27 then
                                                U[Q[w]](U[m[w]],U[D[w]]);
                                            else
                                                U[m[w]]=D[w]*U[Q[w]];
                                            end;
                                        else
                                            U[D[w]]=identifyexecutor;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if x>=69 then
                                if x<80 then
                                    if x<74 then
                                        if x>=71 then
                                            if x>=72 then
                                                if x~=73 then
                                                    U[D[w]]=C(U[Q[w]],U[m[w]]);
                                                else
                                                    U[D[w]]();
                                                end;
                                            else
                                                U[Q[w]]=l(E[w],S[w]);
                                            end;
                                        else
                                            if x~=70 then
                                                B,_,G,t=y[7],y[6],y[9],y[8];
                                                y=y[5];
                                            else
                                                local b,O,z=D[w],S[w],U[Q[w]];
                                                local Z,F=I(O,4294967295),I(z,4294967295);
                                                local O,A,P,DI=I(Z,65535),p(Z,16),I(F,65535),p(F,16);
                                                z=I(O*P+o(I(O*DI+A*P,65535),16),4294967295);
                                                F=nil;
                                                repeat
                                                    P=z%4294967296;
                                                    if P~=P then
                                                        F=0;
                                                        break;
                                                    end;
                                                    F=P-P%1;
                                                until true;
                                                U[b]=F;
                                            end;
                                        end;
                                    else
                                        if x>=77 then
                                            if x>=78 then
                                                if x==79 then
                                                    K=W[Q[w]];
                                                    K[4][K[6]]=S[w];
                                                else
                                                    U[m[w]]=task;
                                                end;
                                            else
                                                U[Q[w]]=U[m[w]];
                                            end;
                                        else
                                            if x<75 then
                                                K=Q[w];
                                                U[K],U[K+1]=E[w],S[w];
                                            else
                                                if x~=76 then
                                                    K=Q[w];
                                                    U[K],U[K+1]=S[w],D[w];
                                                else
                                                    U[m[w]][D[w]]=U[Q[w]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if x>=86 then
                                        if x<89 then
                                            if x<87 then
                                                U[D[w]]=#U[Q[w]];elseif x~=88 then
                                                U[Q[w]][U[m[w]]]=U[D[w]];
                                            else
                                                U[D[w]]=I(U[Q[w]],S[w]);
                                            end;
                                        else
                                            if x>=90 then
                                                if x~=91 then
                                                    local b,O,z=D[w],m[w],U[Q[w]];
                                                    local Z,F=I(O,4294967295),I(z,4294967295);
                                                    local O,z,A,P=I(Z,65535),p(Z,16),I(F,65535),p(F,16);
                                                    Z=I(O*A+o(I(O*P+z*A,65535),16),4294967295);
                                                    z=nil;
                                                    repeat
                                                        O=Z%4294967296;
                                                        if O~=O then
                                                            z=0;
                                                            break;
                                                        end;
                                                        z=O-O%1;
                                                    until true;
                                                    U[b]=z;
                                                else
                                                    K,N,R,V=l(X,I(p(X,14),262143),(I(p(X,28),15))),Q[w],m[w],D[w];
                                                    r=R<2097152 and 7 or 14;
                                                    n,k=p(R,r),I(R,o(1,r)-1);
                                                    Q[w]=l(N,91,(I(p(K,14),127)));
                                                    h[w]=l(n,33,(I(p(K,21),127)));
                                                    D[w]=l(V,86,(I(K,127)));
                                                    m[w]=l(k,77,(I(p(K,7),127)));
                                                    w=w-1;
                                                end;
                                            else
                                                K=W[Q[w]];
                                                K[4][K[6]][U[D[w]]]=U[m[w]];
                                            end;
                                        end;
                                    else
                                        if x>=83 then
                                            if x>=84 then
                                                if x~=85 then
                                                    U[Q[w]]=E[w]+U[m[w]];
                                                else
                                                    U[m[w]]=T[J[w]];
                                                end;
                                            else
                                                U[D[w]]=U[Q[w]]<=m[w];
                                            end;
                                        else
                                            if x<81 then
                                                U[m[w]]=U[Q[w]]-E[w];
                                            else
                                                if x~=82 then
                                                    K,N,R=Q[w],m[w],D[w];
                                                    V=K+N;
                                                    r=U[V];
                                                    n=r.n;
                                                    k=N+n-1;
                                                    r.n=k;
                                                    g(r,1,n,N,r);
                                                    g(U,K+1,V-1,1,r);
                                                    U[K]=a(U[K](e(r,1,r.n)));
                                                else
                                                    U[D[w]]=U[m[w]]();
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if x<57 then
                                    if x>=51 then
                                        if x<54 then
                                            if x<52 then
                                                U[D[w]]=U[m[w]]<Q[w];
                                            else
                                                if x~=53 then
                                                    w=if m[w]<U[Q[w]]then w else D[w];
                                                else
                                                    K=m[w];
                                                    U[K],U[K+1]=Q[w],D[w];
                                                end;
                                            end;
                                        else
                                            local b=w;
                                            if x>=55 then
                                                if x~=56 then
                                                    f=D[b];
                                                    w=m[b]+1;
                                                    break;
                                                else
                                                    U[m[b]]=U[Q[b]]%E[b];
                                                end;
                                            else
                                                N,K=(l(m[b],(I(l(X,(I(p(X,29),7))),536870911)))),D[b]+1;
                                                for O=1,Q[b],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    D[K]=l(D[K],(I(p(N,0),127)));
                                                    m[K]=l(m[K],(I(p(N,7),127)));
                                                    Q[K]=l(Q[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[b]=63;
                                            end;
                                            w=b;
                                        end;
                                    else
                                        if x<48 then
                                            if x~=47 then
                                                K=m[w];
                                                U[K],U[K+1]=U[D[w]],Q[w];
                                            else
                                                U[Q[w]]=loadstring;
                                            end;
                                        else
                                            if x<49 then
                                                U[Q[w]]=Enum;
                                            else
                                                if x==50 then
                                                    X=U[D[w]];
                                                else
                                                    U[D[w]]=l(U[m[w]],U[Q[w]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if x<63 then
                                        if x<60 then
                                            if x>=58 then
                                                if x~=59 then
                                                    U[Q[w]]=CFrame;
                                                else
                                                    N,K=(l(m[w],(I(l(TI,(I(p(TI,29),7))),536870911)))),D[w]+1;
                                                    for b=1,Q[w],1 do
                                                        N=I(l(N,(o(N,13))),536870911);
                                                        N=l(N,(p(N,13)));
                                                        N=I(l(N,(o(N,14))),536870911);
                                                        D[K]=l(D[K],(I(p(N,0),127)));
                                                        m[K]=l(m[K],(I(p(N,7),127)));
                                                        Q[K]=l(Q[K],(I(p(N,14),127)));
                                                        h[K]=l(h[K],(I(p(N,21),127)));
                                                        K=K+1;
                                                    end;
                                                    h[w]=63;
                                                end;
                                            else
                                                K=W[D[w]];
                                                U[m[w]]=K[4][K[6]][J[w]];
                                            end;
                                        else
                                            if x>=61 then
                                                if x~=62 then
                                                    U[Q[w]]=U[m[w]]*E[w];
                                                else
                                                    K=Q[w];
                                                    N,R,V=U[K],U[K+1],U[K+2];
                                                    U[K]=N(R,V);
                                                end;
                                            else
                                                U[m[w]]=rawequal;
                                            end;
                                        end;
                                    else
                                        if x<66 then
                                            if x>=64 then
                                                if x~=65 then
                                                    U[Q[w]]=not U[m[w]];
                                                else
                                                    U[m[w]](E[w],J[w]);
                                                    U[m[w+1]]=Q[w+1];
                                                    U[D[w+2]]();
                                                    U[m[w+3]]=Q[w+3];
                                                    w+=3;
                                                end;
                                            else
                                            end;
                                        else
                                            if x<67 then
                                                U[D[w]]=U[m[w]]%U[Q[w]];elseif x~=68 then
                                                U[m[w]]=rawlen;
                                            else
                                                U[D[w]]=U[Q[w]]+U[m[w]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    w=w+1;
                end;
            else
            end;
            if f==107 then
                while true do
                    s=h[w];
                    if s<37 then
                        if s<18 then
                            if s>=9 then
                                if s<13 then
                                    if s>=11 then
                                        if s==12 then
                                            local x,b,O=Q[w],S[w],U[D[w]];
                                            M,d=I(b,4294967295),I(O,4294967295);
                                            local O,z,Z,F=I(M,65535),p(M,16),I(d,65535),p(d,16);
                                            b=I(O*Z+o(I(O*F+z*Z,65535),16),4294967295);
                                            F=nil;
                                            repeat
                                                z=b%4294967296;
                                                if z~=z then
                                                    F=0;
                                                    break;
                                                end;
                                                F=z-z%1;
                                            until true;
                                            U[x]=F;
                                        else
                                            K=W[D[w]];
                                            U[m[w]]=K[4][K[6]][U[Q[w]]];
                                        end;
                                    else
                                        if s==10 then
                                            T[m[w]]=U[D[w]];
                                        else
                                            U[m[w]]=l(U[D[w]],J[w]);
                                        end;
                                    end;
                                else
                                    if s<15 then
                                        if s~=14 then
                                            U[D[w]]=I(U[m[w]],Q[w]);
                                        else
                                            T[J[w]]=U[m[w]];
                                        end;
                                    else
                                        if s<16 then
                                            w=if U[D[w]]then m[w]else Q[w];
                                        else
                                            if s==17 then
                                                U[m[w]]=U[D[w]](U[Q[w]]);
                                            else
                                                U[D[w]]=U[Q[w]][U[m[w]]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s<4 then
                                    if s<2 then
                                        if s~=1 then
                                            local x,b,M=D[w],m[w],u[5];
                                            local d=l(M[x],221202151);
                                            M[x]=d;
                                            M,x=u[4],d+1;
                                            d=q(M,x);
                                            local u,O;
                                            if d<128 then
                                                u,O=d,x+1;
                                            else
                                                local z=q(M,x+1);
                                                if z<128 then
                                                    u,O=(d-128)*128+z,x+2;
                                                else
                                                    local Z=q(M,x+2);
                                                    if Z<128 then
                                                        u,O=(d-128)*128+(z-128)*16384+Z,x+3;
                                                    else
                                                        local F=q(M,x+3);
                                                        u,O=(d-128)*16384+(z-128)*2097152+(Z-128)+F%128*128+(F-F%128)*2097152,x+4;
                                                    end;
                                                end;
                                            end;
                                            x,d=b*16843009,O+u;
                                            local z=d-u%4;
                                            for u=O,z-1,4 do
                                                j(M,u,(l(Y(M,u),x)));
                                            end;
                                            for x=z,d-1,1 do
                                                L(M,x,(l(q(M,x),b)));
                                            end;
                                            D[w]=176;
                                            m[w]=202;
                                            Q[w]=26;
                                            h[w]=70;
                                        else
                                            U[m[w]]=U[D[w]]%Q[w];
                                        end;
                                    else
                                        if s==3 then
                                            U[Q[w]]=U[m[w]]<D[w];
                                        else
                                            K,N,R=m[w],D[w],Q[w];
                                            V,r,n=K+R-1,K+N,a(U[K](e(U,K+1,K+N)));
                                            g(n,1,R,K,U);
                                        end;
                                    end;
                                else
                                    if s<6 then
                                        if s==5 then
                                            K=W[D[w]];
                                            K[4][K[6]]=J[w];
                                        else
                                            K=m[w];
                                            U[K],U[K+1]=U[D[w]],U[Q[w]];
                                        end;
                                    else
                                        if s<7 then
                                            K=W[D[w]];
                                            K[4][K[6]]=U[m[w]];
                                        else
                                            if s==8 then
                                                U[m[w]][E[w]]=U[Q[w]];
                                            else
                                                U[m[w]]=Q[w]*U[D[w]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s<27 then
                                if s<22 then
                                    if s<20 then
                                        if s==19 then
                                            w=if U[m[w]]then Q[w]else D[w];
                                        else
                                            U[Q[w]]=U[m[w]]==D[w];
                                        end;
                                    else
                                        if s==21 then
                                            U[Q[w]]=U[m[w]]-E[w];
                                        else
                                            U[D[w]]=U[Q[w]]-m[w];
                                        end;
                                    end;
                                else
                                    if s>=24 then
                                        if s>=25 then
                                            if s==26 then
                                                U[m[w]]=T[E[w]];
                                            else
                                                K=D[w];
                                                N,R,V,r=U[K],U[K+1],U[K+2],U[K+3];
                                                U[K]=N(R,V,r);
                                            end;
                                        else
                                            U[Q[w]]=U[m[w]]*D[w];
                                        end;
                                    else
                                        if s==23 then
                                            U[D[w]]=o(U[Q[w]],m[w]);
                                        else
                                            U[m[w]]=TI;
                                        end;
                                    end;
                                end;
                            else
                                if s<32 then
                                    if s<29 then
                                        if s~=28 then
                                            N,K=(l(D[w],(I(l(X,(I(p(X,29),7))),536870911)))),Q[w]+1;
                                            for x=1,m[w],1 do
                                                N=I(l(N,(o(N,13))),536870911);
                                                N=l(N,(p(N,13)));
                                                N=I(l(N,(o(N,14))),536870911);
                                                Q[K]=l(Q[K],(I(p(N,0),127)));
                                                D[K]=l(D[K],(I(p(N,7),127)));
                                                m[K]=l(m[K],(I(p(N,14),127)));
                                                h[K]=l(h[K],(I(p(N,21),127)));
                                                K=K+1;
                                            end;
                                            h[w]=70;
                                        else
                                            U[Q[w]]=I(U[m[w]],E[w]);
                                        end;
                                    else
                                        if s<30 then
                                            if H then
                                                for x in i,H,nil do
                                                    local u=H[x];
                                                    if u then
                                                        u[4]=u;
                                                        u[5]=U[x];
                                                        u[6]=5;
                                                        H[x]=nil;
                                                    end;
                                                end;
                                            end;
                                            if v then
                                                for x,u in i,v,nil do
                                                    local b=u[5];
                                                    if v then
                                                        u=v[x];
                                                        if u then
                                                            local M=c(b);
                                                            g(U,x,x+b-1,1,M);
                                                            u[4]=M;
                                                            u[6]=1;
                                                            v[x]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return E[w];elseif s==31 then
                                            X=U[Q[w]];
                                        else
                                            U[Q[w]]=U[m[w]]*U[D[w]];
                                        end;
                                    end;
                                else
                                    if s<34 then
                                        if s~=33 then
                                            U[m[w]]=I(U[Q[w]],U[D[w]]);
                                        else
                                            U[Q[w]]=U[D[w]];
                                        end;
                                    else
                                        if s<35 then
                                            w=if U[m[w]]~=Q[w]then D[w]else w;
                                        else
                                            if s==36 then
                                                if H then
                                                    for x in i,H,nil do
                                                        local u=H[x];
                                                        if u then
                                                            u[4]=u;
                                                            u[5]=U[x];
                                                            u[6]=5;
                                                            H[x]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if v then
                                                    for x,u in i,v,nil do
                                                        local b=u[5];
                                                        if v then
                                                            u=v[x];
                                                            if u then
                                                                local M=c(b);
                                                                g(U,x,x+b-1,1,M);
                                                                u[4]=M;
                                                                u[6]=1;
                                                                v[x]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return U[Q[w]];
                                            else
                                                w=if U[D[w]]<Q[w]then w else m[w];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if s<56 then
                            if s<46 then
                                if s>=41 then
                                    if s>=43 then
                                        if s<44 then
                                            U[Q[w]]=U[D[w]]+m[w];elseif s==45 then
                                            U[D[w]]=X;
                                        else
                                            U[D[w]]=Q[w]+U[m[w]];
                                        end;elseif s==42 then
                                        U[Q[w]]=T;
                                    else
                                        U[Q[w]][m[w]]=U[D[w]];
                                    end;
                                else
                                    if s>=39 then
                                        if s~=40 then
                                            if H then
                                                for x in i,H,nil do
                                                    local u=H[x];
                                                    if u then
                                                        u[4]=u;
                                                        u[5]=U[x];
                                                        u[6]=5;
                                                        H[x]=nil;
                                                    end;
                                                end;
                                            end;
                                            if v then
                                                for x,u in i,v,nil do
                                                    local b=u[5];
                                                    if v then
                                                        u=v[x];
                                                        if u then
                                                            local M=c(b);
                                                            g(U,x,x+b-1,1,M);
                                                            u[4]=M;
                                                            u[6]=1;
                                                            v[x]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return U[D[w]](e(U[Q[w]],1,U[Q[w]].n));
                                        else
                                            y,K={[5]=y,[6]=_,[9]=G,[8]=t,[7]=B},m[w];
                                            G,_=U[K+2]+0,U[K+1]+0;
                                            B,w=U[K]-G,Q[w];
                                        end;
                                    else
                                        if s~=38 then
                                            w=D[w];
                                        else
                                            K=D[w];
                                            N,R,V=U[K],U[K+1],U[K+2];
                                            U[K]=N(R,V);
                                        end;
                                    end;
                                end;
                            else
                                if s<51 then
                                    if s<48 then
                                        if s==47 then
                                            U[m[w]]=T[D[w]];
                                        else
                                            TI=U[D[w]];
                                        end;
                                    else
                                        if s<49 then
                                            B+=G;
                                            K=if G<=0 then B>=_ else B<=_;
                                            if K then
                                                U[D[w]]=B;
                                                w=m[w];
                                            else
                                                w=Q[w];
                                            end;
                                        else
                                            if s~=50 then
                                                local T,x,u=D[w],U[Q[w]],U[m[w]];
                                                local b,M=I(x,4294967295),I(u,4294967295);
                                                local d,O,z,q=I(b,65535),p(b,16),I(M,65535),p(M,16);
                                                x=I(d*z+o(I(d*q+O*z,65535),16),4294967295);
                                                u=nil;
                                                repeat
                                                    M=x%4294967296;
                                                    if M~=M then
                                                        u=0;
                                                        break;
                                                    end;
                                                    u=M-M%1;
                                                until true;
                                                U[T]=u;
                                            else
                                                U[D[w]]=l(U[Q[w]],U[m[w]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if s<53 then
                                        if s~=52 then
                                            N,K=Q[w],D[w]+1;
                                            for T=1,m[w],1 do
                                                N=I(l(N,(o(N,13))),536870911);
                                                N=l(N,(p(N,13)));
                                                N=I(l(N,(o(N,14))),536870911);
                                                Q[K]=l(Q[K],(I(p(N,0),127)));
                                                D[K]=l(D[K],(I(p(N,7),127)));
                                                m[K]=l(m[K],(I(p(N,14),127)));
                                                h[K]=l(h[K],(I(p(N,21),127)));
                                                K=K+1;
                                            end;
                                            h[w]=70;
                                        else
                                            U[m[w]]=U[D[w]]~=Q[w];
                                        end;
                                    else
                                        if s<54 then
                                            local T,x,u=m[w],U[Q[w]];
                                            repeat
                                                local b=x%4294967296;
                                                if b~=b then
                                                    u=0;
                                                    break;
                                                end;
                                                u=b-b%1;
                                            until true;
                                            U[T]=u;
                                        else
                                            if s==55 then
                                                K,N,R,V=m[w],l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w],Q[w];
                                                r=R<2097152 and 7 or 14;
                                                n,k=p(R,r),I(R,o(1,r)-1);
                                                h[w]=l(n,122,(I(p(N,21),127)));
                                                m[w]=l(K,92,(I(p(N,14),127)));
                                                D[w]=l(k,38,(I(p(N,7),127)));
                                                Q[w]=l(V,0,(I(N,127)));
                                                w=w-1;
                                            else
                                                U[Q[w]]=U[D[w]]//U[m[w]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s>=65 then
                                if s<70 then
                                    if s>=67 then
                                        if s<68 then
                                            U[m[w]][U[Q[w]]]=U[D[w]];
                                        else
                                            if s~=69 then
                                                K,N,R,V=Q[w],m[w],l(X,I(p(X,14),262143),(I(p(X,28),15))),D[w];
                                                r=K<16384 and 7 or(K<2097152 and 14 or 21);
                                                n,k=p(K,r),I(K,o(1,r)-1);
                                                Q[w]=l(k,24,(I(R,127)));
                                                m[w]=l(N,122,(I(p(R,14),127)));
                                                h[w]=l(n,83,(I(p(R,21),127)));
                                                D[w]=l(V,98,(I(p(R,7),127)));
                                                w=w-1;
                                            else
                                                w=U[D[w]];
                                            end;
                                        end;
                                    else
                                        if s~=66 then
                                            U[m[w]]=C(U[D[w]],U[Q[w]]);
                                        else
                                            U[m[w]]=U[Q[w]]+E[w];
                                        end;
                                    end;
                                else
                                    if s>=72 then
                                        if s<73 then
                                            K=W[D[w]];
                                            U[Q[w]]=K[4][K[6]];
                                        else
                                            if s==74 then
                                                U[m[w]]=U[D[w]]+U[Q[w]];
                                            else
                                                U[D[w]]=Q[w];
                                            end;
                                        end;
                                    else
                                        if s==71 then
                                            U[m[w]]=U[Q[w]]-U[D[w]];
                                        end;
                                    end;
                                end;
                            else
                                if s<60 then
                                    if s<58 then
                                        if s==57 then
                                            if H then
                                                for T in i,H,nil do
                                                    local x=H[T];
                                                    if x then
                                                        x[4]=x;
                                                        x[5]=U[T];
                                                        x[6]=5;
                                                        H[T]=nil;
                                                    end;
                                                end;
                                            end;
                                            if v then
                                                for T,x in i,v,nil do
                                                    local u=x[5];
                                                    if v then
                                                        x=v[T];
                                                        if x then
                                                            local E=c(u);
                                                            g(U,T,T+u-1,1,E);
                                                            x[4]=E;
                                                            x[6]=1;
                                                            v[T]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return U[m[w]],U[D[w]];
                                        else
                                            U[D[w]]();
                                        end;elseif s==59 then
                                        U[Q[w]]=p(U[m[w]],D[w]);
                                    else
                                        if H then
                                            for T in i,H,nil do
                                                local x=H[T];
                                                if x then
                                                    x[4]=x;
                                                    x[5]=U[T];
                                                    x[6]=5;
                                                    H[T]=nil;
                                                end;
                                            end;
                                        end;
                                        if v then
                                            for T,x in i,v,nil do
                                                local u=x[5];
                                                if v then
                                                    x=v[T];
                                                    if x then
                                                        local E,b=T+u-1,c(u);
                                                        g(U,T,E,1,b);
                                                        x[4]=b;
                                                        x[6]=1;
                                                        v[T]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    end;
                                else
                                    if s>=62 then
                                        if s>=63 then
                                            if s~=64 then
                                                w=if m[w]<U[Q[w]]then w else D[w];
                                            else
                                                N,K=(l(D[w],(I(l(TI,(I(p(TI,29),7))),536870911)))),Q[w]+1;
                                                for T=1,m[w],1 do
                                                    N=I(l(N,(o(N,13))),536870911);
                                                    N=l(N,(p(N,13)));
                                                    N=I(l(N,(o(N,14))),536870911);
                                                    Q[K]=l(Q[K],(I(p(N,0),127)));
                                                    D[K]=l(D[K],(I(p(N,7),127)));
                                                    m[K]=l(m[K],(I(p(N,14),127)));
                                                    h[K]=l(h[K],(I(p(N,21),127)));
                                                    K=K+1;
                                                end;
                                                h[w]=70;
                                            end;
                                        else
                                            U[D[w]](J[w],S[w]);
                                        end;
                                    else
                                        if s==61 then
                                            B,_,G,t=y[7],y[6],y[9],y[8];
                                            y=y[5];
                                        else
                                            U[D[w]]=l(U[m[w]],Q[w]);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    w=w+1;
                end;
            end;
        end;
    end;
end,[124]=function(T,T,T,T)
    return function(T,T,T)
        local D=T[1];
        local h=T[2];
        local x=T[3];
        return function()
            local T=1;
            while true do
                if T<=0 then
                    return;
                else
                    D[4][D[6]]=true;
                    h[4][h[6]]=h[4][h[6]]-h[4][h[6]]%2+1;
                    x[4][x[6]]=(922917*x[4][x[6]]+83573231)%268435456;
                    x[4][x[6]],T=(759229*x[4][x[6]]+139273029)%268435456,0;
                end;
            end;
        end;
    end;
end,[14]=function(T,T,T,T)
    return function(T,D,D)
        local D=T[1];
        local h=T[2];
        return function()
            local T=1;
            while true do
                if T<=0 then
                    return;
                else
                    D[4][D[6]]=D[4][D[6]]-D[4][D[6]]%2+1;
                    h[4][h[6]]=(159583*h[4][h[6]]+6727305)%268435456;
                    h[4][h[6]],T=(537811*h[4][h[6]]+85580667)%268435456,0;
                end;
            end;
        end;
    end;
end,[121]=bit32.rrotate,EQ=function(T,T,D,h,x,J)
    if D<=196 then
        if D<=195 then
            return 2,149<J and 39 or 26,x,h;
        else
            local J=T+(h-128)*128;
            return 2,165,x+2,J;
        end;elseif D<=197 then
        return 2,165,1+x,h;
    else
        return 1;
    end;
end,[6]=buffer.writei8,[15]=Vector2.new,z=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if S<=123 then
        if S<=122 then
            local n=h+128*(x-128);
            return 101,J+2,Q,u,w,b,n;
        else
            local h=T[0](D,J+1);
            return h>=128 and 65 or 73,J,Q,u,h,b,x;
        end;elseif S<=124 then
        local T,D,h=m[1],m[2],m[4];
        local n,v=T+D,D<=0;
        D,T=n>=h,n<=h;
        h=v and D or not v and T;
        m[1]=n;
        if h then
            return 117,J,Q,n,w,b,x;
        else
            return 138,J,Q,u,w,b,x;
        end;elseif S<=125 then
        local T=E+(Q-128)*128;
        return 20,J+2,T,u,w,b,x;
    else
        local T=R+(b-128)*128;
        return 41,2+J,Q,u,w,T,x;
    end;
end,[47]=string.format,HQ=function(T,D,h,x,J,u,Q,S)
    if h<=5 then
        if h<=4 then
            local E=T[0](Q,x);
            return E>=128 and 31 or 11,x,E,u;
        else
            return 22,x+1,J,u;
        end;elseif h<=6 then
        local E=T[0](Q,x+1);
        return E>=128 and 12 or 23,x,J,E;elseif h<=7 then
        local h=(Q*S+x)%256;
        local E=(x+Q*h)%256;
        local m=(x+E*Q)%256;
        local b,w,R,n=(m*Q+x)%256,T.jQ,256*E,m*65536;
        w[S]=h+16777216*b+(n+R);
        T.bQ[S]=b;
        return 9,x,J,u;
    else
        local T=(J-128)*128;
        local h=D+16384*(u-128)+T;
        return 27,x+3,h,u;
    end;
end,QQ=function(T,D,h,x)
    local J,u,Q,S,E,m,b,w,R,n,v,B=T:o();
    local G,_,M,k,K,N,d,V,t,r,H,y,s,U=u,Q,D,h,x,S,E,m,b,w,R,n,v,B;
    while J do
        if G<=15 then
            if G<=7 then
                if G<=3 then
                    G,K,t,r=T:L(H,r,y,G,t,K);
                else
                    G,K,V,r=T:VZ(H,d,V,N,K,r,G,_,t);
                end;elseif G<=11 then
                G,k,K,V,t,y=T:WZ(k,N,r,K,y,H,t,G,V,d);
            else
                G,_,k,d,V,t,r,H,y,s,U=T:kZ(r,s,d,V,H,G,y,k,U,K,_,t);
            end;elseif G<=23 then
            if G<=19 then
                G,K,d,V=T:YZ(N,K,G,V,t,r,d);
            else
                G,_,M,k,K,V=T:wZ(M,t,_,V,K,H,k,s,r,G);
            end;elseif G<=27 then
            m,w,u,E,R=T:sZ(k,r,t,G,K,y,d,H,U,N);
            if m==1 then
                G,k,K,t=w,u,E,R;elseif m==2 then
                return M,k;
            end;
        else
            G,N,d,V,t=T:lZ(N,t,d,V,H,G,M,k,K);
        end;
    end;
end,GZ=function(T,D,h,x,J,u,Q)
    if Q<=130 then
        local S=D+(h-128)*128;
        return 142,x+2,S,D;elseif Q<=131 then
        return 101,x,h,1+D;
    else
        local Q=T[0](u,x+3);
        local T,u,S,E=(h-128)*16384,2097152*(D-128),J-128,128*(Q%128);
        local h=2097152*(Q-Q%128)+(E+(S+T)+u);
        return 152,4+x,h,D;
    end;
end,[117]=table.create,hQ=function(T,...)
    local D,h,x,J,u,Q,S,E,m,b,w=T:MQ();
    local R,n,v,B,G,_,M,k,K,N,d=h,x,T[9](...),J,u,Q,S,E,m,b,w;
    while D do
        if R<=17 then
            if R<=8 then
                if R<=3 then
                    h,u,Q,w,E=T:eQ(R,_,B,G,k,K,M);
                    if h==1 then
                        R,B,G,M=u,Q,w,E;elseif h==2 then
                        return B;
                    end;
                else
                    R,G,K,N=T:HQ(d,R,G,K,N,B,_);
                end;elseif R<=12 then
                R,G,_,K,d=T:OQ(R,d,B,n,G,K,_);elseif R<=14 then
                R,G,M,K=T:RQ(d,M,K,N,R,G,k);
            else
                R,G,k,K,d=T:xQ(B,k,R,N,K,d,G);
            end;elseif R<=26 then
            if R<=21 then
                S=T[9](T:iQ(R,n,B,k,M,G,K,_,T:UQ(v)));
                local D,h,x,J,u,Q,E=T:UQ(S);
                R,n,B,G,_,M,K=D,h,x,J,u,Q,E;
            else
                b=R<=23;
                local D,h,x,J,u,Q=T:PQ(b,G,k,R,N,_,n,M,K,B);
                R,n,G,M,k,K=D,h,x,J,u,Q;
            end;elseif R<=31 then
            R,n,B,G,M,N=T:_Q(N,k,G,n,R,K,B,M);elseif R<=33 then
            R,G,M=T:DQ(M,G,R,k,K,B);
        else
            R,G,k,K=T:qQ(N,K,B,k,R,d,G);
        end;
    end;
end,S=function(T,D,h,x,J,u,Q,S,E,m,b)
    if J<=66 then
        if J<=65 then
            local w=T[0](E,D+2);
            return w<128 and 118 or 14,D,m,Q,w,S,u;
        else
            local w=T[0](E,1+D);
            return 128>w and 130 or 108,D,m,w,h,S,u;
        end;elseif J<=67 then
        local w=128*(u-128)+b;
        return 116,D+2,m,Q,h,S,w;elseif J<=68 then
        local J=T[0](E,x+2);
        return J>=128 and 25 or 16,D,J,Q,h,S,u;
    else
        local T=b+(128*(S-128)+16384*(u-128));
        return 150,3+D,m,Q,h,T,u;
    end;
end,[79]=table.move,[126]=bit32.countrz,[54]=buffer.readi32,tZ=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if b<=61 then
        local R,n,v=m[3],m[1],m[4];
        local B,G=R+n,n<=0;
        n,R=B>=v,B<=v;
        v=G and n or not G and R;
        m[3]=B;
        if v then
            return 88,x,E,w,u,B;
        else
            return 114,x,E,w,u,Q;
        end;elseif b<=62 then
        local m=T[0](h,x+3);
        local T,h,b,R,n=16384*(E-128),2097152*(S-128),D-128,128*(m%128),m%128;
        local D=2097152*(m-n);
        m=h+T+(D+R+b);
        return 165,4+x,m,w,u,Q;
    else
        local T=128*(u-128)+J;
        return 161,x,E,w+2,T,Q;
    end;
end,EZ=function(T,D,h,x,J,u,Q,S)
    if S<=9 then
        return 198,D[4],u,h,Q;elseif S<=10 then
        local S=T[0](x,u+1);
        return S>=128 and 12 or 160,D,J,S,Q;
    else
        local T,x,u=D[3],D[4],D[5];
        local S,E=T+x,x<=0;
        x,T=S>=u,S<=u;
        u=E and x or not E and T;
        D[3]=S;
        if u then
            return 180,D,J,h,S;
        else
            return 20,D,J,h,Q;
        end;
    end;
end,[110]=coroutine.yield,aZ=function(T,D,h,x,J,u,Q,S,E)
    if J<=67 then
        local m=1+h;
        return 153,S,u;elseif J<=68 then
        local h=T[0](D,E+1);
        return h>=128 and 174 or 179,S,h;
    else
        local D=T[0](x,Q+2);
        return D>=128 and 62 or 166,D,u;
    end;
end,[35]=ipairs,f=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=106 then
        local Q,b,w=T[117](x),T[117](x),1+0;
        local R=1-w;
        return 133,{x+0,m,nil,w,R},S,Q,b,E;
    else
        local Q=T[0](h,S+3);
        local T,h,b,w,R=(E-128)*16384,(u-128)*2097152,D-128,Q%128*128,Q%128;
        local D=2097152*(Q-R);
        Q=b+(T+w+D+h);
        return 19,m,S+4,x,J,Q;
    end;
end,[63]=coroutine.create,h=function(T,D,h,x,J,u,Q,S,E,m)
    if J<=92 then
        if J<=91 then
            local b=T[0](D,S);
            return b>=128 and 123 or 145,S,b,E,Q,x;
        else
            local b=T[0](D,S+2);
            return b<128 and 115 or 153,S,u,b,Q,x;
        end;elseif J<=93 then
        local b=128*(x-128);
        local w=h+((m-128)*16384+b);
        return 12,3+S,u,E,Q,w;elseif J<=94 then
        return 150,1+S,u,E,Q,x;
    else
        return 60,S,u,E,T[0](D,1+S),x;
    end;
end,[115]=(0),[45]=buffer.len,[50]=buffer.readu16,NZ=function(T,D,h,x,J,u,Q,S)
    if S<=3 then
        local E=T[0](Q,J+1);
        if E<128 then
            return 83,J,u,D,E,x;
        else
            return 176,J,u,D,Q,E;
        end;elseif S<=4 then
        local S,E,m,b=1+J,(160+D)%256,2694881440,0;
        T[4](T.ZQ,b,(T[73](m,T[105](Q,b+S),T.jQ[E])));
        return 128,S,E,m,Q,x;
    else
        local D=T[0](Q,2+h);
        return D>=128 and 14 or 168,J,u,D,Q,x;
    end;
end,VZ=function(T,D,h,x,J,u,Q,S,E,m)
    if S<=5 then
        if S<=4 then
            local b=T[0](J,2+h);
            return 128<=b and 19 or 14,u,x,b;
        else
            local h,J,b=E[2],E[5],E[3];
            local w,R=h+J,J<=0;
            h,J=w>=b,w<=b;
            b=R and h or not R and J;
            E[2]=w;
            if b then
                return 11,u,w,Q;
            else
                return 20,u,x,Q;
            end;
        end;elseif S<=6 then
        return 27,u,x,(T[0](D,1+u));
    else
        local T=m+128*(x-128);
        return 9,u+2,T,Q;
    end;
end,[4]=buffer.writeu32,g=function(T,D,h,x,J,u,Q,S,E,m)
    if u<=112 then
        if u<=111 then
            local b=T[0](S,1+x);
            if 128>b then
                return 23,b,x,D,E,h,J;
            else
                return 85,S,x,D,b,h,J;
            end;
        else
            return 120,S,x+1,D,E,h,J;
        end;elseif u<=113 then
        local b=T[0](S,x);
        return b>=128 and 82 or 76,S,x,b,E,h,J;elseif u<=114 then
        local u=T[0](S,x+1);
        return 128>u and 67 or 29,S,x,D,E,h,u;
    else
        local T=128*(h-128);
        local h=(m-128)*16384+(Q+T);
        return 3,S,3+x,D,E,h,J;
    end;
end,X=function(T,D,h,x,J,u,Q,S,E,m,b)
    if m<=102 then
        if m<=101 then
            local w=T[0](h,u);
            return 128<=w and 162 or 63,h,b,u,Q,S,x,w;
        else
            S[-1]=Q;
            S[-2]={};
            T[74](S,b);
            return 17,h,b,u,Q,T[J](T,S),x,E;
        end;elseif m<=103 then
        local J;
        local w=b[6];
        if u==1 then
            return 87,h,w,u,Q,S,x,E;
        else
            return 21,h,b,u,Q,J,w,E;
        end;elseif m<=104 then
        local J,m,w,R=T[0](h,3+u),(Q-128)*16384,(S-128)*2097152,x-128;
        local T=w+(128*(J%128)+(J-J%128)*2097152+m)+R;
        return 106,h,b,u+4,T,S,x,E;
    else
        local T,J=(x-128)*128,(D-128)*16384;
        return 102,h+T+J,b,u+3,Q,S,x,E;
    end;
end,P=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if S<=41 then
        if S<=40 then
            return 4,n[2],h,D,b;
        else
            J[E]=Q;
            return 27,n,h,D,b;
        end;elseif S<=42 then
        local Q=T[0](m,1+u);
        return 128>Q and 58 or 15,n,Q,D,b;elseif S<=43 then
        local u=T[0](m,h+3);
        local T,Q,S,E=(b-128)*16384,(w-128)*2097152,R-128,128*(u%128);
        local m=S+(T+(Q+2097152*(u-u%128)))+E;
        return 12,n,4+h,D,m;
    else
        local T=J+(128*(D-128)+(x-128)*16384);
        return 120,n,3+h,T,b;
    end;
end,[96]=assert,zZ=function(T,D,h,x,J,u,Q)
    if J<=117 then
        return 159<h and 43 or 58,Q,x;elseif J<=118 then
        local J=T[0](u,D);
        return J<128 and 85 or 3,Q,J;
    else
        local J,Q,Q=D+1,0,(155+(55+x)%256*21)%256;
        T[100](T.ZQ,0,(T[73](Q,55,(T[0](h,0+J)))));
        return 198,T[0](T.ZQ,u)~=218,x;
    end;
end,[112]=function(T,D,h,x,J,u,u,Q,S,S,E,m,m,b,w,R,n,v,v,v)
    local v,B,G,_,M,k,K,N,d,V,t,r,H,y,s,U,W,O=T[117],T[56],T[2],T[80],T[73],T[111],T[79],T[9],T[119],T[0],T[4],T[105],T[100],T[107],T[88],T.tQ,T[44],T.SQ;
    local function z(c,l,q,q,j)
        local j,Y,L,p,I,o,C,g,a,e,Z,F,A,i,P,X,f,TI=v,B,G,_,M,k,K,N,d,V,t,r,H,y,s,U,W,O;
        local function v(...)
            local B,G,_=q,c,j;
            local M,k,K,N,d,V,t,r,H,y=_(n),J,R;
            local J,R,n,s,U,W,O,c,q,j,DI,hI,xI,JI,uI=i,f,C,L,p,I,o,g,a,e,Z,F,A,P,X;
            local L,p,I,o,C=Y(function(...)
                local Y,g,a,e,Z,F,A,i,P;
                if K==100 then
                    while true do
                        local X=h[k];
                        if X<17 then
                            if X<8 then
                                if X<4 then
                                    if X<2 then
                                        if X==1 then
                                            M[x[k]]=M[S[k]][E[k]];
                                        else
                                            M[w[k]]=Instance;
                                        end;
                                    else
                                        if X~=3 then
                                            i,a=S[k]+1,W(x[k],(U(W(B,(U(s(B,29),7))),536870911)));
                                            local f=k;
                                            for QI=1,w[f],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                S[i]=W(S[i],(U(s(a,0),127)));
                                                x[i]=W(x[i],(U(s(a,7),127)));
                                                w[i]=W(w[i],(U(s(a,14),127)));
                                                h[i]=W(h[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            h[k]=31;
                                        else
                                            M[S[k]]=l[w[k]];
                                        end;
                                    end;
                                else
                                    if X<6 then
                                        if X~=5 then
                                            M[S[k]][E[k]]=M[x[k]];
                                            M[x[k+1]]=print;
                                            M[w[k+2]](D[k+2]);
                                            M[w[k+3]]=Instance;
                                            M[x[k+4]]=M[S[k+4]][E[k+4]];
                                            k+=4;
                                        else
                                            M[w[k]](D[k],M[S[k]]);
                                        end;elseif X~=7 then
                                        M[x[k]]=S[k];
                                    else
                                        M[x[k]]=M[S[k]]~=w[k];
                                    end;
                                end;
                            else
                                if X>=12 then
                                    if X>=14 then
                                        if X<15 then
                                            k=M[w[k]];
                                        else
                                            if X~=16 then
                                                i,a=w[k],M[x[k]];
                                                M[i+1]=a;
                                                M[i]=a[u[k]];
                                                M[x[k+1]]=M[w[k+1]];
                                                M[w[k+2]]=D[k+2];
                                                k+=2;
                                            else
                                                i,a=S[k]+1,W(x[k],(U(W(G,(U(s(G,29),7))),536870911)));
                                                local f=k;
                                                for QI=1,w[f],1 do
                                                    a=U(W(a,(O(a,13))),536870911);
                                                    a=W(a,(s(a,13)));
                                                    a=U(W(a,(O(a,14))),536870911);
                                                    S[i]=W(S[i],(U(s(a,0),127)));
                                                    x[i]=W(x[i],(U(s(a,7),127)));
                                                    w[i]=W(w[i],(U(s(a,14),127)));
                                                    h[i]=W(h[i],(U(s(a,21),127)));
                                                    i=i+1;
                                                end;
                                                h[k]=31;
                                            end;
                                        end;
                                    else
                                        if X==13 then
                                            i,a,e=x[k],{...},S[k];
                                            n(a,1,i-1,e,M);
                                            M[e+i-1]=c(q(i,...));
                                        else
                                            M[S[k]][E[k]]=M[x[k]];
                                        end;
                                    end;
                                else
                                    if X>=10 then
                                        if X~=11 then
                                            k=S[k];
                                        else
                                            i=l[x[k]];
                                            i[4][i[6]]=M[S[k]];
                                        end;
                                    else
                                        if X~=9 then
                                            M[S[k]][E[k]]=D[k];
                                        else
                                            i=l[x[k]];
                                            M[w[k]]=i[4][i[6]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if X>=26 then
                                if X<30 then
                                    if X>=28 then
                                        if X==29 then
                                            K=x[k];
                                            k=w[k]+1;
                                            break;
                                        else
                                            local q,f,QI=S[k],W(x[k],(U(W(G,(U(s(G,29),7))),536870911))),Q[5];
                                            local SI=W(QI[q],221202151);
                                            QI[q]=SI;
                                            QI,q=Q[4],SI+1;
                                            SI=j(QI,q);
                                            local EI,mI;
                                            if SI<128 then
                                                EI,mI=SI,q+1;
                                            else
                                                local bI=j(QI,q+1);
                                                if bI<128 then
                                                    EI,mI=(SI-128)*128+bI,q+2;
                                                else
                                                    local wI=j(QI,q+2);
                                                    if wI<128 then
                                                        EI,mI=(SI-128)*128+(bI-128)*16384+wI,q+3;
                                                    else
                                                        local RI=j(QI,q+3);
                                                        EI,mI=(SI-128)*16384+(bI-128)*2097152+(wI-128)+RI%128*128+(RI-RI%128)*2097152,q+4;
                                                    end;
                                                end;
                                            end;
                                            q,SI=f*16843009,mI+EI;
                                            local bI=SI-EI%4;
                                            for EI=mI,bI-1,4 do
                                                DI(QI,EI,(W(hI(QI,EI),q)));
                                            end;
                                            for EI=bI,SI-1,1 do
                                                xI(QI,EI,(W(j(QI,EI),f)));
                                            end;
                                            bI,q,SI=k,k,k;
                                            S[k]=168;
                                            x[bI]=26;
                                            w[q]=70;
                                            h[SI]=31;
                                        end;elseif X~=27 then
                                        M[x[k]]=print;
                                        M[w[k+1]](D[k+1]);
                                        k+=1;
                                    else
                                        local q,f,QI=S[k],W(x[k],(U(W(B,(U(s(B,29),7))),536870911))),Q[5];
                                        local SI=W(QI[q],221202151);
                                        QI[q]=SI;
                                        q,QI=Q[4],SI+1;
                                        SI=j(q,QI);
                                        local EI,mI;
                                        if SI<128 then
                                            EI,mI=SI,QI+1;
                                        else
                                            local bI=j(q,QI+1);
                                            if bI<128 then
                                                EI,mI=(SI-128)*128+bI,QI+2;
                                            else
                                                local wI=j(q,QI+2);
                                                if wI<128 then
                                                    EI,mI=(SI-128)*128+(bI-128)*16384+wI,QI+3;
                                                else
                                                    local RI=j(q,QI+3);
                                                    EI,mI=(SI-128)*16384+(bI-128)*2097152+(wI-128)+RI%128*128+(RI-RI%128)*2097152,QI+4;
                                                end;
                                            end;
                                        end;
                                        QI,SI=f*16843009,mI+EI;
                                        local bI=SI-EI%4;
                                        for EI=mI,bI-1,4 do
                                            DI(q,EI,(W(hI(q,EI),QI)));
                                        end;
                                        for QI=bI,SI-1,1 do
                                            xI(q,QI,(W(j(q,QI),f)));
                                        end;
                                        SI,bI,q=k,k,k;
                                        S[k]=182;
                                        x[SI]=243;
                                        w[bI]=125;
                                        h[q]=31;
                                    end;
                                else
                                    if X<32 then
                                        if X~=31 then
                                            if M[x[k]]~=S[k]then
                                                k=w[k];
                                            end;
                                        end;
                                    else
                                        if X>=33 then
                                            if X==34 then
                                                M[x[k]]=M[w[k]];
                                            else
                                                M[x[k]]=game;
                                            end;
                                        else
                                            i=S[k];
                                            a,e,Y=M[i],M[i+1],M[i+2];
                                            M[i]=a(e,Y);
                                        end;
                                    end;
                                end;
                            else
                                if X<21 then
                                    if X<19 then
                                        if X~=18 then
                                            i,a=w[k]+1,S[k];
                                            local q=k;
                                            for f=1,x[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                S[i]=W(S[i],(U(s(a,0),127)));
                                                x[i]=W(x[i],(U(s(a,7),127)));
                                                w[i]=W(w[i],(U(s(a,14),127)));
                                                h[i]=W(h[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            h[k]=31;
                                        else
                                            local q,f,QI=w[k],S[k],Q[5];
                                            local SI=W(QI[q],221202151);
                                            QI[q]=SI;
                                            q,QI=Q[4],SI+1;
                                            SI=j(q,QI);
                                            local Q,EI;
                                            if SI<128 then
                                                Q,EI=SI,QI+1;
                                            else
                                                local mI=j(q,QI+1);
                                                if mI<128 then
                                                    Q,EI=(SI-128)*128+mI,QI+2;
                                                else
                                                    local bI=j(q,QI+2);
                                                    if bI<128 then
                                                        Q,EI=(SI-128)*128+(mI-128)*16384+bI,QI+3;
                                                    else
                                                        local wI=j(q,QI+3);
                                                        Q,EI=(SI-128)*16384+(mI-128)*2097152+(bI-128)+wI%128*128+(wI-wI%128)*2097152,QI+4;
                                                    end;
                                                end;
                                            end;
                                            SI,QI=f*16843009,EI+Q;
                                            local mI=QI-Q%4;
                                            for Q=EI,mI-1,4 do
                                                DI(q,Q,(W(hI(q,Q),SI)));
                                            end;
                                            for Q=mI,QI-1,1 do
                                                xI(q,Q,(W(j(q,Q),f)));
                                            end;
                                            f,q,mI=k,k,k;
                                            w[k]=111;
                                            S[f]=156;
                                            x[q]=202;
                                            h[mI]=31;
                                        end;
                                    else
                                        if X==20 then
                                            M[S[k]]=M[x[k]](E[k]);
                                        else
                                            M[w[k]]=u[k]..M[x[k]];
                                        end;
                                    end;
                                else
                                    if X>=23 then
                                        if X<24 then
                                            M[w[k]]=B;
                                        else
                                            if X==25 then
                                                i,a,e,Y=W(B,U(s(B,14),262143),(U(s(B,28),15))),w[k],x[k],S[k];
                                                Z=Y<16384 and 7 or(Y<2097152 and 14 or 21);
                                                F,g=U(Y,O(1,Z)-1),s(Y,Z);
                                                local Q=k;
                                                x[Q]=W(e,93,(U(s(i,7),127)));
                                                Q=k;
                                                S[Q]=W(F,17,(U(i,127)));
                                                Q=k;
                                                h[Q]=W(g,61,(U(s(i,21),127)));
                                                Q=k;
                                                w[Q]=W(a,8,(U(s(i,14),127)));
                                                k-=1;
                                            else
                                                M[x[k]]=print;
                                            end;
                                        end;
                                    else
                                        if X==22 then
                                            k=if M[x[k]]then w[k]else S[k];
                                        else
                                            i=l[x[k]];
                                            M[w[k]]=i[4][i[6]];
                                            M[x[k+1]]=M[w[k+1]]+S[k+1];
                                            k+=1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        k+=1;
                    end;
                else
                end;
                if K==109 then
                    while true do
                        local Q=S[k];
                        if Q<12 then
                            if Q<6 then
                                if Q<3 then
                                    if Q<1 then
                                        M[w[k]]=G;elseif Q==2 then
                                        M[h[k]][D[k]]=w[k];
                                    else
                                        M[h[k]][E[k]]=D[k];
                                    end;elseif Q<4 then
                                    M[h[k]]=M[w[k]]+x[k];
                                    M[x[k+1]]=M[h[k+1]]==w[k+1];
                                    k+=1;elseif Q==5 then
                                    K=w[k];
                                    k=h[k]+1;
                                    break;
                                else
                                    M[x[k]]=B;
                                end;
                            else
                                if Q>=9 then
                                    if Q<10 then
                                        M[x[k]]=Enum;
                                    else
                                        if Q~=11 then
                                            i=l[h[k]];
                                            M[w[k]]=i[4][i[6]];
                                        else
                                            i,a=w[k]+1,h[k];
                                            local q=k;
                                            for j=1,x[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                w[i]=W(w[i],(U(s(a,0),127)));
                                                h[i]=W(h[i],(U(s(a,7),127)));
                                                x[i]=W(x[i],(U(s(a,14),127)));
                                                S[i]=W(S[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            S[k]=19;
                                        end;
                                    end;
                                else
                                    if Q>=7 then
                                        if Q==8 then
                                            M[w[k]]=W(M[x[k]],b[k]);
                                        else
                                            k=M[w[k]];
                                        end;
                                    else
                                        k=if M[h[k]]then w[k]else x[k];
                                    end;
                                end;
                            end;
                        else
                            if Q<18 then
                                if Q>=15 then
                                    if Q>=16 then
                                        if Q~=17 then
                                            M[x[k]][E[k]]=M[h[k]];
                                        else
                                            i,a=w[k]+1,W(h[k],(U(W(B,(U(s(B,29),7))),536870911)));
                                            local q=k;
                                            for j=1,x[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                w[i]=W(w[i],(U(s(a,0),127)));
                                                h[i]=W(h[i],(U(s(a,7),127)));
                                                x[i]=W(x[i],(U(s(a,14),127)));
                                                S[i]=W(S[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            S[k]=19;
                                        end;
                                    else
                                        k=if M[w[k]]then x[k]else h[k];
                                    end;
                                else
                                    if Q>=13 then
                                        if Q==14 then
                                            i,a,e,Y=x[k],h[k],w[k],W(B,U(s(B,14),262143),(U(s(B,28),15)));
                                            Z=e<16384 and 7 or(e<2097152 and 14 or 21);
                                            F,g=U(e,O(1,Z)-1),s(e,Z);
                                            local q=k;
                                            x[q]=W(i,102,(U(s(Y,14),127)));
                                            q=k;
                                            w[q]=W(F,107,(U(Y,127)));
                                            q=k;
                                            S[q]=W(g,92,(U(s(Y,21),127)));
                                            q=k;
                                            h[q]=W(a,24,(U(s(Y,7),127)));
                                            k-=1;
                                        else
                                            G=M[h[k]];
                                        end;
                                    else
                                        M[x[k]]=M[w[k]]//M[h[k]];
                                    end;
                                end;
                            else
                                if Q<21 then
                                    if Q<19 then
                                        k=x[k];
                                    else
                                        if Q==20 then
                                            i,a=w[k]+1,W(h[k],(U(W(G,(U(s(G,29),7))),536870911)));
                                            local q=k;
                                            for j=1,x[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                w[i]=W(w[i],(U(s(a,0),127)));
                                                h[i]=W(h[i],(U(s(a,7),127)));
                                                x[i]=W(x[i],(U(s(a,14),127)));
                                                S[i]=W(S[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            S[k]=19;
                                        else
                                        end;
                                    end;
                                else
                                    if Q>=23 then
                                        if Q==24 then
                                            i=l[w[k]];
                                            i[4][i[6]]=M[x[k]];
                                        else
                                            M[w[k]]=M[x[k]](b[k]);
                                        end;
                                    else
                                        if Q~=22 then
                                            M[w[k]]=x[k];
                                        else
                                            M[w[k]]=M[x[k]][b[k]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        k+=1;
                    end;
                else
                end;
                if K==183 then
                    while true do
                        local Q=w[k];
                        if Q<15 then
                            if Q>=7 then
                                if Q<11 then
                                    if Q>=9 then
                                        if Q~=10 then
                                            k=x[k];
                                        else
                                            M[x[k]][u[k]]=h[k];
                                        end;
                                    else
                                        if Q~=8 then
                                            i,a,e,Y=W(G,U(s(G,14),262143),(U(s(G,28),15))),x[k],S[k],h[k];
                                            Z=e<16384 and 7 or(e<2097152 and 14 or 21);
                                            F,g=s(e,Z),U(e,O(1,Z)-1);
                                            local q=k;
                                            S[q]=W(g,104,(U(i,127)));
                                            q=k;
                                            x[q]=W(a,126,(U(s(i,14),127)));
                                            q=k;
                                            w[q]=W(F,81,(U(s(i,21),127)));
                                            q=k;
                                            h[q]=W(Y,26,(U(s(i,7),127)));
                                            k-=1;
                                        else
                                        end;
                                    end;
                                else
                                    if Q>=13 then
                                        if Q~=14 then
                                            M[x[k]]=W(M[S[k]],M[h[k]]);
                                        else
                                            M[S[k]]=M[h[k]];
                                        end;
                                    else
                                        if Q==12 then
                                            i,a=S[k]+1,W(h[k],(U(W(G,(U(s(G,29),7))),536870911)));
                                            local q=k;
                                            for j=1,x[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                S[i]=W(S[i],(U(s(a,0),127)));
                                                h[i]=W(h[i],(U(s(a,7),127)));
                                                x[i]=W(x[i],(U(s(a,14),127)));
                                                w[i]=W(w[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            w[k]=8;
                                        else
                                            i,a=x[k]+1,S[k];
                                            local q=k;
                                            for j=1,h[q],1 do
                                                a=U(W(a,(O(a,13))),536870911);
                                                a=W(a,(s(a,13)));
                                                a=U(W(a,(O(a,14))),536870911);
                                                S[i]=W(S[i],(U(s(a,0),127)));
                                                h[i]=W(h[i],(U(s(a,7),127)));
                                                x[i]=W(x[i],(U(s(a,14),127)));
                                                w[i]=W(w[i],(U(s(a,21),127)));
                                                i=i+1;
                                            end;
                                            w[k]=8;
                                        end;
                                    end;
                                end;
                            else
                                if Q>=3 then
                                    if Q>=5 then
                                        if Q==6 then
                                            M[h[k]]=print;
                                        else
                                            M[S[k]]=ipairs;
                                        end;elseif Q~=4 then
                                        M[x[k]]=Instance;
                                    else
                                        M[S[k]]=G;
                                    end;elseif Q>=1 then
                                    if Q==2 then
                                        M[x[k]]=B;
                                    else
                                        B=M[h[k]];
                                    end;
                                else
                                    k=M[S[k]];
                                end;
                            end;
                        else
                            if Q>=23 then
                                if Q<27 then
                                    if Q<25 then
                                        if Q~=24 then
                                            M[h[k]]=print;
                                            M[h[k+1]](u[k+1]);
                                            k+=1;
                                        else
                                            i,a=x[k],M[S[k]];
                                            M[i+1]=a;
                                            M[i]=a[b[k]];
                                        end;
                                    else
                                        if Q==26 then
                                            M[S[k]][b[k]]=D[k];
                                            M[S[k+1]][b[k+1]]=D[k+1];
                                            M[S[k+2]][b[k+2]]=D[k+2];
                                            k+=2;
                                        else
                                            M[x[k]](M[h[k]],M[S[k]]);
                                        end;
                                    end;
                                else
                                    if Q<29 then
                                        if Q~=28 then
                                            M[h[k]]=M[x[k]][u[k]];
                                        else
                                            M[S[k]][b[k]]=M[x[k]];
                                        end;elseif Q~=30 then
                                        M[x[k]]=M[h[k]]+u[k];
                                    else
                                        k=if M[h[k]]then S[k]else x[k];
                                    end;
                                end;
                            else
                                if Q<19 then
                                    if Q>=17 then
                                        if Q==18 then
                                            M[x[k]]=M[h[k]]*M[S[k]];
                                        else
                                            M[S[k]]=M[x[k]](b[k]);
                                        end;elseif Q~=16 then
                                        K=h[k];
                                        k=S[k]+1;
                                        break;
                                    else
                                        local G;
                                        local q,j,X,f,DI=x[k],b[k],u[k],H,y;
                                        local u,hI,xI=X[0];
                                        if u then
                                            local QI=#u/3;
                                            if QI>0 then
                                                G,hI,xI={},f,DI;
                                                for SI=1,QI,1 do
                                                    local QI=(SI-1)*3;
                                                    local EI,mI=u[QI+1],u[QI+3];
                                                    if EI==2 then
                                                        hI=hI or{};
                                                        local bI=hI[mI];
                                                        if bI then
                                                         else
                                                            bI={[6]=mI,[4]=M};
                                                            hI[mI]=bI;
                                                        end;
                                                        G[SI]=bI;
                                                    else
                                                        if EI==0 then
                                                            G[SI]=M[mI];
                                                        else
                                                            if EI==3 then
                                                                G[SI]=l[mI];
                                                            else
                                                                if EI==1 then
                                                                    xI=xI or{};
                                                                    local EI=xI[mI];
                                                                    if EI then
                                                                     else
                                                                        EI={[6]=mI,[5]=u[QI+2],[4]=M};
                                                                        xI[mI]=EI;
                                                                    end;
                                                                    G[SI]=EI;
                                                                else
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                hI,xI=f,DI;
                                            end;
                                        else
                                            hI,xI=f,DI;
                                        end;
                                        f=X[-2];
                                        X[f]=G;
                                        DI=j(J(X,1,X[-1]));
                                        X[f]=nil;
                                        M[q]=DI;
                                        H,y=hI,xI;
                                    end;elseif Q>=21 then
                                    if Q==22 then
                                        local u,G,q=S[k],M[h[k]];
                                        repeat
                                            local j=G%4294967296;
                                            if j~=j then
                                                q=0;
                                                break;
                                            end;
                                            q=j-j%1;
                                        until true;
                                        M[u]=q;
                                    else
                                        M[h[k]]=l[S[k]][D[k]];
                                    end;elseif Q~=20 then
                                    M[x[k]]=h[k];
                                else
                                    M[S[k]]=M[x[k]](M[h[k]]);
                                end;
                            end;
                        end;
                        k+=1;
                    end;
                else
                end;
                if K==149 then
                    while true do
                        local u=S[k];
                        if u>=10 then
                            if u>=15 then
                                if u>=18 then
                                    if u>=19 then
                                        if u~=20 then
                                            i=w[k];
                                            local Q,G,K=d();
                                            if Q then
                                                M[i]=G;
                                                M[i+1]=K;
                                                k=h[k];
                                            else
                                                k=x[k];
                                            end;
                                            a,e,Y=Q,G,K;
                                        else
                                        end;
                                    else
                                        i,a=w[k]+1,W(h[k],(U(W(B,(U(s(B,29),7))),536870911)));
                                        local Q=k;
                                        for G=1,x[Q],1 do
                                            a=U(W(a,(O(a,13))),536870911);
                                            a=W(a,(s(a,13)));
                                            a=U(W(a,(O(a,14))),536870911);
                                            w[i]=W(w[i],(U(s(a,0),127)));
                                            h[i]=W(h[i],(U(s(a,7),127)));
                                            x[i]=W(x[i],(U(s(a,14),127)));
                                            S[i]=W(S[i],(U(s(a,21),127)));
                                            i=i+1;
                                        end;
                                        S[k]=20;
                                    end;
                                else
                                    if u>=16 then
                                        if u~=17 then
                                            M[x[k]]=w[k];
                                        else
                                            M[h[k]]=E[k];
                                        end;
                                    else
                                        M[w[k]]=c(M[x[k]](M[h[k]]));
                                    end;
                                end;
                            else
                                if u<12 then
                                    if u~=11 then
                                        N={[5]=N,[7]=d,[8]=r,[6]=V,[9]=t};
                                        i,a=w[k],JI(uI);
                                        a(T,M[i],M[i+1],M[i+2]);
                                        d=a;
                                        r=x[k];
                                        k=h[k];
                                    else
                                        i,a,e,Y=W(B,U(s(B,14),262143),(U(s(B,28),15))),x[k],h[k],w[k];
                                        Z=e<16384 and 7 or(e<2097152 and 14 or 21);
                                        F,g=s(e,Z),U(e,O(1,Z)-1);
                                        local Q=k;
                                        h[Q]=W(g,35,(U(s(i,7),127)));
                                        Q=k;
                                        S[Q]=W(F,93,(U(s(i,21),127)));
                                        Q=k;
                                        w[Q]=W(Y,20,(U(i,127)));
                                        Q=k;
                                        x[Q]=W(a,77,(U(s(i,14),127)));
                                        k-=1;
                                    end;
                                else
                                    if u<13 then
                                        M[h[k]]=M[w[k]];elseif u~=14 then
                                        M[w[k]][D[k]]=h[k];
                                    else
                                        local D,Q=H,y;
                                        if D then
                                            for E in R,D,nil do
                                                local B=D[E];
                                                if B then
                                                    B[4]=B;
                                                    B[5]=M[E];
                                                    B[6]=5;
                                                    D[E]=nil;
                                                end;
                                            end;
                                        end;
                                        if Q then
                                            for E,B in R,Q,nil do
                                                D=B[5];
                                                if Q then
                                                    B=Q[E];
                                                    if B then
                                                        local G,K=E+D-1,_(D);
                                                        n(M,E,G,1,K);
                                                        B[4]=K;
                                                        B[6]=1;
                                                        Q[E]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return false,false;
                                    end;
                                end;
                            end;
                        else
                            if u>=5 then
                                if u>=7 then
                                    if u>=8 then
                                        if u~=9 then
                                            k=M[x[k]];
                                        else
                                            M[h[k]]=M[w[k]];
                                            i,a,e=w[k+1],h[k+1],x[k+1];
                                            Y,Z,F=i+e-1,i+a,c(M[i](J(M,i+1,i+a)));
                                            n(F,1,e,i,M);
                                            k+=1;
                                        end;
                                    else
                                        i=x[k];
                                        M[i],M[i+1]=M[w[k]],M[h[k]];
                                    end;
                                else
                                    if u==6 then
                                        M[w[k]]=M[x[k]][b[k]];
                                    else
                                        i,a,e=h[k],x[k],w[k];
                                        Y,Z=i+e-1,i+a;
                                        F=M[Z];
                                        g=F.n;
                                        P=a+g-1;
                                        F.n=P;
                                        n(F,1,g,a,F);
                                        n(M,i+1,Z-1,1,F);
                                        A=c(M[i](J(F,1,F.n)));
                                        n(A,1,e,i,M);
                                    end;
                                end;
                            else
                                if u>=2 then
                                    if u>=3 then
                                        if u==4 then
                                            M[x[k]](b[k]);
                                        else
                                            i,a=w[k],M[x[k]];
                                            M[i+1]=a;
                                            M[i]=a[b[k]];
                                        end;
                                    else
                                        i,a=w[k]+1,h[k];
                                        local D=k;
                                        for Q=1,x[D],1 do
                                            a=U(W(a,(O(a,13))),536870911);
                                            a=W(a,(s(a,13)));
                                            a=U(W(a,(O(a,14))),536870911);
                                            w[i]=W(w[i],(U(s(a,0),127)));
                                            h[i]=W(h[i],(U(s(a,7),127)));
                                            x[i]=W(x[i],(U(s(a,14),127)));
                                            S[i]=W(S[i],(U(s(a,21),127)));
                                            i=i+1;
                                        end;
                                        S[k]=20;
                                    end;
                                else
                                    if u==1 then
                                        k=h[k];
                                    else
                                        M[h[k]]=print;
                                    end;
                                end;
                            end;
                        end;
                        k+=1;
                    end;
                end;
            end,...);
            if L then
                if p then
                    if I then
                        return M[o](J(C,1,C.n));
                    else
                        return M[o](J(M,o+1,C));
                    end;elseif o then
                    if I then
                        return J(o,1,o.n);
                    else
                        return J(M,o,C);
                    end;
                end;
            else
                local D,h=H,y;
                if D then
                    for x in R,D,nil do
                        local J=D[x];
                        if J then
                            J[4]=J;
                            J[5]=M[x];
                            J[6]=5;
                            D[x]=nil;
                        end;
                    end;
                end;
                if h then
                    for x,J in R,h,nil do
                        D=J[5];
                        if h then
                            J=h[x];
                            if J then
                                local u,Q=x+D,_(D);
                                n(M,x,u-1,1,Q);
                                J[4]=Q;
                                J[6]=1;
                                h[x]=nil;
                            end;
                        end;
                    end;
                end;
                TI(T,p,k,m);
            end;
        end;
        return v;
    end;
    return z;
end,[61]=buffer.readbits,[3]=buffer.readf64,Z=function(T,D,h,x,J,u,Q,S,E)
    if Q<=86 then
        local Q=T[0](E,h+3);
        local m,b,w,R=16384*(D-128),2097152*(u-128),x-128,128*(Q%128);
        local x=b+2097152*(Q-Q%128)+m+(w+R);
        return 120,J,4+h,x;
    else
        local x=T[0](E,S);
        return 128>x and 37 or 42,x,h,D;
    end;
end,[33]=string.rep,xZ=function(T,D,h,x,J,u,Q,S,E,m)
    if h<=36 then
        local b,w,w=1+Q,0,(155+21*((u+60)%256))%256;
        T[100](T.ZQ,0,(T[73](w,T[0](S,b+0),60)));
        return 198,D,Q,-T[0](T.ZQ,J),x;elseif h<=37 then
        local h=S+128*(Q-128);
        return 189,2+D,h,m,x;
    else
        local h=T[0](E,2+J);
        return 128>h and 125 or 45,D,Q,m,h;
    end;
end,kZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if Q<=13 then
        if Q<=12 then
            local n,v,B,G=(b+E)%256,T[85](J),b*16843009,J-J%4;
            local T,b=G-1,4+0;
            return 15,{nil,0-b,b,T+0,w},n,x,J,21,155,v,B,G,m;
        else
            return 12,w,E,x+1,J,R,D,u,S,h,m;
        end;elseif Q<=14 then
        local T=(J-128)*128;
        local Q=16384*(R-128)+(T+D);
        return 12,w,E,x+3,Q,R,D,u,S,h,m;
    else
        local T,Q,b=w[2],w[3],w[4];
        local n,v=T+Q,Q<=0;
        T,Q=n>=b,n<=b;
        b=v and T or not v and Q;
        w[2]=n;
        if b then
            return 24,w,E,x,J,R,D,u,S,h,n;
        else
            return 22,w,E,x,J,R,D,u,S,h,m;
        end;
    end;
end,e=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=16 then
        if Q<=15 then
            local b=T[0](m,S+2);
            return 1,128<=b and 2 or 57,x,h,b,D;
        else
            local b=(x-128)*128;
            return 1,84,16384*(h-128)+(b+E),3+S,E,D;
        end;elseif Q<=17 then
        return 2;elseif Q<=18 then
        local Q=T[0](m,h+2);
        return 1,Q<128 and 93 or 43,x,h,E,Q;
    else
        S[J]=u;
        return 1,128,x,h,E,D;
    end;
end,HZ=function(T,D,h,x,J,u,Q,S)
    if J<=20 then
        if J<=18 then
            local E=T[0](h,D);
            return 128<=E and 19 or 13,u,S,E,D,x;elseif J<=19 then
            local E=T[0](h,D+1);
            return 128<=E and 41 or 23,u,S,Q,D,E;
        else
            return 40,u[2],S,Q,D,x;
        end;elseif J<=21 then
        return 42,u[1],S,Q,D,x;elseif J<=22 then
        local J,E=u[5],T[0](h,S);
        return E<128 and 133 or 73,J,E,Q,D,x;
    else
        return 148,u,S,(Q-128)*128+x,2+D,x;
    end;
end,V={32172,2528059576,942835800,4013751823,3522245597,2591669533,3586090535,2053562343,1488131614},l=function(T,T,D)
    return T(4141343852,D,nil,2867304927,nil,nil);
end,YQ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if E<=163 then
        if E<=161 then
            local w,R,n=T[80](b,3),T[2](b,2),1828;
            if w~=1 then
                return 78,D,Q,h,w,R,n;
            else
                return 138,D,Q,h,w,R,S;
            end;elseif E<=162 then
            return u>142 and 139 or 4,D,Q,h,b,J,S;
        else
            return 198,D,Q,T:QQ(D,x,126),b,J,S;
        end;elseif E<=164 then
        local w,R=128*(Q-128),16384*(h-128);
        local n=w+m+R;
        return 142,3+D,n,h,b,J,S;elseif E<=165 then
        local E,m,m=T[0](u,D),D+1,T[85](Q);
        T[40](m,0,E);
        return 198,D,Q,m,b,J,S;
    else
        local T=(Q-128)*128;
        local u=(h-128)*16384+(T+x);
        return 165,D+3,u,h,b,J,S;
    end;
end,[108]=bit32.lrotate,[38]=function(T,D,D)
    return function(D,h)
        local h=D[1];
        local x=D[2];
        local J=D[3];
        return function()
            local D,u,Q,S,E,m,b,w,R,n,v,B,G,_,M=6;
            while true do
                local k,K;
                if D<=5 then
                    if D<=2 then
                        if D<=0 then
                            local N,d,V=u[2],u[4],u[1];
                            local t,r=N+d,d<=0;
                            d,N=t>=V,t<=V;
                            V=r and d or not r and N;
                            u[2]=t;
                            if V then
                                D,Q=10,t;
                            else
                                D=8;
                            end;elseif D<=1 then
                            local N,d,V=u[5],u[2],u[1];
                            local t,r=N+d,d<=0;
                            N,d=t>=V,t<=V;
                            V=r and N or not r and d;
                            u[5]=t;
                            if V then
                                D,G=3,t;
                            else
                                D=5;
                            end;
                        else
                            local N=T[80](S+n[_],255);
                            n[_],n[N]=n[N],n[_];
                            local d;
                            S,D,d=T[111](n[T[80](n[_]+n[N],255)],16),7,T[80](_+1,255);
                            _,M=d,N+n[d];
                        end;elseif D<=3 then
                        local N,d=0,T[80](E+1,255);
                        local V=T[80](m+n[d],255);
                        n[d],n[V]=n[V],n[d];
                        D,Q,S,E,m=11,N,V,T[111](n[T[80](n[d]+n[V],255)],0),d+1;elseif D<=4 then
                        return v;
                    else
                        local N=u[3];
                        D,u=9,N;
                    end;elseif D<=8 then
                    if D<=6 then
                        local N,d=h[4][h[6]],x[4][x[6]];
                        local h,x,V,t=T[45](N)-d;
                        x,k,K,V,t=J[4][J[6]],0,0,T[85](h),h-h%4;
                        local J,r=t-1,4+0;
                        local H,y=0-r;
                        y,D={J+0,r,u,nil,H},1;
                        u,E,m,b,w,R,n,v,B=y,0,0,N,d,h,x,V,t;elseif D<=7 then
                        local h=T[80](M,255);
                        n[_],n[h]=n[h],n[_];
                        local x=T[98](Q,E,m,S,(T[111](n[T[80](n[_]+n[h],255)],24)));
                        T[4](v,G,(T[73](T[105](b,w+G),x)));
                        D,Q,S,E,m=1,_,h,_,h;
                    else
                        local h=u[3];
                        D,u=4,h;
                    end;elseif D<=9 then
                    local h,x=R-1,1+0;
                    local J=B-x;
                    local R={h+0,J,u,x,nil};
                    D,u=0,R;elseif D<=10 then
                    k=T[80](E+1,255);
                    K=T[80](m+n[k],255);
                    n[k],n[K]=n[K],n[k];
                    local h=n[T[80](n[k]+n[K],255)];
                    T[100](v,Q,(T[73](T[0](b,w+Q),h)));
                    D,E,m=0,k,K;
                else
                    local h=T[80](m,255);
                    local x=T[80](S+n[h],255);
                    n[h],n[x]=n[x],n[h];
                    local J;
                    m,D,S,J=T[111](n[T[80](n[h]+n[x],255)],8),2,x,T[80](h+1,255);
                    _=J;
                end;
            end;
        end;
    end;
end,pZ=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if m<=142 then
        local R,n,v,B=T[26],(b+139)%256,T[85](E),E-E%4;
        local T,G=B-1,4+0;
        return 65,{x,0-G,nil,T+0,G},E,n,139,R,21,155,v,2341178251,B;elseif m<=143 then
        return 159,x[4],E,Q,b,w,S,J,D,u,h;
    else
        return 134,x,E+1,Q,b,w,S,J,D,u,h;
    end;
end,FZ=function(T,D,h,x,J,u,Q,S)
    if h<=121 then
        if h<=120 then
            local E=1+x;
            local m=T[0](u,E);
            return 128>m and 144 or 150,J,Q,E,m;
        else
            local u=1+x;
            local E=T[0](S,u);
            return 128>E and 99 or 89,J,u,E,D;
        end;elseif h<=122 then
        local h=1+x;
        local u=T[0](S,h);
        return 128>u and 178 or 190,J,h,u,D;
    else
        local h,u=T[117](3*x),1+0;
        return 0,{J,u,nil,1-u,x+0},Q,h,D;
    end;
end,LZ=function(T,D,h,x,J,u,Q)
    if u<=149 then
        local S=T[0](J,Q+1);
        return 128>S and 196 or 69,Q,x,S,J;elseif u<=150 then
        local u=T[0](h,1+x);
        return 128>u and 53 or 7,Q,x,D,u;
    else
        local D=x+1;
        local u,Q,Q=T[0](h,D),1+D,2+x;
        D=T[0](h,Q);
        return 128>D and 158 or 10,u,Q,D,J;
    end;
end,I=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if S<=97 then
        if S<=96 then
            return 46,Q[5],J,w,D,E,J,h;
        else
            local n=b+(128*(D-128)+(u-128)*16384);
            return 19,Q,3+E,w,n,u,J,h;
        end;elseif S<=98 then
        local b=(h-128)*128;
        local n=(m-128)*16384+b+x;
        return 41,Q,E+3,w,D,u,J,n;elseif S<=99 then
        local x,S=T[105](R,E),E+4;
        local m,b,n,v=T[105](R,S),4+S,u-u%1,1+0;
        return 143,{n-v,v,nil,x+0,Q},x,w,D,m,b,h;
    else
        return 103,Q,E,1,D,u,J,h;
    end;
end,K=function(T,D,h,x,J,u,Q,S)
    if h<=138 then
        if h<=137 then
            return 3,J,x+1,Q,D;
        else
            return 154,J[5],x,Q,D;
        end;elseif h<=139 then
        local E=T[0](S,x);
        return 128>E and 127 or 48,J,x,Q,E;elseif h<=140 then
        return 102,J,1+x,Q,D;
    else
        local T=128*(Q-128)+u;
        return 24,J,x+2,T,D;
    end;
end,_Z=function(T,D,h,x,J,u,Q,S)
    if Q<=49 then
        local E,m,b=T[4],T.ZQ,T[105](D,u+x);
        E(m,x,(T[73](T.jQ[h],b,J)));
        E,b=T.bQ[h],T.ZQ;
        local h,E=T[105](b,S),T[105](b,4);
        if E==0 then
            return 198,S,u,h;
        else
            return 185,h,E,J;
        end;elseif Q<=50 then
        return x<=94 and 120 or 151,S,u,J;
    else
        local h=u+1;
        local x=T[0](D,h);
        return x<128 and 56 or 111,h,x,J;
    end;
end,[84]=pairs,[65]=error,G=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if x then
        if u<=142 then
            b[J]=D;
            return 143,S,J,E;
        else
            local D,x,b=Q[1],Q[2],Q[4];
            local R,n=D+x,x<=0;
            D,x=R>=b,R<=b;
            b=n and D or not n and x;
            Q[1]=R;
            if b then
                return 142,S,R,E;
            else
                return 96,S,J,E;
            end;
        end;elseif u<=144 then
        local D,x,Q=T[0](h,3+S),16384*(J-128),(m-128)*2097152;
        local m=w-128+(D%128*128+(Q+2097152*(D-D%128)))+x;
        return 136,S+4,m,E;elseif u<=145 then
        return 52,1+S,J,E;
    else
        local D=T[0](h,S+2);
        return D<128 and 152 or 157,S,J,D;
    end;
end,mZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if h<=124 then
        local w=T[0](x,E+2);
        return w<128 and 164 or 54,S,u,w,m;elseif h<=125 then
        local T,h=(m-128)*128,16384*(J-128);
        local J=b+T+h;
        return 161,S,u,3+D,J;
    else
        local T=128*(u-128);
        local h=x+16384*(Q-128)+T;
        return 118,S+3,h,D,m;
    end;
end,PZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if m<=46 then
        if m<=45 then
            local w=T[0](D,3+Q);
            local R,n,v,B,G=(E-128)*16384,(S-128)*2097152,h-128,128*(w%128),w%128;
            local h=(w-G)*2097152;
            w=v+(B+R)+(h+n);
            return 161,u,x,J,4+Q,b,w;
        else
            local h=T[85](x);
            T[103](h,0,Q,u,x);
            local S=x+u;
            return 198,u,x,h,Q,b,E;
        end;elseif m<=47 then
        local h=128*(x-128)+(16384*(b-128)+E);
        return 189,3+u,h,J,Q,b,E;
    else
        local h,S=3*(b-1),T[0](D,Q);
        return S>=128 and 29 or 71,u,x,J,Q,h,S;
    end;
end,OQ=function(T,D,h,x,J,u,Q,S)
    if D<=10 then
        if D<=9 then
            local E,m,b=J[2],J[3],J[1];
            local w,R=E+m,m<=0;
            E,m=w>=b,w<=b;
            b=R and E or not R and m;
            J[2]=w;
            if b then
                return 7,u,w,Q,h;
            else
                return 20,u,S,Q,h;
            end;
        else
            local J=T[0](x,u+2);
            return J<128 and 14 or 32,u,S,J,h;
        end;elseif D<=11 then
        return 27,1+u,S,Q,h;
    else
        local D=T[0](x,2+u);
        return D<128 and 13 or 34,u,S,Q,D;
    end;
end,yZ=function(T,D,h,x,J,u,Q,S,E)
    if D<=108 then
        local m,b,w=T[101](J,x%h+1,x%h+2),1+x,1+0;
        return 101,{b-w,w,u+0,E,nil},m;elseif D<=109 then
        return S==252 and 24 or 64,E,x;
    else
        local T=E[5];
        h[Q]=x;
        return 93,T,x;
    end;
end,DZ=function(T,D,h,x,J,u,Q,S,E)
    if D<=52 then
        local m,b=x-1,1+0;
        local w=E-b;
        return 193,{nil,m+0,b,w,h},J,S,x;elseif D<=53 then
        local D=u+128*(x-128);
        return 134,h,J,2+S,D;
    else
        local D=T[0](u,J+3);
        local T,u,E,m,b=16384*(S-128),(x-128)*2097152,Q-128,128*(D%128),D%128;
        local Q=2097152*(D-b);
        D=E+m+(T+(u+Q));
        return 142,h,4+J,D,x;
    end;
end,BZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if S<=114 then
        local w,R,n=b[5],u(Q),m+h;
        local v=T[0](E,n);
        return v>=128 and 173 or 67,w,R,m,n,v,u;elseif S<=115 then
        local S=T[0](Q,u+3);
        local Q,w,R,n,v=16384*(m-128),2097152*(E-128),D-128,S%128*128,(S-S%128)*2097152;
        return 148,b,h,w+n+v+(R+Q),x,J,4+u;
    else
        local D=m+1;
        local h=T[0](E,D);
        return h<128 and 197 or 149,b,D,h,x,J,u;
    end;
end,m=function(T,D,h,x,J,u,Q,S)
    if u<=133 then
        if u<=132 then
            return 6,Q[4],h,J,S,x;
        else
            local E,m,b=Q[5],Q[4],Q[1];
            local w,R=E+m,m<=0;
            m,E=w>=b,w<=b;
            b=R and m or not R and E;
            Q[5]=w;
            if b then
                return 30,Q,h,w,S,x;
            else
                return 59,Q,h,J,S,x;
            end;
        end;elseif u<=134 then
        return 20,Q,h+1,J,S,x;elseif u<=135 then
        local u=T[0](D,h+1);
        return 128<=u and 90 or 122,Q,h,J,S,u;
    else
        local u=T[0](D,h);
        return 128<=u and 95 or 94,Q,h,J,u,x;
    end;
end,[105]=buffer.readu32,[73]=bit32.bxor,[85]=buffer.create,[120]=buffer.writebits,[111]=bit32.lshift,WQ=function(T,D,h,x,J,u,Q,S,E)
    if E<=155 then
        local m,b=T[117](S),1+0;
        local w=1-b;
        return 55,{S+0,nil,h,w,b},S,x,m,u,D,Q;elseif E<=156 then
        local E,m=0,S[4];
        local b,w=T[0](m,x),x+1;
        if 77>=b then
            return 16,h,S,x,J,E,m,b;
        else
            return 195,h,E,x,J,m,b,Q;
        end;
    else
        local T=J+128*(x-128);
        return 46,h,2+S,T,J,u,D,Q;
    end;
end,[26]=buffer.tostring,i=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if D<=36 then
        if D<=35 then
            local R=b+(128*(E-128)+16384*(J-128));
            return 116,3+u,x,R,m;
        else
            local J=T[0](S,1+Q);
            return 128>J and 47 or 68,J,x,E,m;
        end;elseif D<=37 then
        return 113,Q+1,x,E,m;elseif D<=38 then
        local D=T[0](S,1+u);
        return 128<=D and 18 or 148,u,x,E,D;
    else
        local T=(x-128)*128;
        local D=h+16384*(w-128)+T;
        return 24,u+3,D,E,m;
    end;
end,[57]=string.find,cZ=function(T,D,h,x,J,u,Q)
    if h<=139 then
        return D>143 and 57 or 136,J;elseif h<=140 then
        return x~=T[101](u,1+D%J,D%J+2)and 101 or 131,J;
    else
        local T,D,h=Q[1],Q[3],Q[5];
        local x,u=T+D,D<=0;
        T,D=x>=h,x<=h;
        h=u and T or not u and D;
        Q[1]=x;
        if h then
            return 35,x;
        else
            return 192,J;
        end;
    end;
end,iZ=function(T,T,D,h,x,J,u,Q)
    if Q<=42 then
        u[-2]=T;
        u[0]=h;
        return 55,J,x;elseif Q<=43 then
        return 186<D and 104 or 2,J,h;
    else
        return 52,J[2],h;
    end;
end,MZ=function(T,D,h,x,J,u,Q,S)
    if J<=12 then
        local E=T[0](u,2+h);
        return E<128 and 126 or 147,Q,h,u,E;elseif J<=13 then
        return 148,Q,h,u+1,S;
    else
        local J=T[0](u,3+Q);
        local T,E,m,b=16384*(h-128),2097152*(D-128),x-128,J%128*128;
        local D=2097152*(J-J%128)+m+(E+b)+T;
        return 46,Q+4,D,u,S;
    end;
end,[91]=bit32.countlz,IZ=function(T,T,D,h,x,J)
    if D<=99 then
        return 127,1+T,h,J;elseif D<=100 then
        return 79,T,h-4294967296,J;
    else
        local D,u,Q=x[1],x[2],x[3];
        local S,E=D+u,u<=0;
        D,u=S>=Q,S<=Q;
        Q=E and D or not E and u;
        x[1]=S;
        if Q then
            return 140,T,h,S;
        else
            return 143,T,h,J;
        end;
    end;
end,nZ=function(T,D)
    local h,x,J,u=1,D[2];
    while true do
        if h<=1 then
            if h<=0 then
                local Q=D[2][6];
                if Q then
                    h,J,x,u=3,D[1],D[2],Q;
                else
                    h,J,x=2,D[1],D[2];
                end;
            else
                h,J,x=D[2][7]and 4 or 0,D[1],D[2];
            end;elseif h<=2 then
            D[1]=D[2][5];
            local Q={__index=function(S,E)
                local m,b=T:CQ(D,E,S);
                if m==1 then
                    return b;
                end;
            end};
            D[2][6]=Q;
            h,J,x,u=3,D[1],D[2],Q;elseif h<=3 then
            return 1,u;
        else
            return 1,(T[13](D[2]));
        end;
    end;
    D[2]=x;
    D[1]=J;
    return 0;
end,Q=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=88 then
        local b,w=(D-128)*128,(E-128)*16384;
        return 103,w+(u+b),3,x,S;elseif Q<=89 then
        local u=T[0](h,D+3);
        local Q,b,w,R=(x-128)*16384,(m-128)*2097152,J-128,128*(u%128);
        local J=2097152*(u-u%128)+Q+(R+b+w);
        return 41,D+4,E,J,S;
    else
        local J=T[0](h,D+2);
        return 128>J and 10 or 51,D,E,x,J;
    end;
end,rQ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if E<=183 then
        local v,B,G=1+w,21,155;
        local _,M=0,(G+(D+3)%256*B)%256;
        return 81,v,3,B,G,_,M,T[100],T.ZQ,T[0](S,v+_),T[73];elseif E<=184 then
        local T,S=b+128*(D-128),2+Q;
        return 153,J,w,Q,T,x,h,u,n,R,m;
    else
        return 2147483648<=w and 100 or 79,J,w,Q,D,x,h,u,n,R,m;
    end;
end,[32]=Rect.new,wZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if b<=21 then
        if b<=20 then
            local w=x[1];
            D[6]=T:aQ(D);
            local R,n,v=T:JQ(D,Q);
            local B=T[0](Q,v);
            return B<128 and 0 or 28,w,R,n,v,B;
        else
            local w=T[0](Q,3+u);
            local T,Q,R,n,v=16384*(J-128),(h-128)*2097152,m-128,128*(w%128),w%128;
            local h=2097152*(w-v);
            v=n+Q+(R+h)+T;
            return 9,x,D,S,u+4,v;
        end;elseif b<=22 then
        return 23,x[5],D,S,u,J;
    else
        local T,h=J-1,1+0;
        return 5,{x,E-h,T+0,nil,h},D,S,u,J;
    end;
end,r={},VQ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if R<=152 then
        return 198,D,w,h,T[117](h,T[0](J,w),w+1),b,Q,u,x,S,m,E;elseif R<=153 then
        local J=1+0;
        local R=1-J;
        return 159,{nil,b+0,J,D,R},w,h,0,b,Q,u,x,S,m,E;
    else
        local x,J,u=1+h,21,155;
        local h,Q=0,(u+J*((b+236)%256))%256;
        return 15,D,x,236,J,u,h,Q,T[100],T.ZQ,T[0](n,x+h),T[73];
    end;
end,u=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if m<=153 then
        if m<=152 then
            local n=128*(Q-128);
            local v=S+(16384*(h-128)+n);
            return 72,x,3+b,u,D,E,v;
        else
            local h,S,n,v=T[0](w,3+b),16384*(E-128),(J-128)*2097152,R-128;
            local J=h%128*128+2097152*(h-h%128)+(S+v+n);
            return 3,x,b+4,u,D,J,Q;
        end;elseif m<=154 then
        local h,J,S=T[105](w,b),b+4,1+0;
        return 159,{x,1-S,S,nil,h+0},J,u,1,{},Q;elseif m<=155 then
        return 52,x,b+2,u,D,E,Q;
    else
        local T=(u-128)*128+D;
        return 19,x,2+b,T,D,E,Q;
    end;
end,qZ=function(T,T,D,h,x,J)
    if J<=55 then
        local u,Q,S=h[4],h[5],h[1];
        local E,m=u+Q,Q<=0;
        u,Q=E>=S,E<=S;
        S=m and u or not m and Q;
        h[4]=E;
        if S then
            return 98,D,T,E;
        else
            return 182,D,T,x;
        end;elseif J<=56 then
        return 189,D+1,T,x;
    else
        local h=T[x];
        if h then
            return 198,D,h,x;
        else
            return 51,D,T,x;
        end;
    end;
end,[20]=table.concat,H=function(T,D,h,x,J,u,Q,S,E,m,b)
    if Q<=21 then
        if Q<=20 then
            local w=S-36878;
            local R,n,v=T[117](w),T[117](w),1+0;
            local B=1-v;
            return 128,{nil,E,w+0,B,v},x,J,R,n,D,h;elseif 2==J then
            return 28,E,x,J,S,m,D,h;
        else
            return 17,E,u,S,S,m,D,h;
        end;elseif Q<=22 then
        return 12,E,x,1+J,S,m,D,h;elseif Q<=23 then
        return 102,E,128*(b-128)+x,2+J,S,m,D,h;
    else
        local h=D-36878;
        local D,u,Q=T[117](h),T[117](h),1+0;
        return 124,{1-Q,Q,nil,h+0,E},x,J,S,m,D,u;
    end;
end,MQ=function(T)
    return true,28,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[5]=Color3.new,[18]=coroutine.status,[99]=table.insert,[42]=buffer.writestring,[119]=select,ZZ=function(T,D,h,x,J,u,Q,S,E,m)
    if J<=89 then
        local b=T[0](u,1+S);
        return 128<=b and 60 or 31,D,h,b;elseif J<=90 then
        return 198,D[4],h,x;
    else
        T[4](E,Q,(T[73](T[105](u,Q+S),m,T.jQ[h])));
        return 65,D,T.bQ[h],x;
    end;
end,TQ=function(T,D,h,x,J)
    local u,Q,S,E,m,b,w,R,n,v,B,G,_=T:rZ();
    local M,k,K,N,d,V,t,r,H,y,s,U,W,O,z,c=Q,S,h,D,J,x,E,m,b,w,R,n,v,B,G,_;
    while u do
        if M<=98 then
            if M<=48 then
                if M<=23 then
                    if M<=11 then
                        if M<=5 then
                            if M<=2 then
                                M,d,r,U=T:dZ(U,r,V,d,K,M,N,k,t);
                            else
                                M,N,d,V,t,r=T:NZ(V,K,r,N,d,t,M);
                            end;elseif M<=8 then
                            M,d,H=T:AZ(t,r,K,H,M,N,d);
                        else
                            M,k,d,V,c=T:EZ(k,V,t,d,N,c,M);
                        end;elseif M<=17 then
                        if M<=14 then
                            M,K,N,t,r=T:MZ(d,N,V,M,t,K,r);
                        else
                            M,d=T:eZ(s,N,U,V,d,O,y,H,K,W,t,r,M);
                        end;
                    else
                        M,k,K,N,t,r=T:HZ(t,s,r,M,k,N,K);
                    end;elseif M<=35 then
                    if M<=29 then
                        m=M<=26;
                        h,_,D,E,x,Q,S=T:OZ(V,m,r,y,s,H,M,t,N,d);
                        M,N,d,V,r,H,y=h,_,D,E,x,Q,S;
                    else
                        M,k,K,N,t,r=T:RZ(H,W,U,t,s,r,M,k,N,K);
                    end;elseif M<=41 then
                    if M<=38 then
                        M,K,N,d,U=T:xZ(K,M,U,t,V,N,r,s,d);
                    else
                        M,k,H=T:UZ(t,s,k,z,r,M,N,H);
                    end;elseif M<=44 then
                    M,k,N=T:iZ(V,r,N,t,k,d,M);
                else
                    M,K,N,d,t,r,H=T:PZ(s,U,N,d,K,t,y,H,M,r);
                end;elseif M<=73 then
                if M<=60 then
                    if M<=54 then
                        if M<=51 then
                            M,K,N,d=T:_Z(t,V,r,d,N,M,K);
                        else
                            M,k,K,N,d=T:DZ(M,k,d,K,r,t,N,W);
                        end;elseif M<=57 then
                        M,K,d,V=T:qZ(d,K,k,V,M);
                    else
                        M,K,N,H=T:JZ(r,t,N,H,M,K,d,s);
                    end;elseif M<=66 then
                    if M<=63 then
                        M,K,N,t,H,U=T:tZ(V,r,K,y,H,U,d,N,k,M,t);
                    else
                        M,N,d,V,r,O=T:SZ(O,V,k,N,r,M,H,d,t);
                    end;elseif M<=69 then
                    M,V,W=T:aZ(s,d,r,M,W,K,V,t);
                else
                    M,K,N,t=T:jZ(s,N,r,H,t,K,M);
                end;elseif M<=85 then
                if M<=79 then
                    M,d,V,t,U=T:bZ(H,r,O,N,W,V,d,M,y,t,U,K);
                else
                    M,N,d,V=T:TZ(O,d,r,W,M,y,U,t,H,K,V,N,s);
                end;elseif M<=91 then
                if M<=88 then
                    M,d=T:CZ(y,M,d,K,s,H,N,r,U,t,V);
                else
                    M,k,d,t=T:ZZ(k,d,t,M,r,O,K,s,U);
                end;elseif M<=94 then
                M,k,K,N,d=T:QZ(d,N,k,K,M);
            else
                M,K,N,V,t=T:hZ(N,H,M,t,O,V,U,K,s);
            end;elseif M<=148 then
            if M<=123 then
                if M<=110 then
                    if M<=104 then
                        if M<=101 then
                            M,K,N,r=T:IZ(K,M,N,k,r);
                        else
                            M,k,d,V=T:XZ(r,V,d,N,t,K,k,M);
                        end;elseif M<=107 then
                        M,V,r=T:fZ(V,k,r,M,t,N,H);
                    else
                        M,k,t=T:yZ(M,N,t,K,V,d,r,k);
                    end;elseif M<=116 then
                    if M<=113 then
                        M,K,N,d,r=T:gZ(M,r,d,t,K,H,N);
                    else
                        M,k,K,N,d,V,t=T:BZ(H,K,d,V,t,s,M,r,N,k);
                    end;elseif M<=119 then
                    M,d,V=T:zZ(N,r,V,M,t,d);
                else
                    M,k,K,N,d=T:FZ(d,M,N,k,t,K,r);
                end;elseif M<=135 then
                if M<=129 then
                    if M<=126 then
                        M,N,d,t,H=T:mZ(t,M,r,y,d,V,N,K,H,U);
                    else
                        M,k,d,t=T:KZ(K,N,t,V,r,M,k,d);
                    end;elseif M<=132 then
                    M,K,N,d=T:GZ(d,N,K,V,t,M);
                else
                    M,k,N,d,V,r,H,y,s,U,W=T:vZ(H,d,t,N,r,W,V,y,k,K,M,s,U);
                end;elseif M<=141 then
                if M<=138 then
                    M,N,d,V,r,H,y,s,U,W=T:uZ(d,t,y,U,H,s,r,M,N,V,W);
                else
                    M,N=T:cZ(r,M,t,N,K,k);
                end;elseif M<=144 then
                M,k,N,d,V,t,H,y,s,U,W=T:pZ(s,W,k,y,U,d,H,N,M,V,t);
            else
                M,N,d,t=T:oZ(U,H,M,V,W,N,y,r,K,d,t,s);
            end;elseif M<=173 then
            if M<=160 then
                if M<=154 then
                    if M<=151 then
                        M,K,N,d,r=T:LZ(d,t,N,r,M,K);
                    else
                        M,k,K,N,d,V,H,y,s,U,W,O=T:VQ(k,N,s,t,y,H,U,O,W,V,K,M,r);
                    end;elseif M<=157 then
                    M,k,K,N,d,t,r,H=T:WQ(r,k,N,d,t,H,K,M);
                else
                    M,N,d,t=T:kQ(V,t,k,N,M,d);
                end;elseif M<=166 then
                M,K,N,d,H,y,U=T:YQ(K,d,V,y,r,N,U,M,t,H);elseif M<=169 then
                M,K,N,t,U=T:wQ(r,d,s,M,V,t,K,O,N,H,U,W);
            else
                M,K,N,d,t,H=T:sQ(t,K,H,d,r,N,M,V,s);
            end;elseif M<=185 then
            if M<=179 then
                v=M<=176;
                local D,h,x,J,u,Q,S,E=T:lQ(W,N,r,H,U,v,O,K,M,t,s,d);
                M,K,N,d,t,H,U,O=D,h,x,J,u,Q,S,E;elseif M<=182 then
                M,k,r,O=T:nQ(W,r,k,K,c,M,d,t,O);
            else
                M,K,N,d,V,H,y,s,U,W,O=T:rQ(V,y,H,K,s,d,r,M,O,t,N,W,U);
            end;elseif M<=191 then
            if M<=188 then
                M,K,N,d=T:dQ(N,M,V,r,d,t,K);
            else
                M,k,K,N,d,r,H,y,s,U,W,O,z=T:NQ(d,K,V,y,U,k,M,O,s,N,r,W,z,H);
            end;elseif M<=194 then
            M,k,d,V=T:AQ(V,W,r,t,y,k,d,H,M);
        else
            G,b,B,n=T:EQ(d,M,N,K,r);
            if G==2 then
                M,K,N=b,B,n;elseif G==1 then
                return d;
            end;
        end;
    end;
end,[69]=coroutine.close,WZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if E<=9 then
        if E<=8 then
            local w=T[0](Q,2+J);
            return 128>w and 3 or 26,D,J,m,S,w;
        else
            local w=T[0](Q,J);
            return w>=128 and 6 or 18,D,J,m,w,u;
        end;elseif E<=10 then
        local E,w=128*(m-128),(S-128)*16384;
        local R=E+x+w;
        return 9,D,J+3,R,S,u;
    else
        local E=(D*S+x)%256;
        T[100](Q,m,(T[73](E,J,(T[0](h,m+b)))));
        return 5,E,J,m,S,u;
    end;
end,SZ=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=64 then
        local b,w,R,n=J+1,(43+h)%256,724249387,0;
        local v,B,G=T[4],T.ZQ,T[105](m,n+b);
        v(B,n,(T[73](T.jQ[w],G,R)));
        return 17,b,R,T.bQ[w],4,D;elseif Q<=65 then
        local T,Q,m=x[2],x[5],x[4];
        local b,w=T+Q,Q<=0;
        Q,T=b>=m,b<=m;
        m=w and Q or not w and T;
        x[2]=b;
        if m then
            return 91,J,E,h,u,b;
        else
            return 102,J,E,h,u,D;
        end;
    else
        return S<=35 and 119 or 72,J,E,h,u,D;
    end;
end,XZ=function(T,D,h,x,J,u,Q,S,E)
    if E<=102 then
        return 34,S[1],x,h;elseif E<=103 then
        local E,m=128*(h-128)+(D+(u-128)*16384),x+3;
        return 153,S,x,E;
    else
        local D,x,E=1+J,(224+h)%256,0;
        T[4](T.ZQ,0,(T[73](T[105](u,D+0),T.jQ[x],3772834016)));
        D=T.bQ[x];
        return 198,S,T[105](T.ZQ,Q),h;
    end;
end,kQ=function(T,T,D,h,x,J,u)
    if J<=158 then
        return 118,x+1,u,D;elseif J<=159 then
        local J,Q,S=h[5],h[3],h[2];
        local E,m=J+Q,Q<=0;
        Q,J=E>=S,E<=S;
        S=m and Q or not m and J;
        h[5]=E;
        if S then
            return 108,x,u,E;
        else
            return 90,x,u,D;
        end;
    else
        local h=128*(u-128)+T;
        return 118,2+x,h,D;
    end;
end,[22]=string.unpack,[86]=buffer.writef64,fZ=function(T,D,h,x,J,u,Q,S)
    if J<=105 then
        local E=T[0](u,Q+3);
        local T,m,b,w=(D-128)*16384,2097152*(x-128),S-128,128*(E%128);
        local S,R=(E-E%128)*2097152+(m+T+(w+b)),Q+4;
        return 92,S,x;elseif J<=106 then
        local T,J,S=h[1],h[3],h[4];
        local E,m=T+J,J<=0;
        J,T=E>=S,E<=S;
        S=m and J or not m and T;
        h[1]=E;
        if S then
            return 187,D,E;
        else
            return 110,D,x;
        end;
    else
        local T,h=(D-128)*128+(u+16384*(x-128)),3+Q;
        return 92,T,x;
    end;
end,bQ={},_=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if D<=46 then
        if D<=45 then
            local R=T[0](J,h+1);
            return 128<=R and 64 or 125,J,w,h,R,u,m;
        else
            return 159,J,w,h,b,1+u,m;
        end;elseif D<=47 then
        return 84,J,h+128*(w-128),E+2,b,u,m;elseif D<=48 then
        local D=T[0](J,1+h);
        return D<128 and 126 or 149,J,w,h,b,u,D;
    else
        local D=T[0](J,3+h);
        local T,J,E,R=16384*(S-128),(x-128)*2097152,Q-128,D%128*128;
        return 102,(D-D%128)*2097152+E+R+(T+J),w,h+4,b,u,m;
    end;
end,[107]=unpack,rZ=function(T)
    return true,156,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,jZ=function(T,D,h,x,J,u,Q,S)
    if S<=71 then
        if S<=70 then
            local E=T[0](x,3+Q);
            local x,m,b,w=(h-128)*16384,2097152*(u-128),J-128,E%128*128;
            local R=m+((E-E%128)*2097152+(b+x)+w);
            return 127,Q+4,R,u;
        else
            return 161,Q,h,u+1;
        end;elseif S<=72 then
        return 41==J and 122 or 188,Q,h,u;
    else
        local h=T[0](D,1);
        return h>=128 and 172 or 177,Q,h,u;
    end;
end,CZ=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if h<=86 then
        local R,n,v,v,B=1+S,(w+124)%256,0,T[4],T.ZQ;
        local G=T[105](E,R+0);
        v(B,0,(T[73](T.jQ[n],2088533116,G)));
        R=T.bQ[n];
        return 198,(T[52](T.ZQ,b));elseif h<=87 then
        return 231>S and 18 or 82,x;
    else
        local h=(x*Q+D)%256;
        T[100](u,m,(T[73](w,T[0](E,J+m),h)));
        return 61,h;
    end;
end,[80]=bit32.band,[81]=function(T,T,T,T)
    return function(T,D,D)
        local D=T[1];
        local h=T[2];
        return function()
            local T,x,J=2;
            while true do
                if T<=1 then
                    if T<=0 then
                        D[4][D[6]]=x%J;
                        D[4][D[6]]=(166953*D[4][D[6]]+76255927)%268435456;
                        D[4][D[6]]=(238811*D[4][D[6]]+238177605)%268435456;
                        D[4][D[6]],T=(268135*D[4][D[6]]+251537479)%268435456,1;
                    else
                        return;
                    end;elseif T<=2 then
                    D[4][D[6]]=(36277*D[4][D[6]]+128538989)%268435456;
                    D[4][D[6]]=(767161*D[4][D[6]]+248367011)%268435456;
                    h[4][h[6]]=(1*h[4][h[6]]+45987454)%268435456;
                    T,x=3,157989*D[4][D[6]];
                else
                    D[4][D[6]]=(x+60324897)%268435456;
                    D[4][D[6]]=(940891*D[4][D[6]]+178197271)%268435456;
                    D[4][D[6]]=(878055*D[4][D[6]]+150727683)%268435456;
                    T,x,J=0,49521*D[4][D[6]]+203639973,268435456;
                end;
            end;
        end;
    end;
end,dZ=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=0 then
        local b,w,R=E[4],E[2],E[5];
        local n,v=b+w,w<=0;
        b,w=n>=R,n<=R;
        R=v and b or not v and w;
        E[4]=n;
        if R then
            return 48,J,n,D;
        else
            return 21,J,h,D;
        end;elseif Q<=1 then
        return 78,J,h,1+D;
    else
        local J,Q,E=1+S,(16+x)%256,0;
        T[4](T.ZQ,0,(T[73](T[105](m,0+J),269488144,T.jQ[Q])));
        J=T.bQ[Q];
        return 198,T[54](T.ZQ,u),h,D;
    end;
end,[102]=table.clear,[78]=buffer.readstring,O=function(T,D,h,x,J,u,Q,S)
    if u<=25 then
        local u=T[0](Q,h+3);
        local E,m,b,w,R=16384*(D-128),2097152*(x-128),J-128,128*(u%128),2097152*(u-u%128);
        return 84,w+b+(R+(E+m)),4+h,S;
    else
        local h=T[0](Q,x);
        return h>=128 and 38 or 22,D,x,h;
    end;
end,lZ=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=29 then
        if Q<=28 then
            local b=T[0](u,m+1);
            return b<128 and 7 or 1,D,x,J,b;
        else
            return 17,D,x,J,(T[0](D,x+1));
        end;elseif Q<=30 then
        local Q,b=T[0](u,m),m+1;
        T[40](D,x+J,Q,h);
        return 25,D,x,J,h;
    else
        local D,x=S[5][E],S[4];
        local J=D+1;
        D=T[0](x,J);
        return 128>D and 13 or 29,x,J,D,h;
    end;
end,eZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if n<=15 then
        D(x,E,(Q(h,b,S)));
        local D=1;
        T[100](T.ZQ,D,(T[73](h,(S*u+J)%256,(T[0](R,D+m)))));
        return 198,(T[95](T.ZQ,w));elseif n<=16 then
        return 41>=E and 32 or 80,u;
    else
        T[4](T.ZQ,R,(T[73](T[105](w,R+h),u,T.jQ[J])));
        local D,D=T.bQ[J],T.ZQ;
        local h,x=T[52](D,m),T[52](D,4);
        return 198,(T[15](h,x));
    end;
end,[1]=buffer.readi8,v=function(T,D,h,x,J,u,Q,S,E,m,b)
    if u<=148 then
        if u<=147 then
            local w=(S-128)*128+E;
            return 106,J+2,w,Q,b,h,x;
        else
            local E=128*(x-128)+D;
            return 12,J+2,S,Q,b,h,E;
        end;elseif u<=149 then
        local D=T[0](m,2+J);
        return D>=128 and 89 or 98,J,S,Q,b,D,x;elseif u<=150 then
        local D=T[0](m,J);
        return D>=128 and 114 or 131,J,S,Q,D,h,x;
    else
        local D=T[0](m,2+J);
        return 128>D and 97 or 107,J,S,D,b,h,x;
    end;
end,YZ=function(T,D,h,x,J,u,Q,S)
    if x<=17 then
        if x<=16 then
            local E=(J-128)*128+u;
            return 12,h,S+2,E;
        else
            return u>=128 and 4 or 16,h,S,J;
        end;elseif x<=18 then
        return 30,h+1,S,J;
    else
        local x,E,m,b=T[0](D,3+S),(J-128)*16384,2097152*(u-128),Q-128;
        local T=x%128*128+2097152*(x-x%128)+m+E+b;
        return 12,h,4+S,T;
    end;
end,vZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if w<=133 then
        return 155,m,1,h,S,u,D,E,R,n,Q;elseif w<=134 then
        local w,v,B=(S+9)%256,T[85](h),h-h%4;
        local G,_=B-1,4+0;
        return 181,{0-_,m,nil,_,G+0},J,h,w,9,21,155,v,151587081,B;
    else
        local h=T[0](x,1+b);
        return h>=128 and 5 or 157,m,J,h,S,u,D,E,R,n,Q;
    end;
end,a=function(T,D,h,x,J,u,Q,S,E,m,b,w)
    if E<=71 then
        if E<=70 then
            return 103,S,J+(Q-128)*128,2,m,D,h,b,u;
        else
            local R=w+(h-128)*128;
            return 136,S,Q+2,J,m,D,R,b,u;
        end;elseif E<=72 then
        local w=b-36878;
        local R,n,v=T[117](w),T[117](w),1+0;
        return 161,{S,1-v,nil,w+0,v},Q,J,m,D,h,R,n;elseif E<=73 then
        return 155,S,Q,J,128*(m-128)+D,D,h,b,u;
    else
        local D=T[0](x,Q+1);
        return 128<=D and 92 or 5,S,Q,J,m,D,h,b,u;
    end;
end,[2]=bit32.rshift,TZ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if u<=82 then
        if u<=80 then
            return 64>=m and 84 or 95,R,h,w;elseif u<=81 then
            n(S,m,(D(J,Q,R)));
            local D=1;
            T[100](T.ZQ,D,(T[73]((h*Q+w)%256,R,(T[0](x,b+D)))));
            return 198,R,T[50](T.ZQ,E),w;
        else
            local D;
            h[w],D=T[105](n,E),4+E;
            return 55,D,h,w;
        end;elseif u<=83 then
        local T,D=128*(w-128)+E,R+2;
        return 92,R,h,T;elseif u<=84 then
        return 64>m and 86 or 116,R,h,w;
    else
        local T=1+R;
        return 92,R,h,w;
    end;
end,C=function(T,D,h,x,J,u,Q,S,E)
    if D<=83 then
        local m=(u-128)*128;
        local b=h+(S-128)*16384+m;
        return 136,Q,3+J,E,x,b;elseif D<=84 then
        local D=T[0](Q,J);
        return 128<=D and 45 or 134,Q,J,D,x,u;
    else
        local D=T[0](Q,2+J);
        if D<128 then
            return 105,D,J,E,x,u;
        else
            return 49,Q,J,E,D,u;
        end;
    end;
end,[68]=getmetatable,s=function(T,...)
    return(...)();
end,M=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n)
    if R<=11 then
        if R<=10 then
            local v,B=128*(J-128),16384*(S-128);
            local G=h+v+B;
            return 101,b,n+3,m,Q,G;
        else
            local h=T[0](u,2+n);
            return 128<=h and 144 or 83,b,n,m,h,J;
        end;elseif R<=12 then
        S[w]=x;
        return 161,b,n,m,Q,J;elseif R<=13 then
        local h=T[0](u,0);
        return h>=128 and 80 or 100,nil,h,m,Q,J;
    else
        local h=T[0](u,n+3);
        local T,x,u,S=16384*(m-128),2097152*(E-128),D-128,h%128*128;
        local D=2097152*(h-h%128)+(T+(x+S+u));
        return 52,b,n+4,D,Q,J;
    end;
end,NQ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R,n,v)
    if S<=189 then
        local B,G,_,M=T[26],(x+139)%256,T[85](b),b-b%4;
        local x,k=M-1,4+0;
        return 11,{nil,Q,0-k,k,x+0},h,b,D,G,139,B,21,155,_,2341178251,M;elseif S<=190 then
        local x=T[0](w,1+h);
        return x>=128 and 124 or 130,Q,h,b,x,w,v,J,m,u,R,E,n;
    else
        local T=(b-128)*128+D;
        return 152,Q,2+h,T,D,w,v,J,m,u,R,E,n;
    end;
end,[7]=function(T,T)
    return function(T,T,D,D,D)
        local D=T[1];
        local h=T[2];
        return function()
            local T=0;
            while true do
                if T<=0 then
                    D[4][D[6]](h[4][h[6]]);
                    T=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,o=function(T)
    return true,31,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,T=function(T,D,h,x,J,u,Q,S)
    if h<=81 then
        local h=T[0](x,J+3);
        local E,m,b,w=(S-128)*16384,2097152*(Q-128),u-128,128*(h%128);
        local u=2097152*(h-h%128)+(b+w)+(m+E);
        return 150,J+4,D,u;
    else
        local D=T[0](x,1+J);
        return D<128 and 147 or 129,J,D,S;
    end;
end,[95]=buffer.readi16,y=function(T,D,h,x,J,u,Q,S,E,m)
    if u<=108 then
        local b=T[0](x,E+2);
        return b>=128 and 86 or 44,E,Q,b,J;elseif u<=109 then
        local T=(J-128)*128+S;
        return 150,2+E,Q,h,T;
    else
        local T=D+((Q-128)*128+16384*(m-128));
        return 106,E+3,T,h,J;
    end;
end,[29]=vector.create,QZ=function(T,D,h,x,J,u)
    if u<=92 then
        local Q,S=T[117](D),1+0;
        return 93,{1-S,D+0,S,x,nil},J,Q,D;elseif u<=93 then
        local T,u,Q=x[1],x[3],x[2];
        local S,E=T+u,u<=0;
        T,u=S>=Q,S<=Q;
        Q=E and T or not E and u;
        x[1]=S;
        if Q then
            return 129,x,J,h,S;
        else
            return 9,x,J,h,D;
        end;
    else
        return 46,x,J+1,h,D;
    end;
end,CQ=function(T,D,h,x)
    local J,u,Q=1,x,h;
    while true do
        if J<=0 then
            return 1,u;
        else
            h=u[-1][Q];
            x=T:TQ(D[1][h],D[2],h,u[-2]);
            u[Q]=x;
            J,u=0,x;
        end;
    end;
    return 0;
end,xQ=function(T,D,h,x,J,u,Q,S)
    if x<=15 then
        local E=T[0](D,2+S);
        return 128<=E and 16 or 8,S,h,u,E;elseif x<=16 then
        local x,E,m,b=T[0](D,3+S),16384*(u-128),2097152*(J-128),Q-128;
        local J=128*(x%128)+(m+2097152*(x-x%128))+(E+b);
        return 27,4+S,h,J,Q;
    else
        local h=T[0](D,S+1);
        return 128<=h and 21 or 33,S,h,u,Q;
    end;
end,j=function(T,D,h,x,J,u)
    if x<=75 then
        local Q=T[0](J,D);
        return 128>Q and 158 or 9,D,u,Q;elseif x<=76 then
        return 106,D+1,u,h;
    else
        local x=T[0](J,2);
        return x>=128 and 53 or 88,D,x,h;
    end;
end,iQ=function(T,D,h,x,J,u,Q,S,E,...)
    if D<=19 then
        if D<=18 then
            local m=T[0](x,3+Q);
            local b,w,R,n,v=(u-128)*16384,2097152*(J-128),S-128,m%128*128,m%128;
            local B=(m-v)*2097152;
            m=R+(n+b+B+w);
            return 22,h,x,Q+4,E,m,S;
        else
            local m=128*(u-128)+(16384*(J-128)+S);
            return 22,h,x,Q+3,E,m,S;
        end;elseif D<=20 then
        local D=h[5];
        T.k=...;
        local J,m=T.k,T[115];
        local b=T[0](J,m);
        return b>=128 and 17 or 5,D,J,m,{},b,S;
    else
        local D=T[0](x,Q+2);
        return D>=128 and 18 or 19,h,x,Q,E,u,D;
    end;
end,[74]=setmetatable,[52]=buffer.readf32,[58]=function(T,T,T)
    return function(T,D)
        local D=T[1];
        local h=T[2];
        local x=T[3];
        local J=T[4];
        local u=T[5];
        return function()
            local T=0;
            while true do
                if T<=0 then
                    D[4][D[6]]=true;
                    local D=h[4][h[6]][nil];
                    x[4][x[6]](242554939,4);
                    J[4][J[6]]=18731800;
                    u[4][u[6]]();
                    T=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[66]=string.match,U=function(T,D,h,x,J,u,Q)
    if D<=32 then
        local S=T[0](J,x+1);
        return 128>S and 71 or 11,Q,S,u;elseif D<=33 then
        local D=T[0](J,2+x);
        return D>=128 and 81 or 69,Q,h,D;
    else
        local D=T[0](J,x+2);
        return 128<=D and 78 or 39,D,h,u;
    end;
end,AZ=function(T,D,h,x,J,u,Q,S)
    if u<=6 then
        return 212<h and 109 or 30,S,J;elseif u<=7 then
        local h=T[0](D,2+Q);
        return h>=128 and 175 or 112,S,h;
    else
        local h=T[0](D,1+x);
        return 128>h and 191 or 76,h,J;
    end;
end,[92]=tonumber,J=function(T,D,h,x,J,u,Q,S,E,m,b)
    if u<=56 then
        if u<=55 then
            local w=T[0](Q,3+x);
            local T,Q,R,n,v=16384*(E-128),(h-128)*2097152,m-128,128*(w%128),w%128;
            local h=(w-v)*2097152;
            v=T+(Q+R)+(h+n);
            return 116,J,b,4+x,v;
        else
            return 7,J[1],b,x,E;
        end;elseif u<=57 then
        local T=(b-128)*128;
        return 113,J,D+(16384*(x-128)+T),3+S,E;elseif u<=58 then
        return 113,J,128*(b-128)+x,2+S,E;
    else
        return 119,J[2],b,x,E;
    end;
end,KZ=function(T,D,h,x,J,u,Q,S,E)
    if Q<=127 then
        local m=T[78](u,D,h);
        E[J]=m;
        return 198,S,m,x;elseif Q<=128 then
        local u,Q=T.bQ[E],4;
        T[4](T.ZQ,Q,(T[73](T[105](x,h+Q),J,T.jQ[u])));
        Q=T.bQ[u];
        return 198,S,T[3](T.ZQ,D),x;
    else
        local D,h=T[117](J),1+0;
        return 106,{1-h,nil,h,J+0,S},E,D;
    end;
end,F=function(T,D,h,x,J,u,Q,S)
    if Q<=128 then
        if Q<=127 then
            return 41,J+1,S,x;
        else
            local E,m,b=h[4],h[5],h[3];
            local w,R=E+m,m<=0;
            E,m=w>=b,w<=b;
            b=R and E or not R and m;
            h[4]=w;
            if b then
                return 75,J,S,w;
            else
                return 40,J,S,x;
            end;
        end;elseif Q<=129 then
        local h=T[0](u,J+2);
        return h<128 and 110 or 104,J,h,x;elseif Q<=130 then
        local T=D+(x-128)*128;
        return 120,2+J,S,T;
    else
        return 116,1+J,S,x;
    end;
end,aQ=function(T,D)
    local h={[2]=D};
    local D,x=T:nZ(h);
    if D==1 then
        return x;
    end;
end,[77]=function(T,D,D)
    return function(D,D,D)
        local h=D[1];
        local x=D[2];
        return function(D,J,u)
            local Q,S=29;
            local E,m,b,w,R,n,v,B,G,_,M,k=D,J,u;
            while true do
                D=nil;
                if Q<=14 then
                    if Q<=6 then
                        if Q<=2 then
                            if Q<=0 then
                                J,u=T[0](G,b),b+1;
                                T[40](w,R+n,J,v);
                                Q=15;elseif Q<=1 then
                                local J,u=n-1,1+0;
                                local K=M-u;
                                local N={J+0,u,nil,K,S};
                                Q,S=11,N;
                            else
                                local J=T[0](G,b+2);
                                Q,_=J<128 and 28 or 30,J;
                            end;elseif Q<=4 then
                            if Q<=3 then
                                Q,n,b=23,(n-128)*128+(v-128)*16384+B,b+3;
                            else
                                local J=T[0](w,R+2);
                                Q,B=J<128 and 9 or 10,J;
                            end;elseif Q<=5 then
                            Q,b=0,b+1;
                        else
                            Q,b=23,b+1;
                        end;elseif Q<=10 then
                        if Q<=8 then
                            if Q<=7 then
                                local J=T[0](G,b+3);
                                Q,n,b=23,(n-128)*16384+(v-128)*2097152+(B-128)+J%128*128+(J-J%128)*2097152,b+4;
                            else
                                local J=T[0](G,b+1);
                                Q,B=J<128 and 12 or 2,J;
                            end;elseif Q<=9 then
                            Q,n,R=16,(n-128)*128+(v-128)*16384+B,R+3;
                        else
                            local J=T[0](w,R+3);
                            Q,n,R=16,(n-128)*16384+(v-128)*2097152+(B-128)+J%128*128+(J-J%128)*2097152,R+4;
                        end;elseif Q<=12 then
                        if Q<=11 then
                            local J,u,K=S[4],S[2],S[1];
                            local N,d=J+u,u<=0;
                            u,J=N>=K,N<=K;
                            K=d and u or not d and J;
                            S[4]=N;
                            if K then
                                Q,n=25,N;
                            else
                                Q=24;
                            end;
                        else
                            Q,v,b=0,(v-128)*128+B,b+2;
                        end;elseif Q<=13 then
                        local J,u,K=S[4],S[5],S[3];
                        local N,d=J+u,u<=0;
                        J,u=N>=K,N<=K;
                        K=d and J or not d and u;
                        S[4]=N;
                        if K then
                            Q,k=22,N;
                        else
                            Q=20;
                        end;
                    else
                        local J=T[0](G,b+1);
                        Q,v=27,J;
                    end;elseif Q<=22 then
                    if Q<=18 then
                        if Q<=16 then
                            if Q<=15 then
                                return E,m;
                            else
                                local J,u=233,133;
                                D=(b+m)%256;
                                local K,N,d=T[85](n),b*16843009,n-n%4;
                                local V,t=d-1,4+0;
                                local r=0-t;
                                local H={nil,S,V+0,r,t};
                                Q,S,m,v,B,G,_,M=13,H,D,J,u,K,N,d;
                            end;elseif Q<=17 then
                            Q,R=16,R+1;
                        else
                            local J=T[0](w,R+1);
                            Q,v=J<128 and 26 or 4,J;
                        end;elseif Q<=20 then
                        if Q<=19 then
                            Q,n,b=23,(n-128)*128+v,b+2;
                        else
                            local J=S[2];
                            Q,S=1,J;
                        end;elseif Q<=21 then
                        local J=T[0](G,b+2);
                        Q,B=J<128 and 3 or 7,J;
                    else
                        local J,u,M=T[4],T[105](w,R+k),h[4][h[6]][m];
                        J(G,k,(T[73](u,M,_)));
                        D=x[4][x[6]][m];
                        Q,m=13,D;
                    end;elseif Q<=26 then
                    if Q<=24 then
                        if Q<=23 then
                            local h=T[0](G,b);
                            Q,v=h<128 and 5 or 8,h;
                        else
                            local h=S[5];
                            E[6]=T[13](E);
                            local x,J,u=T:JQ(E,G);
                            local M=T[0](G,u);
                            Q,S,E,m,b,n=M<128 and 6 or 14,h,x,J,u,M;
                        end;elseif Q<=25 then
                        D=(v*m+B)%256;
                        T[100](G,n,(T[73](T[0](w,R+n),b,D)));
                        Q,m=11,D;
                    else
                        Q,n,R=16,(n-128)*128+v,R+2;
                    end;elseif Q<=28 then
                    if Q<=27 then
                        Q=v<128 and 19 or 21;
                    else
                        Q,v,b=0,(v-128)*128+(B-128)*16384+_,b+3;
                    end;elseif Q<=29 then
                    local D,h=E[5][m],E[4];
                    local x=D+1;
                    D=T[0](h,x);
                    Q,w,R,n=D<128 and 17 or 18,h,x,D;
                else
                    local D=T[0](G,b+3);
                    Q,v,b=0,(v-128)*16384+(B-128)*2097152+(_-128)+D%128*128+(D-D%128)*2097152,b+4;
                end;
            end;
        end;
    end;
end,b=function(T,D,h,x,J,u,Q,S,E,m)
    if m<=78 then
        local b=T[0](S,3+J);
        local w,R,n,v=(D-128)*16384,(h-128)*2097152,x-128,b%128*128;
        local h=(b-b%128)*2097152+(w+v+R)+n;
        return 24,4+J,Q,h,E;elseif m<=79 then
        local h=u+(E-128)*128;
        return 72,2+J,Q,D,h;
    else
        local h=T[0](S,1);
        return 128>h and 70 or 77,J,h,D,E;
    end;
end,[106]=xpcall,d=function(T)
    return true,13,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[11]=tostring,[103]=buffer.copy,PQ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if D then
        if J<=22 then
            local D,w,R=E-78944,T[0](b,h),1+h;
            Q[7]=0~=w;
            w=T[117](D);
            Q[5]=w;
            local Q=1+0;
            local n=1-Q;
            return 24,{D+0,nil,S,Q,n},R,w,x,m;
        else
            local D=u+128*(m-128);
            return 0,S,h+2,E,x,D;
        end;elseif J<=24 then
        local D,u,Q=S[5],S[4],S[1];
        local w,R=D+u,u<=0;
        u,D=w>=Q,w<=Q;
        Q=R and u or not R and D;
        S[5]=w;
        if Q then
            return 4,S,h,E,w,m;
        else
            return 26,S,h,E,x,m;
        end;elseif J<=25 then
        local D=T[0](b,1+h);
        return D>=128 and 10 or 30,S,h,E,D,m;
    else
        return 3,S[3],h,E,x,m;
    end;
end,dQ=function(T,D,h,x,J,u,Q,S)
    if h<=186 then
        local E=(S-128)*128;
        return 155,(D-128)*16384+u+E,3,u;elseif h<=187 then
        Q[J]=T[73](S,u*J);
        return 106,S,D,u;
    else
        local h,u,u=1+D,0,(155+21*((79+x)%256))%256;
        T[100](T.ZQ,0,(T[73](79,u,(T[0](J,0+h)))));
        return 198,S,D,(T[0](T.ZQ,Q));
    end;
end,q=function(T,D,h,x,J,u,Q,S,E)
    if D<=52 then
        local m=E-36878;
        local b,w,R=T[117](m),T[117](m),1+0;
        return 27,{nil,R,1-R,Q,m+0},S,J,b,w;elseif D<=53 then
        local D=T[0](h,3);
        local m,b,w,R,n=(S-128)*16384,2097152*(J-128),u-128,D%128*128,D%128;
        local u,v=(D-n)*2097152,m+b+(w+R);
        return 103,Q,u+v,4,E,x;
    else
        local D,u=T[105](h,S),S+4;
        local T=D/2;
        if 0==D%2 then
            return 50,Q,u,J,E,T;
        else
            return 99,Q,u,J,T,x;
        end;
    end;
end,gZ=function(T,D,h,x,J,u,Q,S)
    if D<=111 then
        local E=T[0](J,1+u);
        return 128>E and 37 or 171,u,S,x,E;elseif D<=112 then
        local T=Q+((x-128)*128+(h-128)*16384);
        return 134,u,3+S,T,h;
    else
        return 152,1+u,S,x,h;
    end;
end,[123]=string.byte,[125]=string.pack,R=function(T,D,h,x,J,u,Q,S,E)
    if u<=27 then
        local m,b,w=J[3],J[2],J[5];
        local R,n=m+b,b<=0;
        b,m=R>=w,R<=w;
        w=n and b or not n and m;
        J[3]=R;
        if w then
            return 139,D,R,h;
        else
            return 132,D,E,h;
        end;elseif u<=28 then
        local J=T[0](x,Q);
        return J>=128 and 36 or 0,J,E,h;
    else
        local h=T[0](x,2+S);
        return 128<=h and 55 or 35,D,E,h;
    end;
end,[44]=next,[60]=rawget,nQ=function(T,D,h,x,J,u,Q,S,E,m)
    if Q<=180 then
        T[4](D,u,(T[73](T[105](E,J+u),T.jQ[h],m)));
        return 11,x,T.bQ[h],m;elseif Q<=181 then
        local T,D,u=x[1],x[4],x[5];
        local Q,E=T+D,D<=0;
        D,T=Q>=u,Q<=u;
        u=E and D or not E and T;
        x[1]=Q;
        if u then
            return 96,x,h,Q;
        else
            return 44,x,h,m;
        end;
    else
        local T=x[3];
        S[-1]=J;
        return 198,T,h,m;
    end;
end,t=function(T,D,h,x,J,u,Q)
    if Q<=61 then
        if Q<=60 then
            return 128<=h and 33 or 109,x,u,J;
        else
            return 136,x,1+u,J;
        end;elseif Q<=62 then
        return 91,x[1],u,J;elseif Q<=63 then
        return 72,x,1+u,J;
    else
        local h=T[0](D,u+2);
        return 128<=h and 31 or 121,x,u,h;
    end;
end,eQ=function(T,D,h,x,J,u,Q,S)
    if D<=1 then
        if D<=0 then
            local E=T[85](Q);
            T[103](E,0,x,J,Q);
            local m=Q+J;
            h[u]=E;
            T[115]=m;
            return 1,2,T:QQ(h,S,126)(T.n,1183882980,3712633891),J,S;
        else
            return 1,35,x,1+J,S;
        end;elseif D<=2 then
        return 2;
    else
        local D=T[0](x,J);
        return 1,128<=D and 25 or 1,x,J,D;
    end;
end,RZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if S<=32 then
        if S<=30 then
            local w=m+1;
            local R=T[0](J,w);
            return 128>R and 94 or 135,E,w,R,J,Q;elseif S<=31 then
            local w=J+128*(m-128);
            return 127,E,2+b,w,J,Q;
        else
            return D<=9 and 25 or 66,E,b,m,J,Q;
        end;elseif S<=33 then
        return 148,E,b,(m-128)*128+(16384*(Q-128)+D),J+3,Q;elseif S<=34 then
        local S,w=m-1,1+0;
        return 61,{w,nil,h-w,S+0,E},b,m,J,Q;
    else
        local S=(x+u*Q)%256;
        T[100](h,m,(T[73](T[0](J,m+b),S,D)));
        return 141,E,b,m,J,S;
    end;
end,OZ=function(T,D,h,x,J,u,Q,S,E,m,b)
    if h then
        if S<=24 then
            local h,w,R,n=m+1,(222+D)%256,3739147998,0;
            local v,B,G=T[4],T.ZQ,T[105](E,n+h);
            v(B,n,(T[73](T.jQ[w],G,R)));
            return 49,h,R,T.bQ[w],4,Q,J;elseif S<=25 then
            return 7~=Q and 74 or 154,m,b,D,x,Q,J;
        else
            return x>114 and 162 or 50,m,b,D,x,Q,J;
        end;elseif S<=27 then
        local h=T[0](x,b+2);
        if h>=128 then
            return 194,m,b,D,x,h,J;
        else
            return 103,m,b,D,h,Q,J;
        end;elseif S<=28 then
        local h;
        b[D],h=T[105](u,m),m+4;
        return 55,h,b,D,x,Q,J;
    else
        local h=T[0](u,E+1);
        return h<128 and 63 or 38,m,b,D,x,Q,h;
    end;
end,[122]=buffer.writei32,[82]=UDim.new,tQ=function(T,D,h,x)
    local J=T[110];
    J();
    for T,u in D,h,x do
        J(true,T,u);
    end;
end,[16]=string.gmatch,wQ=function(T,D,h,x,J,u,Q,S,E,m,b,w,R)
    if J<=167 then
        local n,v,B,G=T[0](x,3+Q),16384*(w-128),(R-128)*2097152,E-128;
        local x=128*(n%128)+(2097152*(n-n%128)+(B+G)+v);
        return 1,S,m,Q+4,x;elseif J<=168 then
        local x=(m-128)*128+(u+16384*(h-128));
        return 46,3+S,x,Q,w;
    else
        local h,x,J,u=T[0](Q,3+S),(m-128)*16384,(D-128)*2097152,b-128;
        local T=h%128*128+(J+((h-h%128)*2097152+x+u));
        return 189,S+4,T,Q,w;
    end;
end},{}):hQ(...);