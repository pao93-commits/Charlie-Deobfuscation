return setmetatable({j={64600,1946669050,2726156711,2097604273,1363168997,295807652,3255500999,3948687574,1269346499},I=function(w,w)
    w[2]=nil;
    return true,44,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,V=function(w,S,K,I,h,v,L,M,F,C,o)
    if K<=152 then
        if K<=151 then
            local c=M-128;
            local X,u=o*128+c,2+S;
            return 76,L[1],L[2],h,I,u,X,F;
        else
            local c,X,u=v[2],v[5],v[3];
            local x,R=c+X,X<=0;
            local c,j,n=not R,x>=u,x<=u;
            X=R and j or c and n;
            v[2]=x;
            if X then
                return 114,L[1],L[2],h,I,S,x,F;
            else
                return 107,L[1],L[2],h,I,S,M,F;
            end;
        end;elseif K<=153 then
        local v=w[35](C,2+S);
        return not(v>=128)and 108 or 15,L[1],L[2],h,I,S,M,v;elseif K<=154 then
        h[M]=o;
        h[4]=I;
        local K=w[35](C,S);
        return not(K<128)and 34 or 126,L[1],L[2],h,K,S,M,F;
    else
        local w,K=I-128+S*128,h+2;
        return 9,L[1],L[2],K,w,S,M,F;
    end;
end,[77]=coroutine.isyieldable,[26]=setmetatable,OP=function(w,S,K,I,h,v,L,M,F,C,o)
    if M<=38 then
        local M=1+h;
        local c=w[35](S,M);
        return not(c<128)and 202 or 85,M,c;
    else
        local M=C%256;
        w[84](K,o,(w[104](M,h,(w[35](S,v+o)))));
        local C,o=7,(I+F*M)%256;
        w[84](K,C,(w[104](w[35](S,v+C),o,h)));
        return 98,w[113](w[15](K,L),(w[15](K,4))),h;
    end;
end,[23]=vector.create,[51]=buffer.fill,rP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u,x,R)
    if X<=97 then
        if X<=96 then
            w[84](F,v,(w[104](w[35](c,v+K),u,L)));
            local j,n=2,(R+x*u)%256;
            w[84](F,j,(w[104](w[35](c,K+j),n,L)));
            j=3;
            return 191,I,j,(n*x+R)%256,w[84],w[35],j+K;
        else
            local x,j=c-128,128*(R-128);
            local n,U=I*16384+j+x,3+L;
            return 173,n,v,u,M,C,h;
        end;elseif X<=98 then
        o[S]=K;
        return 30,I,v,u,M,C,h;
    else
        w[84](F,v,(w[104](w[35](I,v+K),L,u)));
        local S,v=2,(R+u*c)%256;
        w[84](F,S,(w[104](w[35](I,S+K),L,v)));
        S=3;
        return 115,I,S,(R+v*c)%256,w[84],w[35](I,K+S),h;
    end;
end,[43]=rawset,PQ=function(w,...)
    local S,K=w:BP(...);
    if S==1 then
        return K;
    end;
end,[112]=table.create,nQ=function(w,S,K,I,h,v,L,M,F,C)
    if C<=127 then
        if C<=126 then
            local o=I+1;
            local c=w[35](K,o);
            return not not(c>=128)and 167 or 146,L,S,o,c,F;
        else
            local o,c,X,u=L[1],v(M),w[82],h+I;
            local v=w[35](K,u);
            return v<128 and 44 or 228,o,c,X,u,v;
        end;elseif C<=128 then
        local v=w[35](F,S+1);
        return not(v<128)and 104 or 84,L,S,I,v,F;
    else
        local v,M,M=w[35](K,S),1+S,w[92](I);
        w[51](M,0,v);
        return 98,L,M,I,h,F;
    end;
end,r=function(w,S,K,I,h,v,L,M,F,C,o)
    if S then
        if o<=156 then
            local S=C-128;
            local c,X=128*I+S,2+h;
            return 136,F[1],F[2],K,X,c,I;elseif o<=157 then
            local S=K-128;
            local c,X=128*(C-128)+16384*I+S,3+h;
            return 11,F[1],F[2],c,X,C,I;
        else
            K[I]=v;
            return 57,F[1],F[2],K,h,C,I;
        end;elseif o<=159 then
        local S,v,c=M[5],M[3],M[2];
        local X,u=S+v,v<=0;
        local S,x,R=not u,X>=c,X<=c;
        v=u and x or S and R;
        M[5]=X;
        if v then
            return 118,F[1],F[2],K,h,C,X;
        else
            return 47,F[1],F[2],K,h,C,I;
        end;elseif o<=160 then
        local S=K-128+h*128;
        return 48,F[1],F[2],S,2,C,I;
    else
        local S=w[35](L,h);
        return not(S>=128)and 105 or 142,F[1],F[2],K,h,13,S;
    end;
end,[116]=bit32.rshift,ZP=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if h<=77 then
        w[84](K,L,(w[104](w[35](M,L+I),C,F)));
        local h,u=2,(S*F+X)%256;
        w[84](K,h,(w[104](C,w[35](M,I+h),u)));
        h=3;
        return 49,C,S,h,(X+S*u)%256,w[84],(w[35](M,I+h));
    else
        local K,I,h,u=w[35](v,C+3),S-128,128*(M-128),(X-128)*16384;
        local w=I+(2097152*K+(h+u));
        return 217,C+4,w,L,F,o,c;
    end;
end,y=function(w,S,K,I,h,v,L,M,F,C)
    if F<=32 then
        local F,o=w[10](C,h),h+4;
        local c,X,u,x=w[10](C,o),4+o,v-v%1,1+0;
        return 106,{S,u-x,nil,F+0,x},L[1],L[2],M,F,c,X;
    else
        local M,F=w[112](v),w[112](v);
        K[8]=M;
        K[14]=F;
        F=1+0;
        local w=1-F;
        return 78,{S,nil,v+0,F,w},L[1],L[2],M,h,v,I;
    end;
end,[10]=buffer.readu32,FP=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if L<=82 then
        if L<=81 then
            local u,x,R=w[35](v,3+M),K-128,(X-128)*128;
            local j=(C-128)*16384+2097152*u+(R+x);
            return 177,4+M,j;
        else
            S(h,c,(w[104](o(C,M+c),F,K)));
            local S,o=11,(X*F+I)%256;
            w[84](h,S,(w[104](K,w[35](C,S+M),o)));
            return 98,w[28](w[15](h,v),w[15](h,4),(w[15](h,8))),K;
        end;elseif L<=83 then
        local S=w:C(X,M);
        w[v]=S;
        return 87,S,K;
    else
        local w=K-128+X*128;
        return 177,2+M,w;
    end;
end,[38]=buffer.readi32,[39]=bit32.bnot,gQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if L<=168 then
        if L<=167 then
            local x=w[35](F,u+1);
            return not(x>=128)and 227 or 46,c,u,v,x,F,C,I,h,o,X,S,M;
        else
            local x,R,j,n,U,N=1+u,9,251,(c+128)%256,w[92](8),0;
            local E=(R*n+j)%256;
            w[84](U,N,(w[104](128,w[35](F,x+N),E)));
            return 190,x,128,R,K,F,j,U,1,(R*E+j)%256,w[84],S,M;
        end;elseif L<=169 then
        local L,x,R,j,n,U=1+u,9,251,(c+255)%256,w[92](4),0;
        local N=(R+x*j)%256;
        w[84](n,U,(w[104](N,255,(w[35](K,L+U)))));
        U=1;
        return 71,L,255,v,K,x,R,n,U,(R+N*x)%256,w[84],w[35],U+L;
    else
        w[K]=nil;
        return 98,c,u,v,K,F,C,I,h,o,X,S,M;
    end;
end,BQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if c<=157 then
        if c<=156 then
            M(F,o,(w[104](L,X)));
            local M,X=7,(L*K+S)%256;
            w[84](F,M,(w[104](h,w[35](C,M+I),X)));
            M=8;
            local u=(S+K*X)%256;
            w[84](F,M,(w[104](h,u,(w[35](C,I+M)))));
            return 1,h,K,C,9,(u*K+S)%256;
        else
            local M,F,X,u=w[35](v,3+h),K-128,128*(C-128),16384*(S-128);
            local S=2097152*M;
            M=F+X+(S+u);
            return 68,h+4,M,C,o,L;
        end;elseif c<=158 then
        local S=1+h;
        return 185,h,K,C,o,L;
    else
        local S=w[35](v,2+I);
        return not(S<128)and 74 or 64,h,K,S,o,L;
    end;
end,SQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if u<=153 then
        if u<=152 then
            local x,R=c[5],1+c[6][L];
            local c=w[35](x,R);
            return 128>c and 20 or 21,I,L,x,R,c,X,S,C,o;
        else
            local c=w[35](F,v+1);
            if not(128>c)then
                return 214,I,L,v,F,h,c,S,C,o;
            else
                return 184,I,L,v,c,h,X,S,C,o;
            end;
        end;elseif u<=154 then
        return 98,I[4],h(S),v,F,h,X,S,C,o;
    else
        o(M,S,K);
        local S,K=4,(h*C+X)%256;
        w[84](M,S,(w[104](K,v,(w[35](F,L+S)))));
        S=5;
        local C=(K*h+X)%256;
        w[84](M,S,(w[104](C,v,(w[35](F,L+S)))));
        return 139,I,L,v,F,h,X,6,h*C+X,256;
    end;
end,N=function(w,S,K,I,h,v,L,M)
    if I<=15 then
        local F,C,o,c=w[35](M,3+K),v-128,(S-128)*128,16384*(h-128);
        local X=2097152*F;
        local F,u=C+c+(X+o),4+K;
        return 87,L[1],L[2],u,F;elseif I<=16 then
        local I,F,C,o=w[35](M,K+3),v-128,128*(S-128),16384*(h-128);
        local c=2097152*I;
        local I,X=C+o+c+F,K+4;
        return 135,L[1],L[2],X,I;
    else
        local I,F,C,o=w[35](M,3+K),v-128,(S-128)*128,(h-128)*16384;
        local w,S=I*2097152+o+(C+F),K+4;
        return 163,L[1],L[2],S,w;
    end;
end,[106]=coroutine.create,[86]=string.format,H=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if L<=76 then
        if L<=75 then
            local X=w[35](o,1+h);
            return not not(128<=X)and 70 or 24,c[1],c[2],h,v,F,X;
        else
            C[M]=v;
            return 103,c[1],c[2],h,v,F,S;
        end;elseif L<=77 then
        local M=F-128;
        local C,X=(S-128)*128+16384*I+M,3+h;
        return 135,c[1],c[2],X,v,C,S;elseif L<=78 then
        local I,L,M=K[5],K[4],K[3];
        local C,X=I+L,L<=0;
        local L,u,x=not X,C>=M,C<=M;
        I=X and u or L and x;
        K[5]=C;
        if I then
            return 109,c[1],c[2],h,C,F,S;
        else
            return 65,c[1],c[2],h,v,F,S;
        end;
    else
        local S=w[35](o,1+h);
        return 128>S and 133 or 3,c[1],c[2],h,v,F,S;
    end;
end,[94]=function(w,w,w,S,S,S)
    return function()
        local S=8;
        while true do
            if S<=4 then
                if S<=1 then
                    if S<=0 then
                        w[1][5][w[1][4]]=(924635*w[1][5][w[1][4]]+40833433)%268435456;
                        w[1][5][w[1][4]]=(551077*w[1][5][w[1][4]]+5562091)%268435456;
                        w[1][5][w[1][4]]=(640947*w[1][5][w[1][4]]+236074799)%268435456;
                        w[1][5][w[1][4]],S=(1026949*w[1][5][w[1][4]]+211239905)%268435456,1;
                    else
                        w[1][5][w[1][4]]=(210537*w[1][5][w[1][4]]+175047501)%268435456;
                        w[1][5][w[1][4]]=(286905*w[1][5][w[1][4]]+56923169)%268435456;
                        w[1][5][w[1][4]]=(238325*w[1][5][w[1][4]]+260341579)%268435456;
                        w[1][5][w[1][4]],S=(689721*w[1][5][w[1][4]]+89471705)%268435456,9;
                    end;elseif S<=2 then
                    w[1][5][w[1][4]]=(153203*w[1][5][w[1][4]]+237833595)%268435456;
                    w[1][5][w[1][4]]=(517221*w[1][5][w[1][4]]+51618477)%268435456;
                    w[1][5][w[1][4]]=(569483*w[1][5][w[1][4]]+33598261)%268435456;
                    w[1][5][w[1][4]],S=(856583*w[1][5][w[1][4]]+98603379)%268435456,0;elseif S<=3 then
                    w[1][5][w[1][4]]=(178171*w[1][5][w[1][4]]+218581709)%268435456;
                    w[1][5][w[1][4]]=(263533*w[1][5][w[1][4]]+16879169)%268435456;
                    w[1][5][w[1][4]]=(107239*w[1][5][w[1][4]]+192604031)%268435456;
                    w[1][5][w[1][4]],S=(815559*w[1][5][w[1][4]]+80993771)%268435456,10;
                else
                    w[1][5][w[1][4]]=(214063*w[1][5][w[1][4]]+28390591)%268435456;
                    w[1][5][w[1][4]]=(121099*w[1][5][w[1][4]]+149704197)%268435456;
                    w[1][5][w[1][4]]=(45577*w[1][5][w[1][4]]+143523749)%268435456;
                    w[1][5][w[1][4]],S=(732331*w[1][5][w[1][4]]+152922341)%268435456,6;
                end;elseif S<=7 then
                if S<=5 then
                    w[1][5][w[1][4]]=(525219*w[1][5][w[1][4]]+246906497)%268435456;
                    w[1][5][w[1][4]]=(371333*w[1][5][w[1][4]]+76395983)%268435456;
                    w[1][5][w[1][4]]=(82435*w[1][5][w[1][4]]+48376935)%268435456;
                    w[1][5][w[1][4]],S=(711129*w[1][5][w[1][4]]+28688229)%268435456,3;elseif S<=6 then
                    return;
                else
                    w[1][5][w[1][4]]=(362765*w[1][5][w[1][4]]+68341137)%268435456;
                    w[1][5][w[1][4]]=(275611*w[1][5][w[1][4]]+168715859)%268435456;
                    w[1][5][w[1][4]]=(697453*w[1][5][w[1][4]]+199149763)%268435456;
                    w[1][5][w[1][4]],S=(316007*w[1][5][w[1][4]]+237840007)%268435456,4;
                end;elseif S<=8 then
                w[1][5][w[1][4]]=(491013*w[1][5][w[1][4]]+42343197)%268435456;
                w[1][5][w[1][4]]=(976749*w[1][5][w[1][4]]+172492045)%268435456;
                w[1][5][w[1][4]]=(261683*w[1][5][w[1][4]]+188439153)%268435456;
                w[1][5][w[1][4]],S=(788429*w[1][5][w[1][4]]+48389799)%268435456,2;elseif S<=9 then
                w[1][5][w[1][4]]=(11049*w[1][5][w[1][4]]+80527639)%268435456;
                w[1][5][w[1][4]]=(693205*w[1][5][w[1][4]]+244920927)%268435456;
                w[1][5][w[1][4]]=(954433*w[1][5][w[1][4]]+62893057)%268435456;
                w[1][5][w[1][4]],S=(700013*w[1][5][w[1][4]]+29074747)%268435456,5;
            else
                w[1][5][w[1][4]]=(195191*w[1][5][w[1][4]]+220960745)%268435456;
                w[1][5][w[1][4]]=(950983*w[1][5][w[1][4]]+33731605)%268435456;
                w[1][5][w[1][4]]=(220505*w[1][5][w[1][4]]+31091639)%268435456;
                w[1][5][w[1][4]],S=(510109*w[1][5][w[1][4]]+244398993)%268435456,7;
            end;
        end;
    end;
end,pP=true,[31]=function(w,S,S,S,K,K,K)
    local K,I,h,v,L,M,F,C,o,c,X,u,x,R,j,n,U,N,E,Q,t,y,B,W,V,b=w[112],w[27],w[41],w[104],w[67],w[116],w[39],w[109],w[90],w[70],w[81],w.p,w[35],w[84],0;
    while true do
        if j<=0 then
            n=S[16];
            U=S[8];
            local s=S[15];
            N=S[6];
            E=S[9];
            Q=S[7];
            t=S[14];
            y=S[13];
            B=S[12];
            W=S[11];
            V=S[10];
            j,b=1,function(...)
                local j,s,A,r,k,d;
                local f,Z,q=N,Q,K(y);
                I();
                if Z==142 then
                    while true do
                        local I=B[f];
                        if I>=6 then
                            if I<9 then
                                if I<7 then
                                    f=(v(V[f],(h(Z,127))));elseif I~=8 then
                                    q[v(U[f],(h(v(Z,f),127)))]=v(V[f],(h(v(Z,20),127)));
                                else
                                    d,s,k=V[f],U[f],W[f];
                                    A=d<16384 and 7 or(d<2097152 and 14 or 21);
                                    r,j=h(d,L(1,A)-1),M(d,A);
                                    local N,Q,y=U,w:gP(s),w:gP(d);
                                    N[f]=w:gP(v(Q,68)+w:AP(795604208,4294967295)+(w:AP(3499363088,y)+w:AP(3499363088,(F(y)))));
                                    N,Q=W,w:gP(k);
                                    N[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,Q)+(w:AP(2147483648,59)+w:AP(2147483647,(F((v(Q,59)))))));
                                    Q,N,y=V,w:gP(r),w:gP(j);
                                    Q[f]=w:gP(v(N,67)+w:AP(1039521188,4294967295)+(w:AP(3255446108,y)+w:AP(3255446108,(F(y)))));
                                    N,Q,y=B,w:gP(j),w:gP(d);
                                    N[f]=w:gP(v(Q,110)+w:AP(228154421,4294967295)+(w:AP(4066812875,y)+w:AP(4066812875,(F(y)))));
                                    f-=1;
                                end;elseif I>=10 then
                                if I~=11 then
                                    q[U[f]]=q[v(V[f],(h(v(f,Z,B[f]),127)))];
                                else
                                    q[B[f+3]]=q[B[f+1]];
                                    q[B[f+2]]=q[V[f+1]];
                                    q[V[f+3]]=q[U[f+2]];
                                    q[W[f+1]]=q[V[f+2]];
                                    q[U[f]]=q[U[f+3]];
                                    q[V[f]]=q[W[f+3]];
                                    q[W[f]]=q[U[f+1]];
                                    f+=3;
                                end;
                            else
                                Z,f=v(W[f],(h(v(B[f],29),127))),V[f]+1;
                                break;
                            end;elseif I<3 then
                            if I>=1 then
                                if I~=2 then
                                    f=q[v(V[f],(h(v(Z,37,B[f]),127)))];
                                else
                                    d=U[f]+1;
                                    for N=1,V[f],1 do
                                        s=h(v(W[f],N),127);
                                        U[d]=v(U[d],s);
                                        W[d]=v(W[d],s);
                                        V[d]=v(V[d],s);
                                        B[d]=v(B[d],s);
                                        d+=1;
                                    end;
                                    B[f]=4;
                                end;
                            else
                                d,s,k=U[f],V[f],W[f];
                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                r,j=h(k,L(1,A)-1),M(k,A);
                                local N,Q,y=U,w:gP(d),w:gP(s);
                                N[f]=w:gP(v(Q,65)+w:AP(131576466,4294967295)+(w:AP(4163390830,y)+w:AP(4163390830,(F(y)))));
                                N,y,Q=W,w:gP(r),w:gP(d);
                                N[f]=w:gP(v(y,47)+w:AP(2755090772,4294967295)+(w:AP(1539876524,Q)+w:AP(1539876524,(F(Q)))));
                                N,y=V,w:gP(s);
                                N[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,y)+(w:AP(2147483648,53)+w:AP(2147483647,(F((v(y,53)))))));
                                y,Q,N=B,w:gP(j),w:gP(A);
                                y[f]=w:gP(v(Q,80)+w:AP(1466360404,4294967295)+(w:AP(2828606892,N)+w:AP(2828606892,(F(N)))));
                                f-=1;
                            end;elseif I>=4 then
                            if I==5 then
                                d,s={...},v(U[f],(h(v(B[f],f),127)));
                                C(d,1,v(W[f],(h(f,127))),s,q);
                            end;
                        else
                            d,s,k=W[f],U[f],V[f];
                            A=s<16384 and 7 or(s<2097152 and 14 or 21);
                            r,j=h(s,L(1,A)-1),M(s,A);
                            local I,N,Q=U,w:gP(r),w:gP(d);
                            I[f]=w:gP(v(N,112)+w:AP(247679235,4294967295)+(w:AP(4047288061,Q)+w:AP(4047288061,(F(Q)))));
                            I,N=W,w:gP(d);
                            I[f]=w:gP(w:AP(4287680372,4294967295)+w:AP(7286925,N)+(w:AP(2147483648,107)+(w:AP(2147483647,(F((v(N,107)))))+w:AP(2154770573,(F(N))))));
                            N,I,Q=V,w:gP(k),w:gP(s);
                            N[f]=w:gP(v(I,87)+w:AP(267692587,4294967295)+(w:AP(4027274709,Q)+w:AP(4027274709,(F(Q)))));
                            I,N=B,w:gP(j);
                            I[f]=w:gP(w:AP(15300972,N)+w:AP(15300972,25)+(w:AP(4264365352,(o(25,N)))+w:AP(15300973,(v(N,25)))));
                            f-=1;
                        end;
                        f+=1;
                    end;
                end;
                if Z==179 then
                    while true do
                        local I=U[f];
                        if I<2 then
                            if I==1 then
                                Z,f=v(W[f],80),B[f]+1;
                                break;
                            else
                                d,s,k=V[f],W[f],B[f];
                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                r,j=h(k,L(1,A)-1),M(k,A);
                                local N,Q,y=V,w:gP(d),w:gP(r);
                                N[f]=w:gP(v(Q,44)+w:AP(282311519,4294967295)+(w:AP(4012655777,y)+w:AP(4012655777,(F(y)))));
                                N,y,Q=W,w:gP(s),w:gP(A);
                                N[f]=w:gP(w:AP(414154799,4294967295)+w:AP(4294967295,(F((v(y,0)))))+(w:AP(3880812498,Q)+w:AP(3880812498,(F(Q)))));
                                y,Q,N=B,w:gP(r),w:gP(k);
                                y[f]=w:gP(v(Q,12)+w:AP(710133663,4294967295)+(w:AP(3584833633,N)+w:AP(3584833633,(F(N)))));
                                y,Q,N=U,w:gP(j),w:gP(A);
                                y[f]=w:gP(v(Q,111)+w:AP(219103294,4294967295)+(w:AP(4075864002,N)+w:AP(4075864002,(F(N)))));
                                f-=1;
                            end;elseif I<3 then
                            d,s,k=V[f],B[f],W[f];
                            A=k<16384 and 7 or(k<2097152 and 14 or 21);
                            r,j=h(k,L(1,A)-1),M(k,A);
                            local N,Q=V,w:gP(d);
                            N[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,Q)+(w:AP(2147483648,100)+w:AP(2147483647,(F((v(Q,100)))))));
                            N,Q=W,w:gP(r);
                            N[f]=w:gP(w:AP(647011493,Q)+w:AP(647011493,111)+(w:AP(3000944310,(o(Q,111)))+w:AP(647011494,(v(Q,111)))));
                            local N,Q,y=B,w:gP(s),w:gP(r);
                            N[f]=w:gP(v(Q,21)+w:AP(941588849,4294967295)+(w:AP(3353378447,y)+w:AP(3353378447,(F(y)))));
                            Q,y,N=U,w:gP(j),w:gP(k);
                            Q[f]=w:gP(v(y,56)+w:AP(352197242,4294967295)+(w:AP(3942770054,N)+w:AP(3942770054,(F(N)))));
                            f-=1;elseif I~=4 then
                            d,s,k=W[f],V[f],B[f];
                            A=s<16384 and 7 or(s<2097152 and 14 or 21);
                            r,j=h(s,L(1,A)-1),M(s,A);
                            local I,N=V,w:gP(r);
                            I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,N)+(w:AP(2147483648,6)+w:AP(2147483647,(F((v(N,6)))))));
                            local I,N,Q=W,w:gP(d),w:gP(r);
                            I[f]=w:gP(v(N,66)+w:AP(196847621,4294967295)+(w:AP(4098119675,Q)+w:AP(4098119675,(F(Q)))));
                            Q,I,N=B,w:gP(k),w:gP(j);
                            Q[f]=w:gP(v(I,26)+w:AP(613355191,4294967295)+(w:AP(3681612105,N)+w:AP(3681612105,(F(N)))));
                            U[f]=w:gP(v(w:gP(j),117)+w:AP(214206826,4294967295)+(w:AP(4080760470,117)+w:AP(4080760470,(F(117)))));
                            f-=1;
                        else
                            q[v(V[f],(h(v(Z,U[f]),127)))]=q[v(B[f],(h(v(U[f],f,Z),127)))];
                        end;
                        f+=1;
                    end;
                end;
                if Z==41 then
                    while true do
                        local I=B[f];
                        if I<40 then
                            if I>=20 then
                                if I<30 then
                                    if I>=25 then
                                        if I<27 then
                                            if I~=26 then
                                                d,s,k=U[f],W[f],V[f];
                                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                                r,j=h(k,L(1,A)-1),M(k,A);
                                                local N,Q,y=V,w:gP(r),w:gP(d);
                                                N[f]=w:gP(v(Q,33)+w:AP(84538086,4294967295)+(w:AP(4210429210,y)+w:AP(4210429210,(F(y)))));
                                                N,Q,y=W,w:gP(s),w:gP(r);
                                                N[f]=w:gP(v(Q,11)+w:AP(456782335,4294967295)+(w:AP(3838184961,y)+w:AP(3838184961,(F(y)))));
                                                y,Q=U,w:gP(d);
                                                y[f]=w:gP(v(Q,45)+w:AP(77877566,4294967295)+(w:AP(4217089730,Q)+w:AP(4217089730,(F(Q)))));
                                                Q,N=B,w:gP(j);
                                                Q[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,N)+(w:AP(2147483648,80)+w:AP(2147483647,(F((v(N,80)))))));
                                                f-=1;
                                            else
                                                k=0;
                                                q[B[f+1]]=1;
                                                q[B[f+2]]=B[f+3];
                                                q[V[f+3]]=q[W[f+2]];
                                                q[V[f]]=q[V[f+2]];
                                                d,s=W[f],U[f];
                                                A,r,j=d+k-1,d+s,c(q[d](X(q,d+1,d+s)));
                                                C(j,1,k,d,q);
                                                q[W[f+1]]=q[W[f+3]]==q[U[f+3]];
                                                q[U[f+1]]=U[f+2];
                                                f+=3;
                                            end;elseif I<28 then
                                            q[B[f+2]]=q[B[f+3]][B[f+1]];
                                            q[W[f]]=q[W[f+2]][2];
                                            q[U[f+3]]=q[V[f+2]][4];
                                            q[W[f+1]]=q[U[f]]+q[U[f+1]];
                                            q[W[f+3]]=q[U[f+2]]<=0;
                                            q[V[f+3]]=V[f];
                                            f+=3;elseif I==29 then
                                            q[B[f+2]]=q[B[f+1]][B[f+3]];
                                            q[U[f+3]]=q[W[f+3]][4];
                                            q[U[f+2]]=q[V[f+3]][2];
                                            q[V[f+2]]=q[U[f]]+q[V[f+1]];
                                            q[W[f+2]]=q[W[f+1]]<=0;
                                            q[V[f]]=U[f+1];
                                            f+=3;
                                        else
                                            d=q[B[f+4]];
                                            q[B[f+1]]=d[3];
                                            q[B[f+3]]=d[1];
                                            q[B[f+5]]=q[B[f+6]]%64;
                                            q[U[f+6]]=V[f+6]*q[V[f+5]];
                                            q[U[f+2]]=q[V[f+3]]+1;
                                            q[W[f+6]]=d[U[f]];
                                            q[W[f+5]]=q[V[f]]%128;
                                            q[U[f+4]]=2*q[U[f+1]];
                                            q[W[f+4]]=q[W[f]]-1;
                                            for N=V[f+2],W[f+3],1 do
                                                q[N]=nil;
                                            end;
                                            for N=W[f+2],U[f+5],1 do
                                                q[N]=nil;
                                            end;
                                            q[V[f+1]]=U[f+3];
                                            f+=6;
                                        end;elseif I<22 then
                                        local N=f;
                                        if I==21 then
                                            q[V[N]]=q[v(W[N],(h(N,127)))]==v(U[N],(h(v(N,Z,127),127)));
                                        else
                                            Z,f=W[N],v(V[N],122)+1;
                                            break;
                                        end;elseif I<23 then
                                        q[v(W[f],(h(v(51,Z,B[f]),127)))]=#q[U[f]];elseif I==24 then
                                        q[B[f+1]]=q[B[f+5]]+1;
                                        q[B[f+2]]=q[B[f+3]]%B[f+4];
                                        d=q[V[f+2]];
                                        q[W[f+5]]=q[291+d];
                                        q[V[f+1]]=q[U[f+3]]+q[U[f+2]];
                                        q[V[f+3]]=q[W[f+4]]%256;
                                        q[V[f+5]]=q[U[f+5]+q[W[f+1]]];
                                        q[W[f+2]]=q[291+d];
                                        q[291+d]=q[U[f+4]];
                                        q[V[f]]=U[f+1];
                                        f+=5;
                                    else
                                        q[v(W[f],(h(v(Z,112,B[f]),127)))]=q[v(U[f],(h(v(Z,B[f]),127)))]..q[v(V[f],34)];
                                    end;elseif I>=35 then
                                    if I>=37 then
                                        if I>=38 then
                                            if I~=39 then
                                                q[v(V[f],(h(v(B[f],5),127)))]={};
                                            end;
                                        else
                                            q[v(V[f],(h(v(45,Z),127)))]=q[v(W[f],(h(v(B[f],Z),127)))]%t[f];
                                        end;elseif I==36 then
                                        q[v(U[f],(h(v(B[f],f,Z),127)))]=q[v(V[f],(h(v(f,124),127)))]%q[v(W[f],(h(f,127)))];
                                    else
                                        q[V[f]]=q[v(U[f],(h(v(f,Z,B[f]),127)))]>=v(W[f],(h(v(B[f],f,Z),127)));
                                    end;elseif I<32 then
                                    if I~=31 then
                                        d,s,k=U[f],v(W[f],(h(Z,127))),v(V[f],(h(Z,127)));
                                        A,r=q[d],d+s;
                                        j=q[r];
                                        C(q,d+1,r-1,k+1,A);
                                        C(j,1,j[u],k+s,A);
                                    else
                                        q[B[f+2]]=q[B[f+4]]+q[B[f+3]];
                                        q[B[f+1]]=q[U[f+1]]%256;
                                        q[V[f+3]]=q[U[f+4]+q[W[f]]];
                                        d=q[V[f+2]];
                                        q[V[f]]=q[291+d];
                                        q[291+d]=q[W[f+3]];
                                        q[291+q[W[f+2]]]=q[V[f+1]];
                                        q[V[f+4]]=W[f+1];
                                        f+=4;
                                    end;elseif I>=33 then
                                    if I~=34 then
                                        q[B[f+2]]=q[B[f+4]][B[f+3]];
                                        q[B[f+1]]=q[U[f+3]][4];
                                        q[W[f+3]]=q[W[f]][U[f+4]];
                                        q[W[f+2]]=q[W[f+4]]+q[V[f+1]];
                                        q[W[f+1]]=q[U[f]]<=V[f];
                                        q[U[f+1]]=not q[V[f+4]];
                                        q[U[f+2]]=V[f+3];
                                        f+=4;
                                    else
                                        d,s,k=U[f],V[f],W[f];
                                        A=d<16384 and 7 or(d<2097152 and 14 or 21);
                                        r,j=h(d,L(1,A)-1),M(d,A);
                                        local u,N,Q=V,w:gP(s),w:gP(r);
                                        u[f]=w:gP(v(N,110)+w:AP(113307738,4294967295)+(w:AP(4181659558,Q)+w:AP(4181659558,(F(Q)))));
                                        N,u,Q=W,w:gP(k),w:gP(A);
                                        N[f]=w:gP(v(u,32)+w:AP(256114692,4294967295)+(w:AP(4038852604,Q)+w:AP(4038852604,(F(Q)))));
                                        Q,u,N=U,w:gP(r),w:gP(f);
                                        Q[f]=w:gP(v(u,125)+w:AP(62858179,4294967295)+(w:AP(4232109117,N)+w:AP(4232109117,(F(N)))));
                                        N,Q=B,w:gP(j);
                                        N[f]=w:gP(w:AP(719349233,Q)+w:AP(719349233,96)+(w:AP(2856268830,(h(96,Q)))+w:AP(3575618064,(v(Q,96)))));
                                        f-=1;
                                    end;
                                else
                                    q[v(W[f],(h(v(B[f],81),127)))]=q[v(V[f],(h(B[f],127)))]/U[f];
                                end;elseif I>=10 then
                                if I>=15 then
                                    if I>=17 then
                                        if I>=18 then
                                            if I==19 then
                                                q[v(W[f],(h(v(Z,117),127)))][v(V[f],(h(Z,127)))]=q[v(U[f],(h(v(124,f,B[f]),127)))];
                                            else
                                                q[U[f]]=q[W[f]]%v(V[f],(h(f,127)));
                                            end;
                                        else
                                            d,s,k=W[f],U[f],V[f];
                                            A=d<2097152 and 7 or 14;
                                            r,j=h(d,L(1,A)-1),M(d,A);
                                            local u,N,Q=V,w:gP(k),w:gP(f);
                                            u[f]=w:gP(v(N,80)+w:AP(199051544,4294967295)+(w:AP(4095915752,Q)+w:AP(4095915752,(F(Q)))));
                                            Q,u=W,w:gP(r);
                                            Q[f]=w:gP(v(u,66)+w:AP(880438916,4294967295)+(w:AP(3414528380,u)+w:AP(3414528380,(F(u)))));
                                            N,Q,u=U,w:gP(s),w:gP(j);
                                            N[f]=w:gP(v(Q,63)+w:AP(711234834,4294967295)+(w:AP(3583732462,u)+w:AP(3583732462,(F(u)))));
                                            Q,u,N=B,w:gP(j),w:gP(d);
                                            Q[f]=w:gP(v(u,124)+w:AP(836651369,4294967295)+(w:AP(3458315927,N)+w:AP(3458315927,(F(N)))));
                                            f-=1;
                                        end;elseif I~=16 then
                                        s=q[B[f+2]];
                                        q[B[f+3]]=s[2];
                                        q[B[f+1]]=s[4];
                                        q[U[f+3]]=s[W[f+3]];
                                        d=q[W[f+1]];
                                        q[W[f]]=q[V[f+2]]+d;
                                        q[V[f+1]]=d<=0;
                                        q[U[f+1]]=W[f+2];
                                        f+=3;
                                    else
                                        q[v(V[f],(h(B[f],127)))]=v(U[f],60);
                                    end;elseif I>=12 then
                                    if I<13 then
                                        q[V[f]]=q[v(U[f],(h(Z,127)))]/q[W[f]];elseif I==14 then
                                        q[v(V[f],(h(B[f],127)))+q[W[f]]]=q[v(U[f],(h(v(Z,B[f],f),127)))];
                                    else
                                        q[B[f+2]]=q[B[f+3]]-q[B[f+4]];
                                        q[B[f+1]]=q[V[f+4]]/V[f+1];
                                        q[W[f+2]]=q[W[f+1]]-q[U[f+1]];
                                        q[V[f+3]]=q[W[f+4]]/V[f];
                                        q[U[f+2]]=q[V[f+2]]%W[f+3];
                                        q[U[f]]=U[f+3];
                                        f+=4;
                                    end;elseif I~=11 then
                                    q[v(W[f],(h(v(Z,B[f]),127)))][q[V[f]]]=q[v(U[f],(h(v(B[f],Z,14),127)))];
                                else
                                    q[v(V[f],111)]=E[f];
                                end;elseif I<5 then
                                if I>=2 then
                                    if I<3 then
                                        q[v(V[f],(h(Z,127)))]=K(U[f]);elseif I~=4 then
                                        q[v(W[f],(h(v(Z,f),127)))]=q[v(V[f],5)]*q[U[f]];
                                    else
                                        f=(v(U[f],45));
                                    end;elseif I~=1 then
                                    f=if q[v(W[f],(h(v(Z,76),127)))]<=V[f]then(v(U[f],(h(B[f],127))))else f;
                                else
                                    q[B[f+4]]=q[B[f+3]]-q[B[f+1]];
                                    q[B[f+2]]=q[V[f+2]]/65536;
                                    q[W[f+3]]=q[U[f+1]]+q[W[f+1]];
                                    q[W[f+2]]=q[W[f]]%q[V[f+1]];
                                    q[U[f]]=q[W[f+4]]%q[U[f+3]];
                                    q[U[f+2]]=q[V[f+3]]-q[U[f+4]];
                                    q[V[f]]=V[f+4];
                                    f+=4;
                                end;elseif I>=7 then
                                if I>=8 then
                                    if I~=9 then
                                        q[v(V[f],(h(f,127)))]=q[W[f]]>=q[v(U[f],(h(v(Z,B[f]),127)))];
                                    else
                                        q[v(U[f],(h(f,127)))]=q[v(V[f],(h(v(B[f],f,Z),127)))]-v(W[f],(h(f,127)));
                                    end;
                                else
                                    q[B[f+2]]=q[B[f+1]]-q[B[f+3]];
                                    q[U[f+1]]=q[W[f+2]]/2;
                                    q[U[f+2]]=q[V[f+3]]-q[U[f]];
                                    q[V[f+1]]=q[U[f+3]]/2;
                                    q[V[f]]=q[W[f+1]]%2;
                                    q[W[f+3]]=W[f];
                                    f+=3;
                                end;elseif I~=6 then
                                f=if q[W[f]]then U[f]else(v(V[f],(h(v(Z,30),127))));
                            else
                                d,s,k=v(W[f],(h(v(f,Z,74),127))),U[f],v(V[f],(h(v(B[f],Z),127)));
                                A=d+s;
                                q[d]=c(q[d](X(q,d+1,A)));
                            end;elseif I>=60 then
                            if I<70 then
                                if I<65 then
                                    if I>=62 then
                                        if I<63 then
                                            q[v(U[f],(h(f,127)))]=E[f]+n[f];elseif I==64 then
                                            q[v(V[f],(h(v(Z,74),127)))]=q[v(U[f],34)]+W[f];
                                        else
                                            q[B[f+3]]={};
                                            q[B[f+2]][49]=1;
                                            q[B[f+1]][V[f+2]]=U[f+1];
                                            q[W[f+1]][W[f+2]]=V[f+1];
                                            q[W[f+3]][70]=15;
                                            q[V[f]][48]=0;
                                            q[V[f+3]][W[f]]=10;
                                            f+=3;
                                        end;elseif I~=61 then
                                        q[W[f]]=q[v(V[f],(h(v(Z,90),127)))];
                                    else
                                        q[W[f]]=q[V[f]]*v(U[f],(h(v(Z,5),127)));
                                    end;elseif I>=67 then
                                    if I>=68 then
                                        if I==69 then
                                            d=W[f]+1;
                                            for K=1,U[f],1 do
                                                s=h(v(V[f],K),127);
                                                V[d]=v(V[d],s);
                                                W[d]=v(W[d],s);
                                                U[d]=v(U[d],s);
                                                B[d]=v(B[d],s);
                                                d+=1;
                                            end;
                                            B[f]=39;
                                        else
                                            q[B[f+4]]=q[B[f+3]]+q[B[f+2]];
                                            q[B[f+1]]=q[U[f+1]]%256;
                                            q[W[f+1]]=q[291+q[W[f+4]]];
                                            q[V[f+4]]=q[W[f+3]]%2;
                                            q[V[f+2]]=q[U[f]]%2;
                                            q[W[f]]=q[V[f]]~=q[V[f+1]];
                                            q[U[f+4]]=U[f+2];
                                            f+=4;
                                        end;
                                    else
                                        q[B[f+3]][q[B[f+2]]]=q[B[f+1]];
                                        q[W[f+2]][97]=10;
                                        q[U[f+3]][57]=9;
                                        q[V[f+3]][102]=15;
                                        q[V[f+1]][98]=W[f];
                                        q[V[f]][W[f+3]]=U[f+2];
                                        q[V[f+2]][51]=3;
                                        q[U[f]][W[f+1]]=14;
                                        f+=3;
                                    end;elseif I==66 then
                                    q[v(W[f],68)]=q[V[f]][U[f]];
                                else
                                    q[v(V[f],(h(Z,127)))]=q[v(U[f],(h(v(B[f],f,76),127)))+q[v(W[f],(h(v(20,f,B[f]),127)))]];
                                end;elseif I<75 then
                                if I>=72 then
                                    if I>=73 then
                                        if I==74 then
                                            q[v(V[f],(h(v(Z,67),127)))]=q[v(W[f],(h(Z,127)))]<v(U[f],(h(v(f,Z),127)));
                                        else
                                            d,s,k=W[f],V[f],U[f];
                                            A=k<2097152 and 7 or 14;
                                            r,j=h(k,L(1,A)-1),M(k,A);
                                            local K,c=V,w:gP(s);
                                            K[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,c)+(w:AP(2147483648,99)+w:AP(2147483647,(F((v(c,99)))))));
                                            c,K=W,w:gP(d);
                                            c[f]=w:gP(v(K,62)+w:AP(886548174,4294967295)+(w:AP(3408419122,K)+w:AP(3408419122,(F(K)))));
                                            local K,X,u=U,w:gP(r),w:gP(j);
                                            K[f]=w:gP(v(X,89)+w:AP(2044084352,4294967295)+(w:AP(2250882944,u)+w:AP(2250882944,(F(u)))));
                                            u,K,c=B,w:gP(j),w:gP(s);
                                            u[f]=w:gP(v(K,58)+w:AP(2147483648,c)+(w:AP(2147483648,58)+w:AP(2147483648,(v(c,58)))));
                                            f-=1;
                                        end;
                                    else
                                        q[v(V[f],(h(Z,127)))]=q[U[f]]<=q[W[f]];
                                    end;elseif I~=71 then
                                    q[B[f+4]]=q[B[f+1]]%q[B[f+2]];
                                    q[B[f+3]]=q[B[f+5]]*q[U[f+3]];
                                    q[U[f+4]]=q[W[f+1]]*q[V[f]];
                                    q[W[f+4]]=q[W[f]]+q[U[f]];
                                    q[U[f+5]]=q[V[f+5]]%q[U[f+1]];
                                    q[V[f+2]]=q[V[f+3]]+q[V[f+1]];
                                    q[W[f+3]]=V[f+4];
                                    f+=5;
                                else
                                    q[B[f+1]+q[B[f+2]]]=q[B[f+4]];
                                    q[B[f+3]]=q[V[f]];
                                    q[W[f+3]]=q[V[f+4]];
                                    q[W[f+1]]=q[U[f]];
                                    d=V[f+3];
                                    s,k,A=q[d],q[d+1],q[d+2];
                                    q[d]=s(k,A);
                                    q[U[f+4]]=q[W[f+2]+q[U[f+3]]];
                                    q[U[f+2]]=q[291+q[W[f]]];
                                    q[W[f+4]]=V[f+1];
                                    f+=4;
                                end;elseif I>=77 then
                                if I>=78 then
                                    if I~=79 then
                                        q[B[f+4]]=q[B[f+3]]+B[f+5];
                                        d=q[B[f+1]];
                                        q[B[f+2]]=d[q[U[f]]];
                                        q[V[f]]=q[W[f+4]]*W[f+2];
                                        q[U[f+5]]=d[q[V[f+5]]];
                                        q[V[f+4]]=q[W[f+1]]+q[V[f+2]];
                                        q[U[f+2]][q[W[f]]]=q[W[f+3]];
                                        q[U[f+4]]=U[f+1];
                                        f+=5;
                                    else
                                        d,s,k=W[f],U[f],V[f];
                                        A=k<2097152 and 7 or 14;
                                        r,j=h(k,L(1,A)-1),M(k,A);
                                        local K,c,X=V,w:gP(r),w:gP(f);
                                        K[f]=w:gP(v(c,94)+w:AP(1489019818,4294967295)+(w:AP(2805947478,X)+w:AP(2805947478,(F(X)))));
                                        K,X,c=W,w:gP(d),w:gP(f);
                                        K[f]=w:gP(v(X,47)+w:AP(898850263,4294967295)+(w:AP(3396117033,c)+w:AP(3396117033,(F(c)))));
                                        U[f]=w:gP(v(w:gP(s),98)+w:AP(511675588,4294967295)+(w:AP(3783291708,98)+w:AP(3783291708,(F(98)))));
                                        c,X=B,w:gP(j);
                                        c[f]=w:gP(w:AP(623705484,X)+w:AP(623705484,70)+(w:AP(3047556328,(h(X,70)))+w:AP(3671261813,(v(X,70)))));
                                        f-=1;
                                    end;
                                else
                                    q[W[f]][v(V[f],(h(v(B[f],f,Z),127)))]=v(U[f],(h(Z,127)));
                                end;elseif I~=76 then
                                q[v(U[f],(h(v(16,f,Z),127)))]=q[v(V[f],(h(f,127)))](q[v(W[f],(h(Z,127)))]);
                            else
                                s=q[B[f+2]];
                                q[B[f+1]]=s[B[f+3]];
                                q[W[f]]=s[5];
                                q[W[f+3]]=s[W[f+2]];
                                d=q[V[f]];
                                q[U[f+3]]=q[V[f+1]]+d;
                                q[U[f+2]]=d<=0;
                                q[U[f+1]]=not q[W[f+1]];
                                f+=3;
                            end;elseif I<50 then
                            if I<45 then
                                if I>=42 then
                                    if I<43 then
                                        return q[v(V[f],(h(v(f,B[f]),127)))];elseif I~=44 then
                                        q[v(W[f],(h(v(Z,79,f),127)))]=w[U[f]];
                                    else
                                        q[v(W[f],(h(v(13,Z),127)))]=U[f]+q[V[f]];
                                    end;elseif I==41 then
                                    q[B[f+2]]=q[B[f+3]][B[f+1]];
                                    q[U[f+2]]=q[V[f+2]][3];
                                    q[U[f+1]]=q[V[f+3]][1];
                                    q[U[f]]=q[W[f]]+q[W[f+3]];
                                    q[W[f+2]]=q[U[f+3]]<=0;
                                    q[V[f+1]]=V[f];
                                    f+=3;
                                else
                                    q[v(V[f],(h(v(Z,B[f]),127)))]=v(U[f],(h(v(76,f,Z),127)))-q[W[f]];
                                end;elseif I>=47 then
                                if I<48 then
                                    local K,c,X=S,W[f],V[f];
                                    local S=K[3];
                                    K=S[6];
                                    local u=v(K[c],464949426);
                                    K[c]=u;
                                    c,K=S[5],u+1;
                                    u=x(c,K);
                                    local n,N;
                                    if u<128 then
                                        n,N=u,K+1;
                                    else
                                        S=x(c,K+1);
                                        if S<128 then
                                            n,N=u-128+S*128,K+2;
                                        else
                                            local E=x(c,K+2);
                                            if E<128 then
                                                n,N=u-128+(S-128)*128+E*16384,K+3;
                                            else
                                                local Q=x(c,K+3);
                                                n,N=u-128+(S-128)*128+(E-128)*16384+Q*2097152,K+4;
                                            end;
                                        end;
                                    end;
                                    for S=N,N+n-1,1 do
                                        R(c,S,(v(x(c,S),X)));
                                    end;
                                    W[f],V[f],U[f],B[f]=8,127,40,39;elseif I~=49 then
                                    f=q[v(V[f],(h(Z,127)))];
                                else
                                    q[B[f+2]]=q[B[f+3]]-q[B[f+1]];
                                    q[W[f+1]]=q[W[f+2]]/2;
                                    q[V[f+2]]=q[V[f]]-q[U[f+3]];
                                    q[V[f+1]]=q[W[f+3]]/W[f];
                                    q[V[f+3]]=q[U[f+2]]%2;
                                    q[U[f+1]]=U[f];
                                    f+=3;
                                end;elseif I==46 then
                                d,s,k=U[f],W[f],V[f];
                                A=s<16384 and 7 or(s<2097152 and 14 or 21);
                                r,j=h(s,L(1,A)-1),M(s,A);
                                local S,K,c=V,w:gP(k),w:gP(d);
                                S[f]=w:gP(v(K,81)+w:AP(633835675,4294967295)+(w:AP(3661131621,c)+w:AP(3661131621,(F(c)))));
                                c,K=W,w:gP(r);
                                c[f]=w:gP(w:AP(1287572384,K)+w:AP(1287572384,28)+(w:AP(1719822528,(o(K,28)))+(w:AP(1287572385,4294967295)+w:AP(3007394911,(F((v(K,28))))))));
                                K,S=U,w:gP(d);
                                K[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,S)+(w:AP(2147483648,97)+w:AP(2147483647,(F((v(S,97)))))));
                                local S,K,c,X=B,w:gP(j),w:gP(d),w:gP(r);
                                S[f]=w:gP(v(K,105)+w:AP(2147483648,c)+(w:AP(2147483648,X)+w:AP(2147483648,(v(c,X)))));
                                f-=1;
                            else
                                q[U[f]]=q[V[f]]-q[v(W[f],66)];
                            end;elseif I<55 then
                            if I>=52 then
                                if I<53 then
                                    q[v(V[f],(h(v(79,B[f],Z),127)))]=q[v(U[f],(h(v(Z,B[f]),127)))]~=q[W[f]];elseif I~=54 then
                                    q[v(W[f],(h(v(f,Z,B[f]),127)))]=q[v(V[f],(h(v(B[f],f,21),127)))][q[U[f]]];
                                else
                                    q[B[f+3]]=q[B[f+2]]-q[B[f+1]];
                                    q[V[f+1]]=q[V[f]]/U[f];
                                    q[U[f+3]]=q[V[f+2]]-q[W[f+2]];
                                    q[W[f+3]]=q[W[f]]/2;
                                    q[U[f+2]]=q[U[f+1]]%2;
                                    q[V[f+3]]=W[f+1];
                                    f+=3;
                                end;elseif I==51 then
                                q[W[f]]=not q[v(U[f],(h(Z,127)))];
                            else
                                s=q[B[f+3]];
                                q[B[f+1]]=s[B[f+2]];
                                q[B[f+4]]=s[1];
                                q[U[f]]=s[4];
                                d=q[V[f]];
                                q[V[f+1]]=q[W[f+2]]+d;
                                q[V[f+2]]=d<=0;
                                q[W[f+4]]=not q[W[f+3]];
                                q[U[f+2]]=q[U[f+4]]>=q[U[f+1]];
                                f+=4;
                            end;elseif I<57 then
                            if I~=56 then
                                q[B[f+3]]=q[B[f+1]][1];
                                q[B[f+2]]=q[W[f+1]][5];
                                q[U[f+1]]=q[V[f+1]][W[f]];
                                q[V[f]]=q[V[f+2]]+q[U[f+2]];
                                q[U[f]]=q[W[f+3]]<=0;
                                q[U[f+3]]=not q[W[f+2]];
                                f+=3;
                            else
                                q[V[f]]=q[v(W[f],(h(v(f,Z),127)))]<=v(U[f],89);
                            end;elseif I<58 then
                            q[v(W[f],12)]=q[U[f]]+q[V[f]];elseif I==59 then
                            f=if q[U[f]]~=q[v(V[f],(h(Z,127)))]then(v(W[f],(h(v(102,Z,B[f]),127))))else f;
                        else
                            d,s,k=U[f],v(W[f],(h(v(44,f),127))),v(V[f],(h(v(B[f],Z),127)));
                            A=q[d];
                            C(q,d+1,d+s,k+1,A);
                        end;
                        f+=1;
                    end;
                end;
                if Z==35 then
                    while true do
                        local S=V[f];
                        if S<3 then
                            if S<1 then
                                d,s,k=U[f],W[f],B[f];
                                A=d<16384 and 7 or(d<2097152 and 14 or 21);
                                r,j=h(d,L(1,A)-1),M(d,A);
                                local K,I=W,w:gP(s);
                                K[f]=w:gP(v(I,88)+w:AP(1078224485,4294967295)+(w:AP(3216742811,I)+w:AP(3216742811,(F(I)))));
                                local K,C,c=U,w:gP(r),w:gP(j);
                                K[f]=w:gP(v(C,84)+w:AP(331803604,4294967295)+(w:AP(3963163692,c)+w:AP(3963163692,(F(c)))));
                                K,C=B,w:gP(k);
                                K[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,C)+(w:AP(2147483648,8)+w:AP(2147483647,(F((v(C,8)))))));
                                I,K=V,w:gP(j);
                                I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,106)+w:AP(2147483647,(F((v(K,106)))))));
                                f-=1;elseif S==2 then
                                d,s,k=B[f],U[f],W[f];
                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                r,j=h(k,L(1,A)-1),M(k,A);
                                local K,I=W,w:gP(r);
                                K[f]=w:gP(w:AP(15814351,I)+w:AP(15814351,43)+(w:AP(4263338594,(o(I,43)))+w:AP(15814352,(v(I,43)))));
                                local K,C,c=U,w:gP(s),w:gP(r);
                                K[f]=w:gP(v(C,71)+w:AP(783294140,4294967295)+(w:AP(3511673156,c)+w:AP(3511673156,(F(c)))));
                                K,I=B,w:gP(d);
                                K[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,I)+(w:AP(2147483648,124)+w:AP(2147483647,(F((v(I,124)))))));
                                K,C,c=V,w:gP(j),w:gP(A);
                                K[f]=w:gP(v(C,66)+w:AP(1010480711,4294967295)+(w:AP(3284486585,c)+w:AP(3284486585,(F(c)))));
                                f-=1;
                            else
                                d,s,k=U[f],B[f],W[f];
                                A=s<16384 and 7 or(s<2097152 and 14 or 21);
                                r,j=h(s,L(1,A)-1),M(s,A);
                                local K,I,C=W,w:gP(k),w:gP(d);
                                K[f]=w:gP(v(I,72)+w:AP(449642645,4294967295)+(w:AP(3845324651,C)+w:AP(3845324651,(F(C)))));
                                K,C=U,w:gP(d);
                                K[f]=w:gP(w:AP(412647261,C)+w:AP(4294967295,13)+(w:AP(2,(o(13,C)))+(w:AP(3882320034,4294967295)+w:AP(412647262,(F(C))))));
                                I,K=B,w:gP(r);
                                I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,123)+w:AP(2147483647,(F((v(K,123)))))));
                                I,K=V,w:gP(j);
                                I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,116)+w:AP(2147483647,(F((v(K,116)))))));
                                f-=1;
                            end;elseif S<5 then
                            local K=f;
                            if S~=4 then
                                d=U[K]+1;
                                for I=1,W[K],1 do
                                    s=h(v(B[K],I),127);
                                    W[d]=v(W[d],s);
                                    U[d]=v(U[d],s);
                                    B[d]=v(B[d],s);
                                    V[d]=v(V[d],s);
                                    d+=1;
                                end;
                                V[K]=5;
                            else
                                Z,f=v(B[K],(h(v(102,V[K]),127))),v(W[K],(h(V[K],127)))+1;
                                break;
                            end;
                        else
                            f=if S~=6 then f else if q[v(U[f],(h(V[f],127)))]then(v(W[f],(h(v(V[f],Z,15),127))))else(v(B[f],(h(v(V[f],62,Z),127))));
                        end;
                        f+=1;
                    end;
                end;
                if Z==69 then
                    while true do
                        local S=W[f];
                        if S<3 then
                            if S<1 then
                                d,s,k=B[f],V[f],U[f];
                                A=d<16384 and 7 or(d<2097152 and 14 or 21);
                                r,j=h(d,L(1,A)-1),M(d,A);
                                local K,I=B,w:gP(r);
                                K[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,I)+(w:AP(2147483648,79)+w:AP(2147483647,(F((v(I,79)))))));
                                I,K=U,w:gP(k);
                                I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,41)+w:AP(2147483647,(F((v(K,41)))))));
                                I,K=V,w:gP(s);
                                I[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,12)+w:AP(2147483647,(F((v(K,12)))))));
                                local K,I,C=W,w:gP(j),w:gP(A);
                                K[f]=w:gP(v(I,31)+w:AP(1272921882,4294967295)+(w:AP(3022045414,C)+w:AP(3022045414,(F(C)))));
                                f-=1;elseif S~=2 then
                                f=q[v(U[f],(h(v(Z,20),127)))];
                            else
                                d,s,k=V[f],B[f],U[f];
                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                r,j=h(k,L(1,A)-1),M(k,A);
                                local K,I=B,w:gP(s);
                                K[f]=w:gP(w:AP(2456480990,I)+w:AP(2456480990,1)+(w:AP(3676972612,(h(I,1)))+w:AP(1838486307,(v(I,1)))));
                                local C,c,X=U,w:gP(r),w:gP(s);
                                C[f]=w:gP(v(c,18)+w:AP(1117478908,4294967295)+(w:AP(3177488388,X)+w:AP(3177488388,(F(X)))));
                                I,C,X=V,w:gP(d),w:gP(f);
                                I[f]=w:gP(v(C,54)+w:AP(439620165,4294967295)+(w:AP(3855347131,X)+w:AP(3855347131,(F(X)))));
                                X,I,K,c=W,w:gP(j),w:gP(f),w:gP(r);
                                X[f]=w:gP(v(I,106)+w:AP(2147483648,K)+(w:AP(2147483648,c)+w:AP(2147483648,(v(c,K)))));
                                f-=1;
                            end;elseif S>=5 then
                            if S==6 then
                                return;
                            else
                                f=v(V[f],(h(v(31,W[f],Z),127)));
                            end;elseif S~=4 then
                            q[v(U[f],(h(v(W[f],Z),127)))]=B[f];
                        else
                            d,s,k=B[f],U[f],V[f];
                            A=k<16384 and 7 or(k<2097152 and 14 or 21);
                            r,j=h(k,L(1,A)-1),M(k,A);
                            local S,K,I=B,w:gP(d),w:gP(f);
                            S[f]=w:gP(v(K,18)+w:AP(734234017,4294967295)+(w:AP(3560733279,I)+w:AP(3560733279,(F(I)))));
                            S,I=U,w:gP(s);
                            S[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,I)+(w:AP(2147483648,71)+w:AP(2147483647,(F((v(I,71)))))));
                            S,K,I=V,w:gP(r),w:gP(k);
                            S[f]=w:gP(v(K,108)+w:AP(109954945,4294967295)+(w:AP(4185012351,I)+w:AP(4185012351,(F(I)))));
                            K,S=W,w:gP(j);
                            K[f]=w:gP(w:AP(1703353317,S)+w:AP(1703353317,84)+(w:AP(888260662,(h(S,84)))+w:AP(2591613980,(v(S,84)))));
                            f-=1;
                        end;
                        f+=1;
                    end;
                end;
                if Z==138 then
                    while true do
                        local S=W[f];
                        if S>=2 then
                            if S~=3 then
                                d,s,k=V[f],B[f],U[f];
                                A=k<16384 and 7 or(k<2097152 and 14 or 21);
                                r,j=h(k,L(1,A)-1),M(k,A);
                                local K,I,C=B,w:gP(s),w:gP(k);
                                K[f]=w:gP(v(I,100)+w:AP(959482673,4294967295)+(w:AP(3335484623,C)+w:AP(3335484623,(F(C)))));
                                I,K=V,w:gP(d);
                                I[f]=w:gP(v(K,35)+w:AP(787755135,4294967295)+(w:AP(3507212161,K)+w:AP(3507212161,(F(K)))));
                                K,C,I=U,w:gP(r),w:gP(d);
                                K[f]=w:gP(v(C,55)+w:AP(565582200,4294967295)+(w:AP(3729385096,I)+w:AP(3729385096,(F(I)))));
                                C,I=W,w:gP(j);
                                C[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,I)+(w:AP(2147483648,76)+w:AP(2147483647,(F((v(I,76)))))));
                                f-=1;
                            else
                                d,s,k=B[f],V[f],U[f];
                                A=s<16384 and 7 or(s<2097152 and 14 or 21);
                                r,j=h(s,L(1,A)-1),M(s,A);
                                local K,I=B,w:gP(d);
                                K[f]=w:gP(w:AP(605708314,I)+w:AP(605708314,42)+(w:AP(3083550668,(o(I,42)))+w:AP(605708315,(v(I,42)))));
                                V[f]=w:gP(v(w:gP(r),106)+w:AP(4254807,4294967295)+(w:AP(4290712489,106)+w:AP(4290712489,(F(106)))));
                                K,I=U,w:gP(k);
                                K[f]=w:gP(w:AP(455569356,I)+w:AP(455569356,0)+(w:AP(3383828584,(h(I,0)))+w:AP(3839397941,(v(I,0)))));
                                I,K=W,w:gP(j);
                                I[f]=w:gP(w:AP(458994099,K)+w:AP(458994099,39)+(w:AP(3376979098,(h(K,39)))+w:AP(3835973198,(v(K,39)))));
                                f-=1;
                            end;elseif S~=1 then
                            d,s,k=V[f],U[f],B[f];
                            A=k<16384 and 7 or(k<2097152 and 14 or 21);
                            r,j=h(k,L(1,A)-1),M(k,A);
                            local S,K=B,w:gP(r);
                            S[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,98)+w:AP(2147483647,(F((v(K,98)))))));
                            S,K=V,w:gP(d);
                            S[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,40)+w:AP(2147483647,(F((v(K,40)))))));
                            S,K=U,w:gP(s);
                            S[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,56)+w:AP(2147483647,(F((v(K,56)))))));
                            S,K=W,w:gP(j);
                            S[f]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,79)+w:AP(2147483647,(F((v(K,79)))))));
                            f-=1;
                        else
                            return q[v(B[f],(h(v(70,f,W[f]),127)))];
                        end;
                        f+=1;
                    end;
                end;
            end;
        else
            return b;
        end;
    end;
end,xQ=function(w,S,K,I,h,v,L,M,F,C,o)
    if o<=213 then
        if o<=212 then
            local c=F-128+128*K;
            return 42,L,S,C,h+2,c,K,v,M,I;
        else
            local c,X,u,x=w[35](K,3+C),h-128,128*(F-128),16384*(v-128);
            local R=u+c*2097152+(X+x);
            return 90,L,S,4+C,R,F,K,v,M,I;
        end;elseif o<=214 then
        local o=w[35](F,2+C);
        if o<128 then
            return 211,L,S,C,h,o,K,v,M,I;
        else
            return 181,L,S,C,h,F,K,v,o,I;
        end;
    else
        local K,I,v,M,o=w[36],(72+S)%256,w[92](h),h-1,1+0;
        local w=0-o;
        return 142,{M+0,w,nil,L,o},I,C,72,F,K,9,251,v;
    end;
end,B=function(w,S,K,I,h,v,L,M,F)
    if h<=10 then
        local h=w[35](v,I+1);
        return not(h>=128)and 40 or 54,K,F[1],F[2],S,h;
    else
        local I,h=w[112](S),w[112](S);
        L[9]=I;
        L[8]=h;
        h=1+0;
        return 152,{K,1-h,S+0,nil,h},F[1],F[2],I,M;
    end;
end,cQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u,x)
    if u then
        if X<=190 then
            F(x,I,(w[104](c,w[35](o,C+I),S)));
            local u,R=2,(S*h+K)%256;
            w[84](x,u,(w[104](R,w[35](o,C+u),c)));
            u=3;
            local j=(R*h+K)%256;
            return 148,M,u,j,w[84],(w[104](j,w[35](o,C+u),c));
        else
            F(x,I,(w[104](c,L(o,v),S)));
            local v,u=4,(K+S*h)%256;
            w[84](x,v,(w[104](u,c,(w[35](o,C+v)))));
            v=5;
            local x=(K+u*h)%256;
            return 52,M,v,x,w[84],(w[104](x,w[35](o,C+v),c));
        end;elseif X<=192 then
        local h=w[35](o,2+C);
        return not(128>h)and 230 or 27,h,I,S,F,L;
    else
        return K~=68 and 172 or 152,M,I,S,F,L;
    end;
end,[114]=function(w,S,S,K,I,I,I)
    local I,h,v,L,M,F,C,o,c,X,u,x,R,j,n,U,N,E,Q,t,y,B,W,V,b,s,A,r,k,d,f,Z,q,g,e,l,J=w[112],w[27],w[11],w[67],w[41],w[116],w[104],w[39],w[90],w[70],w[109],w[21],w[40],w.aP,w[62],w[35],w[84],w.pP,w[119],w.NP,w[81],w.p,w.yP,1;
    while true do
        if V<=0 then
            return J;
        else
            b=K[10];
            s=K[14];
            A=K[9];
            r=K[7];
            k=K[11];
            d=K[12];
            f=K[13];
            Z=K[16];
            q=K[15];
            g=K[8];
            e=K[6];
            l=K[5];
            V,J=0,function(...)
                local V,J,G;
                local Y,T,i,a,_=I(f),e,r;
                local I,r,f,e,O,D,P,z,m,H,p,wA,SA,KA,IA,hA,vA,LA,MA,FA=h(),y,B,R,L,M,F,C,o,c,X,u,x,j,n,U,N,E,Q,t;
                local h,L,M,F,C=v(function(...)
                    local v,o,c,X,u,x;
                    if i==69 then
                        while true do
                            local R=d[T];
                            if R<49 then
                                if R>=24 then
                                    if R<36 then
                                        if R>=30 then
                                            if R<33 then
                                                if R>=31 then
                                                    if R~=32 then
                                                        x,u,X=k[T],b[T],g[T];
                                                        c=x<2097152 and 7 or 14;
                                                        o,v=D(x,O(1,c)-1),P(x,c);
                                                        local j,n,U,N=k,T,T,w:gP(o);
                                                        local E=w:gP(U);
                                                        j[n]=w:gP(z(N,9)+w:AP(2648875583,4294967295)+(w:AP(1646091713,E)+w:AP(1646091713,(m(E)))));
                                                        U,E,n=b,T,w:gP(u);
                                                        U[E]=w:gP(w:AP(1334675518,n)+w:AP(1334675518,118)+(w:AP(1625616260,(H(118,n)))+w:AP(1334675519,(z(n,118)))));
                                                        j,n,E,N=g,T,w:gP(X),w:gP(u);
                                                        j[n]=w:gP(z(E,1)+w:AP(430871496,4294967295)+(w:AP(3864095800,N)+w:AP(3864095800,(m(N)))));
                                                        U,E,j,n=d,T,w:gP(v),w:gP(X);
                                                        U[E]=w:gP(z(j,87)+w:AP(175777849,4294967295)+(w:AP(4119189447,n)+w:AP(4119189447,(m(n)))));
                                                        T-=1;
                                                    else
                                                        Y[g[T]]={};
                                                    end;
                                                else
                                                    local j,n=Y[k[T]],s[T];
                                                    if j==n then
                                                        T=b[T];
                                                    end;
                                                end;elseif R<34 then
                                                Y[g[T]]=Y[k[T]]/Y[b[T]];elseif not(R==35)then
                                                x,u,X=k[T],b[T],g[T];
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                o,v=D(X,O(1,c)-1),P(X,c);
                                                local j,n,U,N=k,T,w:gP(x),w:gP(u);
                                                j[n]=w:gP(z(U,31)+w:AP(938410925,4294967295)+(w:AP(3356556371,N)+w:AP(3356556371,(m(N)))));
                                                U,N,j=b,T,w:gP(u);
                                                U[N]=w:gP(w:AP(1675023650,4294967295)+w:AP(2619943647,j)+(w:AP(2147483648,0)+(w:AP(2147483647,(m((z(j,0)))))+w:AP(472459999,(m(j))))));
                                                n,j,U,N=g,T,w:gP(o),w:gP(x);
                                                n[j]=w:gP(z(U,11)+w:AP(129279689,4294967295)+(w:AP(4165687607,N)+w:AP(4165687607,(m(N)))));
                                                n,j,U=d,T,w:gP(v);
                                                n[j]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,U)+(w:AP(2147483648,55)+w:AP(2147483647,(m((z(U,55)))))));
                                                T-=1;
                                            end;elseif R>=27 then
                                            if R<28 then
                                                Y[g[T]]=Y[b[T]]<=Y[k[T]];elseif R~=29 then
                                                x,u,X=k[T],g[T],b[T];
                                                c=u<2097152 and 7 or 14;
                                                o,v=D(u,O(1,c)-1),P(u,c);
                                                local j,n,U,N,E=k,T,w:gP(x),w:gP(u),w:gP(v);
                                                j[n]=w:gP(z(U,44)+w:AP(2147483648,N)+(w:AP(2147483648,E)+w:AP(2147483648,(z(E,N)))));
                                                U,N,n,j=b,T,w:gP(X),w:gP(o);
                                                U[N]=w:gP(z(n,51)+w:AP(2147483648,n)+(w:AP(2147483648,j)+w:AP(2147483648,(z(j,n)))));
                                                U,n,N,j=g,T,T,w:gP(o);
                                                E=w:gP(N);
                                                U[n]=w:gP(z(j,41)+w:AP(391945432,4294967295)+(w:AP(3903021864,E)+w:AP(3903021864,(m(E)))));
                                                E,U,N,j=d,T,w:gP(v),w:gP(X);
                                                E[U]=w:gP(z(N,80)+w:AP(808268820,4294967295)+(w:AP(3486698476,j)+w:AP(3486698476,(m(j)))));
                                                T-=1;
                                            else
                                                Y[g[T]]=p(Y[b[T]](Y[k[T]]));
                                            end;elseif R>=25 then
                                            if R==26 then
                                                Y[b[T]]=Y[g[T]]+Y[k[T]];
                                            else
                                                Y[g[T]]=Z[T]..Y[k[T]];
                                            end;
                                        else
                                            Y[g[T]]=Y[b[T]][A[T]];
                                        end;elseif R<42 then
                                        if R<39 then
                                            if R<37 then
                                                local j=Y[g[T]]<b[T];
                                                if not j then
                                                    T=k[T];
                                                end;elseif R==38 then
                                                Y[k[T]][Y[g[T]]]=Z[T];
                                            else
                                                x,u,X=b[T],k[T],g[T];
                                                c=x<16384 and 7 or(x<2097152 and 14 or 21);
                                                o,v=D(x,O(1,c)-1),P(x,c);
                                                local j,n,U,N=k,T,w:gP(u),w:gP(x);
                                                j[n]=w:gP(z(U,11)+w:AP(718442278,4294967295)+(w:AP(3576525018,N)+w:AP(3576525018,(m(N)))));
                                                j,U,n,N=b,T,w:gP(o),w:gP(v);
                                                j[U]=w:gP(z(n,94)+w:AP(24486030,4294967295)+(w:AP(4270481266,N)+w:AP(4270481266,(m(N)))));
                                                U,n,N=g,T,w:gP(X);
                                                U[n]=w:gP(z(N,32)+w:AP(676537393,4294967295)+(w:AP(3618429903,N)+w:AP(3618429903,(m(N)))));
                                                N,j,n,U=d,T,w:gP(v),w:gP(c);
                                                N[j]=w:gP(z(n,7)+w:AP(192959031,4294967295)+(w:AP(4102008265,U)+w:AP(4102008265,(m(U)))));
                                                T-=1;
                                            end;elseif R<40 then
                                            Y[b[T]]=Y[g[T]](Y[k[T]]);elseif R~=41 then
                                            Y[k[T]]=Y[b[T]]<=g[T];
                                        else
                                            x=S[b[T]];
                                            x[5][x[4]]=Y[g[T]];
                                        end;elseif R>=45 then
                                        if R<47 then
                                            if R==46 then
                                                x=S[g[T]];
                                                Y[k[T]]=x[5][x[4]];
                                            else
                                                local j,n=Y[k[T]],g[T];
                                                if j~=n then
                                                    T=b[T];
                                                end;
                                            end;elseif R~=48 then
                                            local j,n=Y[g[T]],b[T];
                                            if j==n then
                                                T=k[T];
                                            end;
                                        else
                                            local j,n=Y[g[T]],k[T];
                                            if j<n then
                                                T=b[T];
                                            end;
                                        end;elseif R>=43 then
                                        if R~=44 then
                                            Y[g[T]]=Y[b[T]];
                                        else
                                            Y[g[T]]=Y[k[T]]*b[T];
                                        end;
                                    else
                                        Y[g[T]]=Y[k[T]]*Y[b[T]];
                                    end;elseif R<12 then
                                    if R<6 then
                                        if R>=3 then
                                            if R>=4 then
                                                if R==5 then
                                                    Y[k[T]]=b[T];
                                                else
                                                    Y[k[T]][s[T]]=Y[b[T]];
                                                end;
                                            else
                                                Y[b[T]]=Y[g[T]]%Y[k[T]];
                                            end;elseif R<1 then
                                            x,u,X=g[T],{...},b[T];
                                            wA(u,1,x-1,X,Y);
                                            Y[X+x-1]=p(SA(x,...));
                                        else
                                            local j;
                                            if R==2 then
                                                local n=V;
                                                if n then
                                                    for U in e,n,nil do
                                                        if n then
                                                            local N=n[U];
                                                            if N then
                                                                N[5]=N;
                                                                N[7]=Y[U];
                                                                N[4]=7;
                                                                n[U]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                x=k[T];
                                                return false,KA,x,x+g[T]-1;
                                            else
                                                x=s[T];
                                                local n,U,N=A[T],S,V;
                                                local E=n and#n/2 or 0;
                                                j=E>0 and{};
                                                local Q;
                                                if j then
                                                    Q=N;
                                                    for t=1,E,1 do
                                                        local E=(t-1)*2;
                                                        local y,B=n[E+1],n[E+2];
                                                        if y==1 then
                                                            Q=if not Q then{}else Q;
                                                            local n,E=Q[B];
                                                            if not n then
                                                                n={[4]=B,[5]=Y};
                                                                Q[B]=n;
                                                                E=n;
                                                            else
                                                                E=n;
                                                            end;
                                                            j[t]=E;elseif y==2 then
                                                            j[t]=Y[B];elseif y==0 then
                                                            j[t]={[5]=Y,[4]=B};elseif y==3 then
                                                            j[t]=U[B];
                                                        end;
                                                    end;
                                                else
                                                    Q=N;
                                                end;
                                                V=Q;
                                                X=w[x[1]](w,nil,j,x,nil,nil);
                                                IA(X,I);
                                                Y[b[T]]=X;
                                            end;
                                            u=j;
                                        end;elseif R>=9 then
                                        if R<10 then
                                            x=s[T];
                                            local j,n,U=A[T],S,V;
                                            local N=j and#j/2 or 0;
                                            local E,Q=N>0 and{};
                                            if E then
                                                Q=U;
                                                for t=1,N,1 do
                                                    local N=(t-1)*2;
                                                    local y,B=j[N+1],j[N+2];
                                                    if y==1 then
                                                        Q=if not Q then{}else Q;
                                                        local j,N=Q[B];
                                                        if not j then
                                                            j={[4]=B,[5]=Y};
                                                            Q[B]=j;
                                                            N=j;
                                                        else
                                                            N=j;
                                                        end;
                                                        E[t]=N;elseif y==2 then
                                                        E[t]=Y[B];elseif y==0 then
                                                        E[t]={[5]=Y,[4]=B};elseif y==3 then
                                                        E[t]=n[B];
                                                    end;
                                                end;
                                            else
                                                Q=U;
                                            end;
                                            V=Q;
                                            X=w[x[1]](w,nil,E,x,nil,nil);
                                            IA(X,I);
                                            Y[b[T]]=X;
                                            Y[g[T+1]]={};
                                            T+=1;
                                            u=E;elseif R~=11 then
                                            Y[b[T]][A[T]]=s[T];
                                        else
                                            local j,n,U=K,k[T],b[T];
                                            local N=j[3];
                                            j=N[6];
                                            local E=z(j[n],464949426);
                                            j[n]=E;
                                            n,j=N[5],E+1;
                                            E=hA(n,j);
                                            local Q,t;
                                            if E<128 then
                                                Q,t=E,j+1;
                                            else
                                                N=hA(n,j+1);
                                                if N<128 then
                                                    Q,t=E-128+N*128,j+2;
                                                else
                                                    local y=hA(n,j+2);
                                                    if y<128 then
                                                        Q,t=E-128+(N-128)*128+y*16384,j+3;
                                                    else
                                                        local B=hA(n,j+3);
                                                        Q,t=E-128+(N-128)*128+(y-128)*16384+B*2097152,j+4;
                                                    end;
                                                end;
                                            end;
                                            for j=t,t+Q-1,1 do
                                                vA(n,j,(z(hA(n,j),U)));
                                            end;
                                            k[T],b[T],g[T],d[T]=182,181,149,35;
                                        end;elseif R<7 then
                                        Y[b[T]]=Y[g[T]]+k[T];elseif R~=8 then
                                        Y[b[T]]=Y[g[T]]<A[T];
                                    else
                                        Y[g[T]]=Y[k[T]]==Z[T];
                                    end;elseif R>=18 then
                                    if R>=21 then
                                        if R<22 then
                                            Y[k[T]]=Y[g[T]](Z[T]);elseif R==23 then
                                            Y[k[T]]=Y[b[T]]<g[T];
                                        else
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return KA,LA,p(Y[b[T]],Y[k[T]]);
                                        end;elseif R>=19 then
                                        if R~=20 then
                                            local j,n=Y[b[T]],Y[g[T]];
                                            if j==n then
                                                T=k[T];
                                            end;
                                        else
                                            _+=G;
                                            x=if G<=0 then _>=J else _<=J;
                                            if x then
                                                Y[b[T]]=_;
                                                T=k[T];
                                            end;
                                        end;
                                    else
                                        local j=g[T]<Y[k[T]];
                                        if not j then
                                            T=b[T];
                                        end;
                                    end;elseif R>=15 then
                                    if R>=16 then
                                        if R==17 then
                                            local j,n=k[T],Y[g[T]];
                                            if j<=n then
                                                T=b[T];
                                            end;
                                        else
                                            x=k[T]+1;
                                            for j=1,b[T],1 do
                                                u=D(z(g[T],j),127);
                                                k[x]=z(k[x],u);
                                                b[x]=z(b[x],u);
                                                g[x]=z(g[x],u);
                                                d[x]=z(d[x],u);
                                                x+=1;
                                            end;
                                            d[T]=35;
                                        end;
                                    else
                                        Y[k[T]][Z[T]]=g[T];
                                    end;elseif R<13 then
                                    a={[9]=_,[5]=G,[8]=J,[6]=a};
                                    x=g[T];
                                    G=Y[x+2]+0;
                                    J=Y[x+1]+0;
                                    _=Y[x]-G;
                                    T=k[T];elseif R~=14 then
                                    Y[k[T]]=Y[g[T]]..Y[b[T]];
                                else
                                    a={[9]=_,[5]=G,[8]=J,[6]=a};
                                    x,u=k[T],MA(FA);
                                    u(w,Y[x],Y[x+1],Y[x+2]);
                                    _=u;
                                    T=b[T];
                                end;elseif R>=74 then
                                if R<86 then
                                    if R<80 then
                                        if R>=77 then
                                            if R<78 then
                                                Y[b[T]]=I[A[T]];elseif R==79 then
                                                Y[g[T]]=Y[k[T]]~=Z[T];
                                            else
                                                Y[k[T]](Z[T]);
                                            end;elseif R>=75 then
                                            if R~=76 then
                                                Y[k[T]]=Y[g[T]]==Y[b[T]];
                                            else
                                                Y[k[T]]=Y[g[T]]%b[T];
                                            end;
                                        else
                                            Y[k[T]]=Y[g[T]]();
                                        end;elseif R>=83 then
                                        if R<84 then
                                            Y[g[T]]=Y[b[T]]>=k[T];elseif R~=85 then
                                            local j,n=V,b[T];
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        else
                                            Y[b[T]]=Y[g[T]]-k[T];
                                        end;elseif R>=81 then
                                        if R==82 then
                                            Y[g[T]][Y[b[T]]]=Y[k[T]];
                                        else
                                            x,u,X=g[T],b[T],k[T];
                                            c=x+u;
                                            Y[x]=p(Y[x](r(Y,x+1,c)));
                                        end;
                                    else
                                        Y[k[T]]=b[T]*Y[g[T]];
                                    end;elseif R<92 then
                                    if R<89 then
                                        if R<87 then
                                            Y[b[T]]=Y[k[T]]~=g[T];elseif R==88 then
                                            x,u={...},k[T];
                                            wA(x,1,g[T],u,Y);
                                        else
                                            Y[k[T]]=S[b[T]];
                                        end;elseif R<90 then
                                        Y[g[T]]={};
                                        Y[k[T+1]]=b[T+1];
                                        T+=1;elseif R~=91 then
                                        x,u,X=k[T],b[T],g[T];
                                        c,o=Y[x],x+u;
                                        v=Y[o];
                                        wA(Y,x+1,o-1,X+1,c);
                                        wA(v,1,v[f],X+u,c);
                                    else
                                        Y[g[T]]=p(Y[k[T]](Z[T]));
                                    end;elseif R<95 then
                                    if R>=93 then
                                        if R~=94 then
                                            x,u=k[T],Y[b[T]];
                                            Y[x+1]=u;
                                            Y[x]=u[s[T]];
                                        else
                                            Y[b[T]]=-Y[k[T]];
                                        end;
                                    else
                                        local j,n=Y[k[T]],Y[g[T]];
                                        if j<n then
                                            T=b[T];
                                        end;
                                    end;elseif R>=97 then
                                    if R==98 then
                                        local j=V;
                                        if j then
                                            for n in e,j,nil do
                                                if j then
                                                    local U=j[n];
                                                    if U then
                                                        U[5]=U;
                                                        U[7]=Y[n];
                                                        U[4]=7;
                                                        j[n]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return LA,LA,g[T],p(Y[k[T]]);
                                    else
                                        x,u,X,c=g[T],_();
                                        if u then
                                            Y[x+1]=X;
                                            Y[x+2]=c;
                                            T=b[T];
                                        end;
                                    end;elseif R~=96 then
                                    Y[k[T]]=s[T];
                                else
                                    T=b[T];
                                end;elseif R<61 then
                                if R>=55 then
                                    if R<58 then
                                        if R<56 then
                                            Y[k[T]]=Y[g[T]]>=Y[b[T]];elseif R==57 then
                                            local j,n=g[T],Y[b[T]];
                                            if j<n then
                                                T=k[T];
                                            end;
                                        else
                                            x,u,X=b[T],g[T],k[T];
                                            c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                            o,v=D(X,O(1,c)-1),P(X,c);
                                            local j,n,U,N=k,T,w:gP(o),w:gP(v);
                                            j[n]=w:gP(w:AP(1750047744,4294967295)+w:AP(4294967295,(m((z(U,91)))))+(w:AP(2544919553,N)+w:AP(2544919553,(m(N)))));
                                            U,j,n,N=b,T,w:gP(x),w:gP(u);
                                            U[j]=w:gP(z(n,95)+w:AP(1374898290,4294967295)+(w:AP(2920069006,N)+w:AP(2920069006,(m(N)))));
                                            n,j,N=g,T,w:gP(u);
                                            n[j]=w:gP(w:AP(1482943090,4294967295)+w:AP(4294967295,(m((z(N,96)))))+(w:AP(2812024207,96)+w:AP(2812024207,(m(96)))));
                                            N,j,U,n=d,T,w:gP(v),w:gP(c);
                                            N[j]=w:gP(z(U,104)+w:AP(464894995,4294967295)+(w:AP(3830072301,n)+w:AP(3830072301,(m(n)))));
                                            T-=1;
                                        end;elseif R<59 then
                                        x,u,X=k[T],b[T],g[T];
                                        c=u<2097152 and 7 or 14;
                                        o,v=D(u,O(1,c)-1),P(u,c);
                                        local j,n,U=k,T,w:gP(x);
                                        j[n]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,U)+(w:AP(2147483648,37)+w:AP(2147483647,(m((z(U,37)))))));
                                        j,n,U=b,T,w:gP(o);
                                        j[n]=w:gP(w:AP(2816712071,U)+w:AP(2816712071,114)+(w:AP(2956510450,(D(114,U)))+w:AP(1478255226,(z(U,114)))));
                                        local j,N,E,Q=g,T,T,w:gP(X);
                                        n,U=w:gP(E),w:gP(o);
                                        j[N]=w:gP(z(Q,67)+w:AP(2147483648,n)+(w:AP(2147483648,U)+w:AP(2147483648,(z(U,n)))));
                                        Q,N,U,n=d,T,w:gP(v),w:gP(c);
                                        Q[N]=w:gP(z(U,16)+w:AP(36362503,4294967295)+(w:AP(4258604793,n)+w:AP(4258604793,(m(n)))));
                                        T-=1;elseif R==60 then
                                        Y[g[T]]=Y[k[T]][Y[b[T]]];
                                    else
                                        Y[k[T]]=S[b[T]][Y[g[T]]];
                                    end;elseif R<52 then
                                    if R>=50 then
                                        if R==51 then
                                            Y[b[T]]=Y[g[T]]/k[T];
                                        else
                                            Y[k[T]]=b[T];
                                            Y[k[T+1]]=b[T+1];
                                            T+=1;
                                        end;
                                    else
                                        Y[g[T]]=Y[k[T]][b[T]];
                                    end;elseif R<53 then
                                    local j=V;
                                    if j then
                                        for n in e,j,nil do
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return false,LA,p(Y[g[T]],Y[k[T]],Y[b[T]]);elseif R==54 then
                                    Y[b[T]]=Y[g[T]]-Y[k[T]];
                                else
                                    x=S[b[T]];
                                    x[5][x[4]]=A[T];
                                end;elseif R>=67 then
                                if R>=70 then
                                    if R>=72 then
                                        if R==73 then
                                            x,u,X=g[T],k[T],b[T];
                                            c,o,v=x+X-1,x+u,p(Y[x](r(Y,x+1,x+u)));
                                            wA(v,1,X,x,Y);
                                        else
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return KA,LA,p(Y[k[T]]);
                                        end;elseif R~=71 then
                                        i=g[T];
                                        T=k[T]+1;
                                        break;
                                    else
                                        Y[k[T]]=#Y[b[T]];
                                    end;elseif R<68 then
                                    T=Y[k[T]];elseif R==69 then
                                    Y[k[T]]=Y[b[T]]<Y[g[T]];
                                else
                                    Y[k[T]](Y[b[T]]);
                                end;elseif R>=64 then
                                if R<65 then
                                    _=a[9];
                                    J=a[8];
                                    G=a[5];
                                    a=a[6];elseif R==66 then
                                    x,u,X=k[T],b[T],g[T];
                                    c=Y[x];
                                    wA(Y,x+1,x+u,X+1,c);
                                else
                                    T=if Y[b[T]]then g[T]else k[T];
                                end;elseif R<62 then
                                Y[k[T]]=b[T];
                                Y[k[T+1]]=b[T+1];
                                Y[k[T+2]]=b[T+2];
                                T+=2;elseif R==63 then
                                Y[b[T]]=Y[g[T]]>k[T];
                            else
                                Y[b[T]]=Y[k[T]]==g[T];
                            end;
                            T+=1;
                        end;
                    end;
                    if i==195 then
                        while true do
                            local R=k[T];
                            if R<49 then
                                if R>=24 then
                                    if R<36 then
                                        if R>=30 then
                                            if R<33 then
                                                if R>=31 then
                                                    if R~=32 then
                                                        local j,n=Y[g[T]],q[T];
                                                        if j~=n then
                                                            T=b[T];
                                                        end;
                                                    else
                                                        Y[d[T]]=I[Z[T]];
                                                    end;
                                                else
                                                    Y[b[T]]=Y[g[T]]+Y[d[T]];
                                                end;elseif R>=34 then
                                                if R~=35 then
                                                    _+=G;
                                                    x=if G<=0 then _>=J else _<=J;
                                                    if x then
                                                        Y[g[T]]=_;
                                                        T=b[T];
                                                    end;
                                                else
                                                    x,u,X=d[T],b[T],g[T];
                                                    c=x+u;
                                                    Y[x]=p(Y[x](r(Y,x+1,c)));
                                                end;
                                            else
                                                Y[b[T]]=#Y[d[T]];
                                            end;elseif R>=27 then
                                            if R>=28 then
                                                if R==29 then
                                                    Y[d[T]]=-Y[b[T]];
                                                else
                                                    local j=V;
                                                    if j then
                                                        for n in e,j,nil do
                                                            if j then
                                                                local U=j[n];
                                                                if U then
                                                                    U[5]=U;
                                                                    U[7]=Y[n];
                                                                    U[4]=7;
                                                                    j[n]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return KA,false;
                                                end;
                                            else
                                                local j,n=Y[d[T]],Y[b[T]];
                                                if j~=n then
                                                    T=g[T];
                                                end;
                                            end;elseif R>=25 then
                                            if R==26 then
                                                x,u,X=g[T],b[T],d[T];
                                                c=x<2097152 and 7 or 14;
                                                o,v=D(x,O(1,c)-1),P(x,c);
                                                local j,n,U=g,T,w:gP(o);
                                                j[n]=w:gP(z(U,18)+w:AP(2591948697,4294967295)+(w:AP(1703018599,U)+w:AP(1703018599,(m(U)))));
                                                n,j,U=b,T,w:gP(u);
                                                n[j]=w:gP(w:AP(1160258207,U)+w:AP(1160258207,76)+(w:AP(1974450882,(D(76,U)))+w:AP(3134709090,(z(U,76)))));
                                                local j,n,N,E=d,T,w:gP(X),w:gP(v);
                                                j[n]=w:gP(z(N,120)+w:AP(483253358,4294967295)+(w:AP(3811713938,E)+w:AP(3811713938,(m(E)))));
                                                N,n,U=k,T,w:gP(v);
                                                N[n]=w:gP(w:AP(1002854161,U)+w:AP(1002854161,21)+(w:AP(2289258974,(D(U,21)))+w:AP(3292113136,(z(U,21)))));
                                                T-=1;
                                            else
                                                local j,n,U=K,g[T],b[T];
                                                local N=j[3];
                                                j=N[6];
                                                local E=z(j[n],464949426);
                                                j[n]=E;
                                                n,j=N[5],E+1;
                                                N=hA(n,j);
                                                local Q,t;
                                                if N<128 then
                                                    Q,t=N,j+1;
                                                else
                                                    E=hA(n,j+1);
                                                    if E<128 then
                                                        Q,t=N-128+E*128,j+2;
                                                    else
                                                        local y=hA(n,j+2);
                                                        if y<128 then
                                                            Q,t=N-128+(E-128)*128+y*16384,j+3;
                                                        else
                                                            local B=hA(n,j+3);
                                                            Q,t=N-128+(E-128)*128+(y-128)*16384+B*2097152,j+4;
                                                        end;
                                                    end;
                                                end;
                                                for j=t,t+Q-1,1 do
                                                    vA(n,j,(z(hA(n,j),U)));
                                                end;
                                                g[T],b[T],d[T],k[T]=186,116,12,10;
                                            end;
                                        else
                                            Y[b[T]]=Y[d[T]][Y[g[T]]];
                                        end;elseif R<42 then
                                        if R<39 then
                                            if R>=37 then
                                                if R~=38 then
                                                    x=S[d[T]];
                                                    x[5][x[4]]=Y[g[T]];
                                                else
                                                    Y[g[T]]=Y[b[T]](q[T]);
                                                end;
                                            else
                                                Y[b[T]][q[T]]=g[T];
                                            end;elseif R>=40 then
                                            if R==41 then
                                                local j,n=Y[b[T]],g[T];
                                                if j==n then
                                                    T=d[T];
                                                end;
                                            else
                                                Y[g[T]]=Y[d[T]]~=b[T];
                                            end;
                                        else
                                            Y[d[T]]=p(Y[g[T]](Z[T]));
                                        end;elseif R>=45 then
                                        if R<47 then
                                            if R==46 then
                                                local j=V;
                                                if j then
                                                    for n in e,j,nil do
                                                        if j then
                                                            local U=j[n];
                                                            if U then
                                                                U[5]=U;
                                                                U[7]=Y[n];
                                                                U[4]=7;
                                                                j[n]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                x=d[T];
                                                return KA,KA,x,x+b[T]-1;
                                            else
                                                Y[d[T]][Y[b[T]]]=Y[g[T]];
                                            end;elseif R~=48 then
                                            Y[b[T]]=d[T];
                                            Y[b[T+1]]=d[T+1];
                                            Y[b[T+2]]=d[T+2];
                                            T+=2;
                                        else
                                            Y[g[T]][Z[T]]=Y[d[T]];
                                        end;elseif R>=43 then
                                        if R==44 then
                                            Y[b[T]]={};
                                        else
                                            x,u,X=b[T],d[T],g[T];
                                            c=u<16384 and 7 or(u<2097152 and 14 or 21);
                                            o,v=D(u,O(1,c)-1),P(u,c);
                                            local j,n,U=g,T,w:gP(X);
                                            j[n]=w:gP(w:AP(406487316,U)+w:AP(406487316,35)+(w:AP(3481992664,(H(35,U)))+w:AP(406487317,(z(U,35)))));
                                            local N,E,Q,t=b,T,w:gP(x),w:gP(o);
                                            N[E]=w:gP(z(Q,38)+w:AP(111182315,4294967295)+(w:AP(4183784981,t)+w:AP(4183784981,(m(t)))));
                                            E,j,U,Q=d,T,T,w:gP(o);
                                            n=w:gP(U);
                                            E[j]=w:gP(z(Q,25)+w:AP(2147483648,Q)+(w:AP(2147483648,n)+w:AP(2147483648,(z(n,Q)))));
                                            t,j,Q,n=k,T,T,w:gP(v);
                                            E=w:gP(Q);
                                            t[j]=w:gP(z(n,24)+w:AP(1683440586,4294967295)+(w:AP(2611526710,E)+w:AP(2611526710,(m(E)))));
                                            T-=1;
                                        end;
                                    else
                                        Y[b[T]]=Y[g[T]]>Y[d[T]];
                                    end;elseif R<12 then
                                    if R>=6 then
                                        if R<9 then
                                            if R>=7 then
                                                if R==8 then
                                                    Y[g[T]]();
                                                else
                                                    Y[d[T]]=Y[g[T]][b[T]];
                                                end;
                                            else
                                                Y[d[T]]=Y[b[T]]+s[T];
                                            end;elseif R>=10 then
                                            if not(R~=11)then
                                                Y[d[T]]=Y[b[T]]..s[T];
                                            end;
                                        else
                                            Y[d[T]]=Y[b[T]]==g[T];
                                        end;elseif R<3 then
                                        if R<1 then
                                            Y[g[T]]=Y[b[T]]<=d[T];elseif R==2 then
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return KA,LA,p(s[T]);
                                        else
                                            Y[g[T]][Y[d[T]]]=Z[T];
                                        end;elseif R>=4 then
                                        if R~=5 then
                                            Y[g[T]]=Y[d[T]]%Y[b[T]];
                                        else
                                            Y[d[T]]=Y[g[T]];
                                        end;
                                    else
                                        Y[g[T]]=S[d[T]];
                                    end;elseif R<18 then
                                    if R>=15 then
                                        if R>=16 then
                                            if R==17 then
                                                local j=b[T]<=Y[d[T]];
                                                if not j then
                                                    T=g[T];
                                                end;
                                            else
                                                x,u,X=g[T],d[T],b[T];
                                                c,o,v=x+X-1,x+u,p(Y[x](r(Y,x+1,x+u)));
                                                wA(v,1,X,x,Y);
                                            end;
                                        else
                                            local j,n=V,g[T];
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;elseif R<13 then
                                        local j=g[T]<Y[d[T]];
                                        if not j then
                                            T=b[T];
                                        end;elseif R~=14 then
                                        Y[b[T]]=Y[d[T]][s[T]];
                                    else
                                        x,u,X=d[T],b[T],g[T];
                                        c=u<16384 and 7 or(u<2097152 and 14 or 21);
                                        o,v=D(u,O(1,c)-1),P(u,c);
                                        local j,n,U,N=g,T,w:gP(X),w:gP(v);
                                        j[n]=w:gP(w:AP(4294967295,U)+(w:AP(4294967295,85)+w:AP(2,(H(85,U))))+(w:AP(829288912,4294967295)+(w:AP(3465678384,N)+w:AP(3465678384,(m(N))))));
                                        U,N,j,n=b,T,w:gP(o),w:gP(c);
                                        U[N]=w:gP(z(j,120)+w:AP(2087784983,4294967295)+(w:AP(2207182313,n)+w:AP(2207182313,(m(n)))));
                                        j,n,N,U=d,T,w:gP(x),w:gP(u);
                                        j[n]=w:gP(z(N,66)+w:AP(67833595,4294967295)+(w:AP(4227133701,U)+w:AP(4227133701,(m(U)))));
                                        n,U,j,N=k,T,w:gP(v),w:gP(u);
                                        n[U]=w:gP(z(j,87)+w:AP(1327348241,4294967295)+(w:AP(2967619055,N)+w:AP(2967619055,(m(N)))));
                                        T-=1;
                                    end;elseif R<21 then
                                    if R<19 then
                                        x,u,X=g[T],d[T],b[T];
                                        c,o=Y[x],x+u;
                                        v=Y[o];
                                        wA(Y,x+1,o-1,X+1,c);
                                        wA(v,1,v[f],X+u,c);elseif R==20 then
                                        Y[b[T]]=Y[g[T]]==Y[d[T]];
                                    else
                                        Y[d[T]]=Y[g[T]]*Y[b[T]];
                                    end;elseif R<22 then
                                    x,u,X=d[T],g[T],b[T];
                                    c=u<16384 and 7 or(u<2097152 and 14 or 21);
                                    o,v=D(u,O(1,c)-1),P(u,c);
                                    local j,n,U,N=g,T,w:gP(o),w:gP(c);
                                    j[n]=w:gP(z(U,51)+w:AP(222795419,4294967295)+(w:AP(4072171877,N)+w:AP(4072171877,(m(N)))));
                                    N,U,j,n=b,T,w:gP(X),w:gP(u);
                                    N[U]=w:gP(z(j,122)+w:AP(747662629,4294967295)+(w:AP(3547304667,n)+w:AP(3547304667,(m(n)))));
                                    n,U,N,j=d,T,w:gP(x),w:gP(X);
                                    n[U]=w:gP(z(N,119)+w:AP(1998236119,4294967295)+(w:AP(2296731177,j)+w:AP(2296731177,(m(j)))));
                                    N,U,n=k,T,w:gP(v);
                                    N[U]=w:gP(w:AP(407579295,n)+w:AP(407579295,1)+(w:AP(3479808706,(D(n,1)))+w:AP(3887388002,(z(n,1)))));
                                    T-=1;elseif R~=23 then
                                    local j,n=Y[g[T]],b[T];
                                    if j<=n then
                                        T=d[T];
                                    end;
                                else
                                    local j,n=Y[g[T]],Y[b[T]];
                                    if j<n then
                                        T=d[T];
                                    end;
                                end;elseif R<73 then
                                if R<61 then
                                    if R<55 then
                                        if R>=52 then
                                            if R<53 then
                                                Y[g[T]]=Y[d[T]]-Y[b[T]];elseif R~=54 then
                                                Y[b[T]]=Y[d[T]]<s[T];
                                            else
                                                x,u,X,c=b[T],_();
                                                if u then
                                                    Y[x+1]=X;
                                                    Y[x+2]=c;
                                                    T=g[T];
                                                end;
                                            end;elseif R>=50 then
                                            if R==51 then
                                                Y[b[T]]=Y[g[T]]==q[T];
                                            else
                                                Y[b[T]]=Y[g[T]]~=q[T];
                                            end;
                                        else
                                            Y[g[T]]=Y[d[T]]+b[T];
                                        end;elseif R<58 then
                                        if R>=56 then
                                            if R==57 then
                                                Y[g[T]](r(Y[d[T]],1,Y[d[T]][f]));
                                            else
                                                local j,n=Y[b[T]],s[T];
                                                if j<n then
                                                    T=d[T];
                                                end;
                                            end;
                                        else
                                            Y[d[T]]=Y[b[T]](Y[g[T]]);
                                        end;elseif R>=59 then
                                        if R~=60 then
                                            local j=Y[d[T]]<g[T];
                                            if not j then
                                                T=b[T];
                                            end;
                                        else
                                            x=S[d[T]];
                                            Y[g[T]]=x[5][x[4]];
                                        end;
                                    else
                                        x=d[T]+1;
                                        for j=1,b[T],1 do
                                            u=D(z(g[T],j),127);
                                            g[x]=z(g[x],u);
                                            b[x]=z(b[x],u);
                                            d[x]=z(d[x],u);
                                            k[x]=z(k[x],u);
                                            x+=1;
                                        end;
                                        k[T]=10;
                                    end;elseif R>=67 then
                                    if R<70 then
                                        if R<68 then
                                            Y[b[T]]=d[T];elseif R~=69 then
                                            a={[9]=_,[5]=G,[8]=J,[6]=a};
                                            x=g[T];
                                            G=Y[x+2]+0;
                                            J=Y[x+1]+0;
                                            _=Y[x]-G;
                                            T=d[T];
                                        else
                                            Y[g[T]]=Y[d[T]]*b[T];
                                        end;elseif R<71 then
                                        Y[g[T]](Y[d[T]],Y[b[T]]);elseif R~=72 then
                                        Y[d[T]][Z[T]]=s[T];
                                    else
                                        Y[d[T]]=Y[b[T]]>=g[T];
                                    end;elseif R<64 then
                                    if R>=62 then
                                        if R==63 then
                                            T=if Y[g[T]]then b[T]else d[T];
                                        else
                                            i=g[T];
                                            T=d[T]+1;
                                            break;
                                        end;
                                    else
                                        x,u,X=d[T],g[T],b[T];
                                        c=X<2097152 and 7 or 14;
                                        o,v=D(X,O(1,c)-1),P(X,c);
                                        g[T]=w:gP(z(w:gP(u),61)+w:AP(1515103787,4294967295)+(w:AP(2779863509,61)+w:AP(2779863509,(m(61)))));
                                        local j,n,U,N=b,T,T,w:gP(o);
                                        local E=w:gP(U);
                                        j[n]=w:gP(z(N,20)+w:AP(726872683,4294967295)+(w:AP(3568094613,E)+w:AP(3568094613,(m(E)))));
                                        N,n,E,U=d,T,w:gP(x),w:gP(X);
                                        N[n]=w:gP(z(E,81)+w:AP(1289427216,4294967295)+(w:AP(3005540080,U)+w:AP(3005540080,(m(U)))));
                                        j,N,n=k,T,w:gP(v);
                                        j[N]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,n)+(w:AP(2147483648,31)+w:AP(2147483647,(m((z(n,31)))))));
                                        T-=1;
                                    end;elseif R<65 then
                                    a={[9]=_,[5]=G,[8]=J,[6]=a};
                                    x,u=d[T],MA(FA);
                                    u(w,Y[x],Y[x+1],Y[x+2]);
                                    _=u;
                                    T=g[T];elseif R~=66 then
                                    Y[d[T]]=s[T]..Y[b[T]];
                                else
                                    local j=V;
                                    if j then
                                        for n in e,j,nil do
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return false,LA,p(Y[b[T]]);
                                end;elseif R<85 then
                                if R<79 then
                                    if R<76 then
                                        if R>=74 then
                                            if R==75 then
                                                Y[b[T]]=Y[g[T]]%d[T];
                                            else
                                                Y[d[T]]=Y[b[T]]~=Y[g[T]];
                                            end;
                                        else
                                            local j,n=Y[g[T]],Z[T];
                                            if j==n then
                                                T=d[T];
                                            end;
                                        end;elseif R<77 then
                                        Y[g[T]]=not Y[b[T]];elseif R~=78 then
                                        Y[g[T]]=Y[d[T]]..Y[b[T]];
                                    else
                                        T=d[T];
                                    end;elseif R>=82 then
                                    if R>=83 then
                                        if R==84 then
                                            x,u,X=g[T],d[T],b[T];
                                            c=Y[x];
                                            wA(Y,x+1,x+u,X+1,c);
                                        else
                                            Y[b[T]]=Y[d[T]]>g[T];
                                        end;
                                    else
                                        local j,n=d[T],Y[g[T]];
                                        if j<=n then
                                            T=b[T];
                                        end;
                                    end;elseif R<80 then
                                    Y[b[T]]=Y[d[T]]<g[T];elseif R==81 then
                                    x,u=g[T],Y[d[T]];
                                    Y[x+1]=u;
                                    Y[x]=u[Z[T]];
                                else
                                    Y[b[T]]=Y[d[T]]<Y[g[T]];
                                end;elseif R<91 then
                                if R<88 then
                                    if R>=86 then
                                        if R~=87 then
                                            local j,n=d[T],Y[b[T]];
                                            if j<n then
                                                T=g[T];
                                            end;
                                        else
                                            x,u,X=b[T],g[T],d[T];
                                            c=X<2097152 and 7 or 14;
                                            o,v=D(X,O(1,c)-1),P(X,c);
                                            local j,n,U,N=g,T,w:gP(u),w:gP(c);
                                            j[n]=w:gP(z(U,15)+w:AP(1806987996,4294967295)+(w:AP(2487979300,N)+w:AP(2487979300,(m(N)))));
                                            local n,N,E,Q,t=b,T,w:gP(x),w:gP(X),w:gP(o);
                                            n[N]=w:gP(z(E,74)+w:AP(2147483648,Q)+(w:AP(2147483648,t)+w:AP(2147483648,(z(Q,t)))));
                                            t,N,j,U,Q=d,T,w:gP(o),w:gP(x),w:gP(v);
                                            t[N]=w:gP(z(j,106)+w:AP(2147483648,U)+(w:AP(2147483648,Q)+w:AP(2147483648,(z(Q,U)))));
                                            N,t,j,n=k,T,w:gP(v),w:gP(u);
                                            N[t]=w:gP(z(j,50)+w:AP(2516282856,4294967295)+(w:AP(1778684440,n)+w:AP(1778684440,(m(n)))));
                                            T-=1;
                                        end;
                                    else
                                        Y[d[T]]=Z[T];
                                    end;elseif R<89 then
                                    _=a[9];
                                    J=a[8];
                                    G=a[5];
                                    a=a[6];elseif R==90 then
                                    Y[b[T]]=d[T];
                                    Y[b[T+1]]=d[T+1];
                                    T+=1;
                                else
                                    Y[g[T]]=Y[d[T]]-b[T];
                                end;elseif R>=94 then
                                if R<96 then
                                    if R==95 then
                                        Y[b[T]]=Y[g[T]]();
                                    else
                                        T=Y[b[T]];
                                    end;elseif R~=97 then
                                    local j,n=Y[d[T]],Y[b[T]];
                                    if j==n then
                                        T=g[T];
                                    end;
                                else
                                    local j,n=Y[d[T]],g[T];
                                    if j<n then
                                        T=b[T];
                                    end;
                                end;elseif R<92 then
                                x=q[T];
                                local j,n,U=s[T],S,V;
                                local N=j and#j/2 or 0;
                                local E,Q=N>0 and{};
                                if E then
                                    Q=U;
                                    for t=1,N,1 do
                                        local N=(t-1)*2;
                                        local y,B=j[N+1],j[N+2];
                                        if y==1 then
                                            Q=if not Q then{}else Q;
                                            local j,N=Q[B];
                                            if not j then
                                                j={[4]=B,[5]=Y};
                                                Q[B]=j;
                                                N=j;
                                            else
                                                N=j;
                                            end;
                                            E[t]=N;elseif y==2 then
                                            E[t]=Y[B];elseif y==0 then
                                            E[t]={[5]=Y,[4]=B};elseif y==3 then
                                            E[t]=n[B];
                                        end;
                                    end;
                                else
                                    Q=U;
                                end;
                                V=Q;
                                X=w[x[1]](w,nil,E,x,nil,nil);
                                IA(X,I);
                                Y[b[T]]=X;
                                u=E;elseif R==93 then
                                Y[b[T]](q[T],Y[g[T]]);
                            else
                                local R,j=Y[d[T]],g[T];
                                if R~=j then
                                    T=b[T];
                                end;
                            end;
                            T+=1;
                        end;
                    end;
                    if i==110 then
                        while true do
                            local R=d[T];
                            if R<41 then
                                if R>=20 then
                                    if R>=30 then
                                        if R>=35 then
                                            if R<38 then
                                                if R<36 then
                                                    local j,n=V,b[T];
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;elseif R==37 then
                                                    local j=Y[k[T]]<=Y[b[T]];
                                                    if not j then
                                                        T=g[T];
                                                    end;
                                                else
                                                    local j=V;
                                                    if j then
                                                        for n in e,j,nil do
                                                            if j then
                                                                local U=j[n];
                                                                if U then
                                                                    U[5]=U;
                                                                    U[7]=Y[n];
                                                                    U[4]=7;
                                                                    j[n]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return KA,LA,p(s[T],A[T],Y[b[T]]);
                                                end;elseif R>=39 then
                                                if R~=40 then
                                                    x,u,X=b[T],g[T],k[T];
                                                    c=x<2097152 and 7 or 14;
                                                    o,v=D(x,O(1,c)-1),P(x,c);
                                                    local j,n,U,N=g,T,w:gP(u),w:gP(v);
                                                    j[n]=w:gP(z(U,42)+w:AP(886071502,4294967295)+(w:AP(3408895794,N)+w:AP(3408895794,(m(N)))));
                                                    U,N,n,j=b,T,w:gP(o),w:gP(v);
                                                    U[N]=w:gP(z(n,66)+w:AP(340961505,4294967295)+(w:AP(3954005791,j)+w:AP(3954005791,(m(j)))));
                                                    U,n,N,j=k,T,w:gP(X),w:gP(u);
                                                    U[n]=w:gP(z(N,67)+w:AP(70509658,4294967295)+(w:AP(4224457638,j)+w:AP(4224457638,(m(j)))));
                                                    N,j,n,U=d,T,w:gP(v),w:gP(x);
                                                    N[j]=w:gP(z(n,60)+w:AP(832712613,4294967295)+(w:AP(3462254683,U)+w:AP(3462254683,(m(U)))));
                                                    T-=1;
                                                else
                                                    local j=V;
                                                    if j then
                                                        for n in e,j,nil do
                                                            if j then
                                                                local U=j[n];
                                                                if U then
                                                                    U[5]=U;
                                                                    U[7]=Y[n];
                                                                    U[4]=7;
                                                                    j[n]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return KA,LA,p(A[T],Y[b[T]],Y[g[T]]);
                                                end;
                                            else
                                                Y[b[T]]=A[T]..Y[g[T]];
                                            end;elseif R>=32 then
                                            if R>=33 then
                                                if R~=34 then
                                                    local j=V;
                                                    if j then
                                                        for n in e,j,nil do
                                                            if j then
                                                                local U=j[n];
                                                                if U then
                                                                    U[5]=U;
                                                                    U[7]=Y[n];
                                                                    U[4]=7;
                                                                    j[n]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return KA,LA,p(Y[k[T]],Y[g[T]],Y[b[T]]);
                                                else
                                                    Y[k[T]]=Y[b[T]]==s[T];
                                                end;
                                            else
                                                x,u,X=b[T],g[T],k[T];
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                o,v=D(X,O(1,c)-1),P(X,c);
                                                local j,n,U=g,T,w:gP(u);
                                                j[n]=w:gP(w:AP(159053445,U)+w:AP(159053445,48)+(w:AP(3976860406,(H(48,U)))+w:AP(159053446,(z(U,48)))));
                                                local N,E,Q,t=b,T,T,w:gP(x);
                                                j=w:gP(Q);
                                                N[E]=w:gP(w:AP(2147483649,t)+98+(w:AP(4294967294,(D(t,98)))+(w:AP(2147483648,j)+w:AP(2147483648,(z(t,j))))));
                                                n,N,t,E=k,T,w:gP(o),w:gP(c);
                                                n[N]=w:gP(z(t,86)+w:AP(544040734,4294967295)+(w:AP(3750926562,E)+w:AP(3750926562,(m(E)))));
                                                Q,U,N,t=d,T,T,w:gP(v);
                                                n,E=w:gP(N),w:gP(X);
                                                Q[U]=w:gP(z(t,18)+w:AP(142748126,n)+(w:AP(142748126,E)+(w:AP(142748126,(z(E,n)))+w:AP(4009471044,(H(n,E))))));
                                                T-=1;
                                            end;elseif R==31 then
                                            Y[b[T]]=Y[g[T]][k[T]];
                                        else
                                            Y[k[T]]=Y[g[T]]*Y[b[T]];
                                        end;elseif R>=25 then
                                        if R<27 then
                                            if R~=26 then
                                                Y[b[T]]=p(Y[g[T]](Y[k[T]]));
                                            else
                                                x=S[b[T]];
                                                x[5][x[4]]=Y[k[T]];
                                            end;elseif R<28 then
                                            Y[k[T]]={};elseif R~=29 then
                                            Y[g[T]](r(Y[b[T]],1,Y[b[T]].n));
                                        else
                                            Y[g[T]]=Y[b[T]][Y[k[T]]];
                                        end;elseif R>=22 then
                                        if R<23 then
                                            Y[k[T]]=Y[g[T]]..Y[b[T]];elseif R~=24 then
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return LA,LA,b[T],p(A[T],Y[g[T]]);
                                        else
                                            Y[b[T]]=Y[g[T]]==k[T];
                                        end;elseif R~=21 then
                                        x=S[g[T]];
                                        Y[b[T]]=x[5][x[4]];
                                    else
                                        x,u,X=k[T],g[T],b[T];
                                        c,o=Y[x],x+u;
                                        v=Y[o];
                                        wA(Y,x+1,o-1,X+1,c);
                                        wA(v,1,v[f],X+u,c);
                                    end;elseif R>=10 then
                                    if R<15 then
                                        if R>=12 then
                                            if R>=13 then
                                                if R==14 then
                                                    Y[k[T]]=-Y[g[T]];
                                                else
                                                    x,u,X=g[T],k[T],b[T];
                                                    c=Y[x];
                                                    wA(Y,x+1,x+u,X+1,c);
                                                end;
                                            else
                                                i=g[T];
                                                T=b[T]+1;
                                                break;
                                            end;elseif R~=11 then
                                            x,u,X=g[T],b[T],k[T];
                                            c=u<16384 and 7 or(u<2097152 and 14 or 21);
                                            o,v=D(u,O(1,c)-1),P(u,c);
                                            g[T]=w:gP(z(w:gP(x),123)+w:AP(3787331577,4294967295)+(w:AP(507635719,123)+w:AP(507635719,(m(123)))));
                                            local j,n,U,N=b,T,T,w:gP(o);
                                            local E=w:gP(U);
                                            j[n]=w:gP(z(N,67)+w:AP(598964913,4294967295)+(w:AP(3696002383,E)+w:AP(3696002383,(m(E)))));
                                            E,j,N=k,T,w:gP(X);
                                            E[j]=w:gP(w:AP(1728535591,N)+w:AP(1728535591,52)+(w:AP(837896114,(D(N,52)))+w:AP(2566431706,(z(N,52)))));
                                            U,n,N,E=d,T,w:gP(v),w:gP(x);
                                            U[n]=w:gP(z(N,50)+w:AP(685861498,4294967295)+(w:AP(3609105798,E)+w:AP(3609105798,(m(E)))));
                                            T-=1;
                                        else
                                            Y[g[T]]=Y[k[T]];
                                        end;elseif R>=17 then
                                        if R>=18 then
                                            if R==19 then
                                                local j=V;
                                                if j then
                                                    for n in e,j,nil do
                                                        if j then
                                                            local U=j[n];
                                                            if U then
                                                                U[5]=U;
                                                                U[7]=Y[n];
                                                                U[4]=7;
                                                                j[n]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return KA,LA,p(s[T]);
                                            else
                                                a={[9]=_,[5]=G,[8]=J,[6]=a};
                                                x=g[T];
                                                G=Y[x+2]+0;
                                                J=Y[x+1]+0;
                                                _=Y[x]-G;
                                                T=k[T];
                                            end;
                                        else
                                            Y[g[T]][A[T]]=b[T];
                                        end;elseif R~=16 then
                                        x,u,X=g[T],k[T],b[T];
                                        c=u<2097152 and 7 or 14;
                                        o,v=D(u,O(1,c)-1),P(u,c);
                                        local j,n,U=g,T,w:gP(x);
                                        j[n]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,U)+(w:AP(2147483648,10)+w:AP(2147483647,(m((z(U,10)))))));
                                        local j,N,E,Q=b,T,w:gP(X),w:gP(c);
                                        j[N]=w:gP(w:AP(902079978,4294967295)+w:AP(4294967295,(m((z(E,9)))))+(w:AP(3392887319,Q)+w:AP(3392887319,(m(Q)))));
                                        Q,N,E=k,T,w:gP(o);
                                        Q[N]=w:gP(w:AP(2766893661,E)+w:AP(2766893661,3)+(w:AP(3056147270,(D(3,E)))+w:AP(1528073636,(z(E,3)))));
                                        Q,N,n,U=d,T,w:gP(v),w:gP(X);
                                        Q[N]=w:gP(z(n,30)+w:AP(3796348722,4294967295)+(w:AP(498618574,U)+w:AP(498618574,(m(U)))));
                                        T-=1;
                                    else
                                        Y[k[T]]=Y[b[T]]..s[T];
                                    end;elseif R<5 then
                                    if R>=2 then
                                        if R>=3 then
                                            if R==4 then
                                                Y[b[T]]=Y[k[T]]%s[T];
                                            else
                                                Y[b[T]]=Y[g[T]]*k[T];
                                            end;
                                        else
                                            Y[k[T]]=not Y[g[T]];
                                        end;elseif R==1 then
                                        x=Z[T];
                                        local j,n,U=s[T],S,V;
                                        local N=j and#j/2 or 0;
                                        local E,Q=N>0 and{};
                                        if E then
                                            Q=U;
                                            for t=1,N,1 do
                                                local N=(t-1)*2;
                                                local y,B=j[N+1],j[N+2];
                                                if y==1 then
                                                    Q=if not Q then{}else Q;
                                                    local j,N=Q[B];
                                                    if not j then
                                                        j={[4]=B,[5]=Y};
                                                        Q[B]=j;
                                                        N=j;
                                                    else
                                                        N=j;
                                                    end;
                                                    E[t]=N;elseif y==2 then
                                                    E[t]=Y[B];elseif y==0 then
                                                    E[t]={[5]=Y,[4]=B};elseif y==3 then
                                                    E[t]=n[B];
                                                end;
                                            end;
                                        else
                                            Q=U;
                                        end;
                                        V=Q;
                                        X=w[x[1]](w,nil,E,x,nil,nil);
                                        IA(X,I);
                                        Y[k[T]]=X;
                                        u=E;
                                    else
                                        Y[k[T]]=Z[T];
                                    end;elseif R<7 then
                                    if R==6 then
                                        x,u,X,c=g[T],_();
                                        if u then
                                            Y[x+1]=X;
                                            Y[x+2]=c;
                                            T=b[T];
                                        end;
                                    else
                                        local j=g[T];
                                        Y[j],Y[k[T]]=Y[b[T]]();
                                    end;elseif R>=8 then
                                    if R==9 then
                                        local j,n=k[T],Y[b[T]];
                                        if j<n then
                                            T=g[T];
                                        end;
                                    else
                                        Y[g[T]]=Y[b[T]]>=k[T];
                                    end;
                                else
                                    x,u,X=b[T],g[T],k[T];
                                    c=u<2097152 and 7 or 14;
                                    o,v=D(u,O(1,c)-1),P(u,c);
                                    local j,n,U,N=g,T,w:gP(o),w:gP(c);
                                    j[n]=w:gP(z(U,82)+w:AP(773635060,4294967295)+(w:AP(3521332236,N)+w:AP(3521332236,(m(N)))));
                                    j,n,U=b,T,w:gP(x);
                                    j[n]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,U)+(w:AP(2147483648,49)+w:AP(2147483647,(m((z(U,49)))))));
                                    n,U,j=k,T,w:gP(X);
                                    n[U]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,j)+(w:AP(2147483648,0)+w:AP(2147483647,(m((z(j,0)))))));
                                    U,n,j=d,T,w:gP(v);
                                    U[n]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,j)+(w:AP(2147483648,85)+w:AP(2147483647,(m((z(j,85)))))));
                                    T-=1;
                                end;elseif R<62 then
                                if R>=51 then
                                    if R>=56 then
                                        if R<59 then
                                            if R<57 then
                                                Y[g[T]]=Y[b[T]][A[T]];elseif R==58 then
                                                local j,n=Y[b[T]],s[T];
                                                if j==n then
                                                    T=k[T];
                                                end;
                                            else
                                                Y[g[T]]=Y[b[T]](A[T]);
                                            end;elseif R<60 then
                                            _=a[9];
                                            J=a[8];
                                            G=a[5];
                                            a=a[6];elseif R==61 then
                                            Y[k[T]]=#Y[g[T]];
                                        else
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return LA,LA,b[T],p(Y[k[T]]);
                                        end;elseif R<53 then
                                        if R~=52 then
                                            Y[g[T]]=Y[b[T]]+k[T];
                                        else
                                            Y[g[T]](Z[T]);
                                        end;elseif R>=54 then
                                        if R~=55 then
                                            x,u,X=b[T],g[T],k[T];
                                            c=u<16384 and 7 or(u<2097152 and 14 or 21);
                                            o,v=D(u,O(1,c)-1),P(u,c);
                                            local j,n,U,N=g,T,w:gP(o),w:gP(x);
                                            j[n]=w:gP(w:AP(2147483647,U)+w:AP(4294967295,106)+(w:AP(2,(H(106,U)))+(w:AP(2147483648,N)+w:AP(2147483648,(z(U,N))))));
                                            n,U,N,j=b,T,w:gP(x),w:gP(c);
                                            n[U]=w:gP(z(N,88)+w:AP(805856345,4294967295)+(w:AP(3489110951,j)+w:AP(3489110951,(m(j)))));
                                            N,n,U,j=k,T,w:gP(X),w:gP(c);
                                            N[n]=w:gP(z(U,105)+w:AP(25192080,4294967295)+(w:AP(4269775216,j)+w:AP(4269775216,(m(j)))));
                                            U,n,j,N=d,T,w:gP(v),w:gP(c);
                                            U[n]=w:gP(z(j,60)+w:AP(444496439,4294967295)+(w:AP(3850470857,N)+w:AP(3850470857,(m(N)))));
                                            T-=1;
                                        else
                                            Y[k[T]]=Y[b[T]]<g[T];
                                        end;
                                    else
                                        Y[g[T]]=b[T];
                                    end;elseif R<46 then
                                    if R<43 then
                                        if R~=42 then
                                            Y[b[T]]=Y[k[T]]-g[T];
                                        else
                                            Y[k[T]][Z[T]]=Y[g[T]];
                                        end;elseif R<44 then
                                        Y[g[T]]();elseif R==45 then
                                        Y[b[T]]=Y[g[T]]>Y[k[T]];
                                    else
                                        x,u,X=g[T],k[T],b[T];
                                        c=x+u;
                                        Y[x]=p(Y[x](r(Y,x+1,c)));
                                    end;elseif R>=48 then
                                    if R<49 then
                                        local j,n=Y[k[T]],b[T];
                                        if j<n then
                                            T=g[T];
                                        end;elseif R~=50 then
                                        local j,n=Y[k[T]],b[T];
                                        if j==n then
                                            T=g[T];
                                        end;
                                    end;elseif R~=47 then
                                    _+=G;
                                    x=if G<=0 then _>=J else _<=J;
                                    if x then
                                        Y[g[T]]=_;
                                        T=k[T];
                                    end;
                                else
                                    T=Y[g[T]];
                                end;elseif R<72 then
                                if R<67 then
                                    if R<64 then
                                        if R~=63 then
                                            Y[g[T]][Y[b[T]]]=A[T];
                                        else
                                            Y[b[T]]=I[A[T]];
                                        end;elseif R<65 then
                                        local j=V;
                                        if j then
                                            for n in e,j,nil do
                                                if j then
                                                    local U=j[n];
                                                    if U then
                                                        U[5]=U;
                                                        U[7]=Y[n];
                                                        U[4]=7;
                                                        j[n]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return KA,LA,p(Y[b[T]],Y[k[T]]);elseif R==66 then
                                        Y[b[T]][Y[k[T]]]=Y[g[T]];
                                    else
                                        Y[b[T]]=Y[k[T]]==Y[g[T]];
                                    end;elseif R>=69 then
                                    if R<70 then
                                        Y[b[T]]=Y[g[T]]-Y[k[T]];elseif R==71 then
                                        Y[g[T]](Z[T],Y[k[T]]);
                                    else
                                        a={[9]=_,[5]=G,[8]=J,[6]=a};
                                        x,u=b[T],MA(FA);
                                        u(w,Y[x],Y[x+1],Y[x+2]);
                                        _=u;
                                        T=k[T];
                                    end;elseif R~=68 then
                                    Y[g[T]]=Y[k[T]](Y[b[T]]);
                                else
                                    Y[b[T]]=S[g[T]];
                                end;elseif R>=77 then
                                if R>=80 then
                                    if R>=81 then
                                        if R==82 then
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            x=k[T];
                                            return KA,KA,x,x+g[T]-1;
                                        else
                                            Y[k[T]]=Y[g[T]]%b[T];
                                        end;
                                    else
                                        local j,n,U=K,g[T],b[T];
                                        local N=j[3];
                                        j=N[6];
                                        local E=z(j[n],464949426);
                                        j[n]=E;
                                        n,j=N[5],E+1;
                                        N=hA(n,j);
                                        local Q,t;
                                        if N<128 then
                                            Q,t=N,j+1;
                                        else
                                            E=hA(n,j+1);
                                            if E<128 then
                                                Q,t=N-128+E*128,j+2;
                                            else
                                                local y=hA(n,j+2);
                                                if y<128 then
                                                    Q,t=N-128+(E-128)*128+y*16384,j+3;
                                                else
                                                    local B=hA(n,j+3);
                                                    Q,t=N-128+(E-128)*128+(y-128)*16384+B*2097152,j+4;
                                                end;
                                            end;
                                        end;
                                        for j=t,t+Q-1,1 do
                                            vA(n,j,(z(hA(n,j),U)));
                                        end;
                                        g[T],b[T],k[T],d[T]=9,166,106,50;
                                    end;elseif R<78 then
                                    Y[g[T]][A[T]]=Z[T];elseif R==79 then
                                    local j=V;
                                    if j then
                                        for n in e,j,nil do
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return KA,LA,p(Y[k[T]]);
                                else
                                    T=if Y[g[T]]then k[T]else b[T];
                                end;elseif R<74 then
                                if R==73 then
                                    x,u,X=k[T],g[T],b[T];
                                    c,o,v=x+X-1,x+u,p(Y[x](r(Y,x+1,x+u)));
                                    wA(v,1,X,x,Y);
                                else
                                    x=b[T]+1;
                                    for j=1,k[T],1 do
                                        u=D(z(g[T],j),127);
                                        g[x]=z(g[x],u);
                                        b[x]=z(b[x],u);
                                        k[x]=z(k[x],u);
                                        d[x]=z(d[x],u);
                                        x+=1;
                                    end;
                                    d[T]=50;
                                end;elseif R>=75 then
                                if R==76 then
                                    T=b[T];
                                else
                                    Y[g[T]]=Y[k[T]]+Y[b[T]];
                                end;
                            else
                                Y[g[T]](Y[b[T]]);
                            end;
                            T+=1;
                        end;
                    end;
                    if i==123 then
                        while true do
                            local R=d[T];
                            if R<30 then
                                if R<15 then
                                    if R>=7 then
                                        if R<11 then
                                            if R<9 then
                                                if R==8 then
                                                    local j=V;
                                                    if j then
                                                        for n in e,j,nil do
                                                            if j then
                                                                local U=j[n];
                                                                if U then
                                                                    U[5]=U;
                                                                    U[7]=Y[n];
                                                                    U[4]=7;
                                                                    j[n]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return KA,LA,p(Y[k[T]]);
                                                else
                                                    x=b[T]+1;
                                                    for j=1,g[T],1 do
                                                        u=D(z(k[T],j),127);
                                                        g[x]=z(g[x],u);
                                                        b[x]=z(b[x],u);
                                                        k[x]=z(k[x],u);
                                                        d[x]=z(d[x],u);
                                                        x+=1;
                                                    end;
                                                    d[T]=20;
                                                end;elseif R==10 then
                                                Y[g[T]]();
                                            else
                                                T=k[T];
                                            end;elseif R>=13 then
                                            if R~=14 then
                                                local j=V;
                                                if j then
                                                    for n in e,j,nil do
                                                        if j then
                                                            local U=j[n];
                                                            if U then
                                                                U[5]=U;
                                                                U[7]=Y[n];
                                                                U[4]=7;
                                                                j[n]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,LA,p(Z[T],Y[k[T]],Y[g[T]]);
                                            else
                                                I[A[T]]=s[T];
                                            end;elseif R==12 then
                                            Y[b[T]]=Y[k[T]]+g[T];
                                        else
                                            Y[g[T]]=Y[k[T]]..Y[b[T]];
                                        end;elseif R>=3 then
                                        if R<5 then
                                            if R~=4 then
                                                Y[g[T]]={};
                                            else
                                                x,u,X=b[T],k[T],g[T];
                                                c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                                o,v=D(X,O(1,c)-1),P(X,c);
                                                local j,n,U=g,T,w:gP(o);
                                                j[n]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,U)+(w:AP(2147483648,22)+w:AP(2147483647,(m((z(U,22)))))));
                                                local j,N,E,Q=b,T,w:gP(x),w:gP(u);
                                                j[N]=w:gP(z(E,102)+w:AP(330981751,4294967295)+(w:AP(3963985545,Q)+w:AP(3963985545,(m(Q)))));
                                                j,n,E,U=k,T,w:gP(u),w:gP(v);
                                                j[n]=w:gP(z(E,76)+w:AP(2239591604,4294967295)+(w:AP(2055375692,U)+w:AP(2055375692,(m(U)))));
                                                Q,N,U,n=d,T,w:gP(v),w:gP(o);
                                                Q[N]=w:gP(z(U,33)+w:AP(142013397,4294967295)+(w:AP(4152953899,n)+w:AP(4152953899,(m(n)))));
                                                T-=1;
                                            end;elseif R==6 then
                                            local j=V;
                                            if j then
                                                for n in e,j,nil do
                                                    if j then
                                                        local U=j[n];
                                                        if U then
                                                            U[5]=U;
                                                            U[7]=Y[n];
                                                            U[4]=7;
                                                            j[n]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return KA,LA,p(Y[k[T]],Y[g[T]],Y[b[T]]);
                                        else
                                            Y[k[T]]=Y[g[T]](Y[b[T]]);
                                        end;elseif R>=1 then
                                        if R~=2 then
                                            T=Y[b[T]];
                                        else
                                            Y[k[T]]=Y[b[T]][Y[g[T]]];
                                        end;
                                    else
                                        x,u,X,c=b[T],_();
                                        if u then
                                            Y[x+1]=X;
                                            Y[x+2]=c;
                                            T=k[T];
                                        end;
                                    end;elseif R>=22 then
                                    if R>=26 then
                                        if R>=28 then
                                            if R==29 then
                                                local j=b[T];
                                                Y[j],Y[g[T]]=Y[k[T]]();
                                            else
                                                x,u,X=b[T],k[T],g[T];
                                                c,o,v=x+X-1,x+u,p(Y[x](r(Y,x+1,x+u)));
                                                wA(v,1,X,x,Y);
                                            end;elseif R~=27 then
                                            x,u,X=g[T],b[T],k[T];
                                            c,o=Y[x],x+u;
                                            v=Y[o];
                                            wA(Y,x+1,o-1,X+1,c);
                                            wA(v,1,v[f],X+u,c);
                                        else
                                            Y[b[T]][Y[k[T]]]=s[T];
                                        end;elseif R>=24 then
                                        if R~=25 then
                                            Y[b[T]]=Y[g[T]][A[T]];
                                        else
                                            Y[k[T]]=g[T];
                                            Y[k[T+1]]=g[T+1];
                                            T+=1;
                                        end;elseif R~=23 then
                                        Y[b[T]]=p(Y[g[T]]());
                                    else
                                        x,u,X=b[T],g[T],k[T];
                                        c=X<16384 and 7 or(X<2097152 and 14 or 21);
                                        o,v=D(X,O(1,c)-1),P(X,c);
                                        local j,n,U,N=g,T,w:gP(u),w:gP(o);
                                        j[n]=w:gP(z(U,25)+w:AP(1418852935,4294967295)+(w:AP(2876114361,N)+w:AP(2876114361,(m(N)))));
                                        n,U,j=b,T,w:gP(x);
                                        n[U]=w:gP(w:AP(4294967295,j)+w:AP(1710116814,98)+(w:AP(2,(H(98,j)))+(w:AP(2584850481,4294967295)+w:AP(1710116815,(m(98))))));
                                        N,U,n=k,T,w:gP(o);
                                        N[U]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,n)+(w:AP(2147483648,11)+w:AP(2147483647,(m((z(n,11)))))));
                                        n,j,U,N=d,T,T,w:gP(v);
                                        local E=w:gP(U);
                                        n[j]=w:gP(z(N,39)+w:AP(39020690,4294967295)+(w:AP(4255946606,E)+w:AP(4255946606,(m(E)))));
                                        T-=1;
                                    end;elseif R>=18 then
                                    if R>=20 then
                                        if not(R~=21)then
                                            Y[k[T]]=g[T];
                                        end;elseif R==19 then
                                        x,u,X=g[T],b[T],k[T];
                                        c=Y[x];
                                        wA(Y,x+1,x+u,X+1,c);
                                    else
                                        Y[b[T]][Y[k[T]]]=Y[g[T]];
                                    end;elseif R<16 then
                                    local j=V;
                                    if j then
                                        for n in e,j,nil do
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return LA,LA,b[T],p(s[T],Y[k[T]]);elseif R==17 then
                                    local j=V;
                                    if j then
                                        for n in e,j,nil do
                                            if j then
                                                local U=j[n];
                                                if U then
                                                    U[5]=U;
                                                    U[7]=Y[n];
                                                    U[4]=7;
                                                    j[n]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return false,KA;
                                else
                                    Y[k[T]][s[T]]=b[T];
                                end;elseif R<45 then
                                if R<37 then
                                    if R>=33 then
                                        if R<35 then
                                            if R~=34 then
                                                Y[b[T]](A[T]);
                                            else
                                                Y[g[T]]=Y[b[T]]*k[T];
                                            end;elseif R~=36 then
                                            Y[b[T]]=Y[k[T]]==Y[g[T]];
                                        else
                                            Y[k[T]]=Z[T];
                                        end;elseif R>=31 then
                                        if R~=32 then
                                            Y[g[T]][Z[T]]=A[T];
                                        else
                                            Y[g[T]]=Y;
                                        end;
                                    else
                                        Y[g[T]]=I[Z[T]];
                                    end;elseif R<41 then
                                    if R>=39 then
                                        if R==40 then
                                            Y[k[T]](r(Y[g[T]],1,Y[g[T]][f]));
                                        else
                                            Y[k[T]](Y[g[T]]);
                                        end;elseif R~=38 then
                                        local j=V;
                                        if j then
                                            for n in e,j,nil do
                                                if j then
                                                    local U=j[n];
                                                    if U then
                                                        U[5]=U;
                                                        U[7]=Y[n];
                                                        U[4]=7;
                                                        j[n]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        x=b[T];
                                        return KA,KA,x,x+g[T]-1;
                                    else
                                        Y[g[T]]=Y[k[T]](Z[T]);
                                    end;elseif R>=43 then
                                    if R==44 then
                                        x=S[k[T]];
                                        x[5][x[4]]=Z[T];
                                    else
                                        Y[b[T]]=#Y[k[T]];
                                    end;elseif R~=42 then
                                    Y[k[T]]=g[T];
                                    Y[k[T+1]]=g[T+1];
                                    Y[k[T+2]]=g[T+2];
                                    T+=2;
                                else
                                    x=S[k[T]];
                                    Y[b[T]]=x[5][x[4]];
                                end;elseif R<52 then
                                if R>=48 then
                                    if R>=50 then
                                        if R==51 then
                                            x=S[k[T]];
                                            x[5][x[4]]=Y[b[T]];
                                        else
                                            T=if Y[k[T]]then b[T]else g[T];
                                        end;elseif R~=49 then
                                        Y[b[T]]=Y[g[T]];
                                    else
                                        Y[g[T]]=S[b[T]];
                                    end;elseif R<46 then
                                    local j,n,U=K,g[T],b[T];
                                    local K=j[3];
                                    j=K[6];
                                    local N=z(j[n],464949426);
                                    j[n]=N;
                                    n,j=K[5],N+1;
                                    N=hA(n,j);
                                    local E,Q;
                                    if N<128 then
                                        E,Q=N,j+1;
                                    else
                                        K=hA(n,j+1);
                                        if K<128 then
                                            E,Q=N-128+K*128,j+2;
                                        else
                                            local t=hA(n,j+2);
                                            if t<128 then
                                                E,Q=N-128+(K-128)*128+t*16384,j+3;
                                            else
                                                local y=hA(n,j+3);
                                                E,Q=N-128+(K-128)*128+(t-128)*16384+y*2097152,j+4;
                                            end;
                                        end;
                                    end;
                                    for K=Q,Q+E-1,1 do
                                        vA(n,K,(z(hA(n,K),U)));
                                    end;
                                    g[T],b[T],k[T],d[T]=124,130,31,20;elseif R==47 then
                                    Y[b[T]]=Y[g[T]]<A[T];
                                else
                                    local K=V;
                                    if K then
                                        for j in e,K,nil do
                                            if K then
                                                local n=K[j];
                                                if n then
                                                    n[5]=n;
                                                    n[7]=Y[j];
                                                    n[4]=7;
                                                    K[j]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return KA,LA,p(Y[k[T]],Y[b[T]]);
                                end;elseif R>=56 then
                                if R>=58 then
                                    local K;
                                    if R~=59 then
                                        x=s[T];
                                        local j,n,U=A[T],S,V;
                                        local S=j and#j/2 or 0;
                                        K=S>0 and{};
                                        local N;
                                        if K then
                                            N=U;
                                            for E=1,S,1 do
                                                local S=(E-1)*2;
                                                local Q,t=j[S+1],j[S+2];
                                                if Q==1 then
                                                    N=if not N then{}else N;
                                                    local S,j=N[t];
                                                    if not S then
                                                        S={[4]=t,[5]=Y};
                                                        N[t]=S;
                                                        j=S;
                                                    else
                                                        j=S;
                                                    end;
                                                    K[E]=j;elseif Q==2 then
                                                    K[E]=Y[t];elseif Q==0 then
                                                    K[E]={[5]=Y,[4]=t};elseif Q==3 then
                                                    K[E]=n[t];
                                                end;
                                            end;
                                        else
                                            N=U;
                                        end;
                                        V=N;
                                        X=w[x[1]](w,nil,K,x,nil,nil);
                                        IA(X,I);
                                        Y[b[T]]=X;
                                    else
                                        local S=V;
                                        if S then
                                            for I in e,S,nil do
                                                if S then
                                                    local j=S[I];
                                                    if j then
                                                        j[5]=j;
                                                        j[7]=Y[I];
                                                        j[4]=7;
                                                        S[I]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return KA,true,p(s[T]);
                                    end;
                                    u=K;elseif R==57 then
                                    x,u,X=g[T],b[T],k[T];
                                    c=x+u;
                                    Y[x]=p(Y[x](r(Y,x+1,c)));
                                else
                                    Y[b[T]][A[T]]=Y[g[T]];
                                end;elseif R>=54 then
                                if R~=55 then
                                    Y[g[T]]=Z[T]..Y[k[T]];
                                else
                                    x,u,X=b[T],k[T],g[T];
                                    c=x<16384 and 7 or(x<2097152 and 14 or 21);
                                    o,v=D(x,O(1,c)-1),P(x,c);
                                    local S,K,I=g,T,w:gP(X);
                                    S[K]=w:gP(z(I,116)+w:AP(958655027,4294967295)+(w:AP(3336312269,I)+w:AP(3336312269,(m(I)))));
                                    local K,c,X,x=b,T,w:gP(o),w:gP(v);
                                    K[c]=w:gP(z(X,55)+w:AP(597782045,4294967295)+(w:AP(3697185251,x)+w:AP(3697185251,(m(x)))));
                                    I,x,S,K=k,T,T,w:gP(u);
                                    c=w:gP(S);
                                    I[x]=w:gP(w:AP(3049628201,4294967295)+w:AP(4294967295,(m((z(K,102)))))+(w:AP(1245339096,c)+w:AP(1245339096,(m(c)))));
                                    I,c,X=d,T,w:gP(v);
                                    I[c]=w:gP(w:AP(790365738,X)+w:AP(790365738,56)+(w:AP(2714235820,(H(X,56)))+w:AP(790365739,(z(X,56)))));
                                    T-=1;
                                end;elseif R~=53 then
                                _=a[9];
                                J=a[8];
                                G=a[5];
                                a=a[6];
                            else
                                Y[k[T]]=Y[b[T]]+Y[g[T]];
                            end;
                            T+=1;
                        end;
                    end;
                end,...);
                if h then
                    if L then
                        if M then
                            return Y[F](r(C,1,C[f]));
                        else
                            return Y[F](r(Y,F+1,C));
                        end;elseif F then
                        if M then
                            return r(F,1,F[f]);
                        else
                            return r(Y,F,C);
                        end;
                    end;
                else
                    local S,K=V,Y;
                    if S then
                        for I in e,S,nil do
                            if S then
                                local h=S[I];
                                if h then
                                    h[5]=h;
                                    h[7]=K[I];
                                    h[4]=7;
                                    S[I]=nil;
                                end;
                            end;
                        end;
                    end;
                    W(w,L,T,l);
                end;
            end;
        end;
    end;
end,yQ=function(w,S,K,I,h,v,L,M)
    if v<=179 then
        local F=S+1;
        local C=w[35](K,F);
        return not(C<128)and 113 or 33,F,C,K;elseif v<=180 then
        return not(M==104)and 168 or 15,S,h,K;
    else
        local v,F,C,o=w[35](K,S+3),L-128,128*(M-128),(I-128)*16384;
        local w,K=F+2097152*v+(o+C),S+4;
        return 185,S,h,w;
    end;
end,[104]=bit32.bxor,[127]=string.gsub,kQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if I<=116 then
        if I<=115 then
            M(X,v,(w[104](K,C,L)));
            local M,C=4,(F*K+S)%256;
            w[84](X,M,(w[104](L,C,(w[35](h,o+M)))));
            M=5;
            local u=(S+F*C)%256;
            w[84](X,M,(w[104](u,w[35](h,o+M),L)));
            return 186,o,L,c,u,6;
        else
            local w,M=L-128,128*(c-128);
            local C=h*16384+(w+M);
            return 206,o+3,C,c,v,K;
        end;elseif I<=117 then
        local w=c-128;
        local I=F*128+w;
        return 215,o,L+2,I,v,K;
    else
        return 113<S and 4 or 147,o,L,c,v,K;
    end;
end,uQ=function(w,S)
    return w[81](S,1,S[w.p]);
end,U=function(w,S,K,I,h,v,L,M,F,C,o)
    if o<=147 then
        if o<=145 then
            local c,X,u=w[35](M,I+3),v-128,128*(L-128);
            local x,R=16384*(h-128)+(u+c*2097152)+X,4+I;
            return 76,F[1],F[2],C,R,x,L,h;elseif o<=146 then
            local c=I+1;
            return 167,F[1],F[2],C,c,v,L,h;
        else
            local c=w[35](M,I);
            return 128>c and 28 or 92,F[1],F[2],2,I,c,L,h;
        end;elseif o<=148 then
        local c,X=L-128+h*128,2+I;
        return 135,F[1],F[2],C,X,v,c,h;elseif o<=149 then
        local o,c,X,u=w[35](M,I+3),h-128,128*(K-128),(S-128)*16384;
        local w=2097152*o;
        local S,M=u+(X+c)+w,I+4;
        return 167,F[1],F[2],C,M,v,L,S;
    else
        L[K]=v;
        return 106,F[1],F[2],C,I,v,L,h;
    end;
end,e=function(w,S,K,I,h,v,L,M,F)
    if M<=130 then
        if M<=129 then
            I[h]=v-v%1;
            return 20,K[1],K[2],L,I;
        else
            local C=w[35](S,1+L);
            return not not(128<=C)and 74 or 156,K[1],K[2],L,C;
        end;elseif M<=131 then
        F[h]=I;
        return 152,K[1],K[2],L,I;elseif M<=132 then
        local h=w[35](S,1+L);
        return h<128 and 99 or 8,K[1],K[2],L,h;
    else
        local w,S=I-128+128*v,2+L;
        return 163,K[1],K[2],S,w;
    end;
end,[9]=table.insert,tP=function(w,S,K,I,h,v,L)
    if S<=63 then
        if S<=62 then
            local M=(K-1)*2;
            L[M+1]=w[41](h,3);
            L[2+M]=w[116](h,2);
            return 36,L,I,K,v;
        else
            local M=1+I;
            local F=w[35](h,M);
            return not(F<128)and 34 or 58,L,M,F,v;
        end;elseif S<=64 then
        local S=I-128+((K-128)*128+v*16384);
        return 101,L+3,S,K,v;
    else
        local S=w[35](h,I+1);
        return not(S<128)and 200 or 117,L,I,K,S;
    end;
end,eP=function(w,S,K,I,h,v,L,M,F)
    if L<=74 then
        local C,o,c=w[35](F,K+3),S-128,(M-128)*128;
        local X=16384*(h-128)+(o+(c+C*2097152));
        return 101,K+4,X,h,v,I;elseif L<=75 then
        local L=w[35](F,2+S);
        return not(L>=128)and 131 or 157,K,S,h,L,I;
    else
        local L=w[35](h,M+2);
        if not(L>=128)then
            return 10,K,S,L,v,I;
        else
            return 233,K,S,h,v,L;
        end;
    end;
end,[117]=bit32.countrz,JP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if c<=71 then
        if c<=70 then
            local x=I-128;
            local R=X*128+x;
            return 62,K,2+S,R;
        else
            h(L,C,(w[104](M,S,(o(I,v)))));
            local h,v=2,(M*X+F)%256;
            w[84](L,h,(w[104](S,w[35](I,h+K),v)));
            h=3;
            w[84](L,h,(w[104](S,(F+v*X)%256,(w[35](I,K+h)))));
            return 98,w[38](L,u),S,I;
        end;elseif c<=72 then
        X[F]=w[104](u*F,K);
        return 122,K,S,I;
    else
        local w=X-128;
        local h,v=128*I+w,S+2;
        return 173,K,S,h;
    end;
end,AQ=function(w,S,K,I,h,v,L,M,F,C)
    if S<=172 then
        if S<=171 then
            local o=1+M;
            local c=w[35](v,o);
            return not(128<=c)and 59 or 136,h,o,c,I;
        else
            return 98,h,w:C(F,C),M,I;
        end;elseif S<=173 then
        local S,o=w[112](F),1+0;
        local c=1-o;
        return 187,{h,o,F+0,c,nil},C,S,I;
    else
        local S,F,o,c=w[35](I,M+3),v-128,(L-128)*128,16384*(K-128);
        local w=2097152*S;
        local S,K=c+o+(F+w),M+4;
        return 173,h,C,M,S;
    end;
end,QP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if I<=52 then
        if I<=51 then
            local x,R,j,n,U=M+1,9,251,(c+86)%256,0;
            return 102,x,86,R,j,w[92](2),U,(R*n+j)%256,w[84],w[35],U+x;
        else
            C(v,K,h);
            local x,R=6,(S+u*X)%256;
            w[84](v,x,(w[104](w[35](F,c+x),R,M)));
            x=7;
            local j=(R*u+S)%256;
            w[84](v,x,(w[104](M,w[35](F,c+x),j)));
            return 98,w[24](v,o),M,F,S,v,K,X,C,h,L;
        end;elseif I<=53 then
        local I=w[35](M,o+2);
        if not not(I>=128)then
            return 106,c,M,F,S,I,K,X,C,h,L;
        else
            return 125,c,I,F,S,v,K,X,C,h,L;
        end;
    else
        local I=(K+c*v)%256;
        w[84](X,C,(w[104](F,w[35](o,C+M),I)));
        return 234,I,M,F,S,v,K,X,C,h,L;
    end;
end,[119]=coroutine.wrap,yP=function(w,S,K,I)
    local h,v,L,M,F,C,o,c,X,u,x=w[44],w[45],w.IP,w.YP,w[5],w.SP,1,S,I,K;
    while true do
        if o<=3 then
            if o<=1 then
                if o<=0 then
                    h(c,0);
                    o=6;
                else
                    o=v(c)=="string"and 5 or 7;
                end;elseif o<=2 then
                I=X[u];
                if I then
                    o,X,u,x=4,h,L,I;
                else
                    o,X,u=3,h,L;
                end;
            else
                o,x=4,"?";
            end;elseif o<=5 then
            if o<=4 then
                X(u..x..M..c,0);
                o=6;
            else
                o=F(c,C)and 2 or 0;
            end;elseif o<=6 then
            return;
        else
            h(c,1);
            o=6;
        end;
    end;
end,J=function(w,S,K,I,h,v,L,M,F,C,o)
    if F<=125 then
        if F<=123 then
            local c,X,u,x=w[35](K,3+L),v-128,128*(S-128),16384*(h-128);
            local R,j=u+(2097152*c+x)+X,L+4;
            return 120,M[1],M[2],j,R,S;elseif F<=124 then
            local c=w[35](K,1+L);
            return not(c<128)and 153 or 52,M[1],M[2],L,v,c;
        else
            local c=S-128;
            local X,u=128*(h-128)+I*16384+c,3+L;
            return 137,M[1],M[2],u,v,X;
        end;elseif F<=126 then
        local I=L+1;
        return 11,M[1],M[2],I,v,S;elseif F<=127 then
        o[C]=v;
        return 78,M[1],M[2],L,v,S;
    else
        local S=w[35](K,L);
        return S<128 and 61 or 62,M[1],M[2],L,v,S;
    end;
end,[45]=type,xP=function(w,S,K,I,h,v,L,M)
    if M<=22 then
        if M<=21 then
            local F=w[35](I,v+1);
            return 128>F and 112 or 220,F;
        else
            return not(125~=S)and 38 or 171,S;
        end;elseif M<=23 then
        return not(h==w[58](K,S%L+1,S%L+2))and 103 or 189,S;
    else
        return h==244 and 51 or 138,S;
    end;
end,[64]=function(w,S,S,K,I,I,I,I,I)
    local I,h,v,L,M,F,C,o,c,X,u,x,R,j,n,U,N,E,Q,t,y,B,W,V,b,s,A,r,k,d,f,Z=w[112],w[27],w.p,w[109],w[62],w[40],w[70],w[81],w[104],w[67],w[41],w[116],w[39],w[90],w[119],w.NP,w[35],w[84],w[21],1;
    while true do
        if t<=0 then
            return Z;
        else
            y=K[14];
            B=K[6];
            W=K[16];
            V=K[8];
            b=K[9];
            s=K[12];
            A=K[7];
            r=K[10];
            k=K[15];
            d=K[11];
            f=K[13];
            t,Z=0,function(...)
                local t,Z,q,g,e,l,J,G,Y,T;
                local i,a,_,O,D=B,A;
                local B,A=I(f),h();
                if a==206 then
                    while true do
                        local h=s[i];
                        if h<32 then
                            if h>=16 then
                                local f=i;
                                if h>=24 then
                                    if h>=28 then
                                        if h>=30 then
                                            if h==31 then
                                                g=S[V[f]];
                                                g[5][g[4]]=b[f];
                                            else
                                                g,q=V[f],d[f];
                                                O={[v]=q-g+1};
                                                L(B,g,q,1,O);
                                                B[r[f]]=O;
                                            end;elseif h~=29 then
                                            B[V[f]]=B[d[f]]>=B[r[f]];
                                        else
                                            B[d[f]]=B[r[f]]<=B[V[f]];
                                        end;elseif h<26 then
                                        if h==25 then
                                            Y,G,D,_=_[9],_[8],_[5],_[6];
                                        else
                                            B[r[f]]=w[V[f]];
                                        end;elseif h==27 then
                                        B[r[f]]=d[f]-B[V[f]];
                                    else
                                        a,i=d[f],r[f]+1;
                                        break;
                                    end;elseif h<20 then
                                    if h>=18 then
                                        if h==19 then
                                            g=S[r[f]];
                                            B[d[f]]=g[5][g[4]];
                                        else
                                            B[V[f]]=not B[d[f]];
                                        end;elseif h==17 then
                                        g,q,O=V[f],r[f],d[f];
                                        Z,J=B[g],g+q;
                                        e=B[J];
                                        L(B,g+1,J-1,O+1,Z);
                                        L(e,1,e.n,O+q,Z);
                                    else
                                        g=d[f];
                                        q,O,Z=B[g],B[g+1],B[g+2];
                                        B[g]=q(O,Z);
                                    end;elseif h>=22 then
                                    if h~=23 then
                                        g=S[V[f]];
                                        g[5][g[4]][B[d[f]]]=W[f];
                                    else
                                        g,q,O=d[f],V[f],r[f];
                                        Z=B[g];
                                        L(B,g+1,g+q,O+1,Z);
                                    end;elseif h~=21 then
                                    B[V[f]][W[f]]=B[d[f]];
                                else
                                    g,q={...},r[f];
                                    L(g,1,d[f],q,B);
                                end;elseif h<8 then
                                if h<4 then
                                    if h>=2 then
                                        if h~=3 then
                                            g=b[i];
                                            local f,P=W[i],S;
                                            local z=f and#f/2 or 0;
                                            local m,H=z>0 and{};
                                            if m then
                                                H=t;
                                                for p=1,z,1 do
                                                    local z=(p-1)*2;
                                                    local wA,SA=f[z+1],f[z+2];
                                                    if wA==1 then
                                                        H=if not H then{}else H;
                                                        local f,z=H[SA];
                                                        if not f then
                                                            f={[4]=SA,[5]=B};
                                                            H[SA]=f;
                                                            z=f;
                                                        else
                                                            z=f;
                                                        end;
                                                        m[p]=z;elseif wA==2 then
                                                        m[p]=B[SA];elseif wA==0 then
                                                        m[p]={[5]=B,[4]=SA};elseif wA==3 then
                                                        m[p]=P[SA];
                                                    end;
                                                end;
                                            else
                                                H=t;
                                            end;
                                            O=w[g[1]](w,nil,m,g,nil,nil);
                                            M(O,A);
                                            B[V[i]]=O;
                                            q,t=m,H;
                                        else
                                            local f=d[i];
                                            if t then
                                                local P=t[f];
                                                if P then
                                                    P[5]=P;
                                                    P[7]=B[f];
                                                    P[4]=7;
                                                    t[f]=nil;
                                                end;
                                            end;
                                        end;elseif h~=1 then
                                        g=S[r[i]];
                                        B[d[i]]=g[5][g[4]][B[V[i]]];
                                    else
                                        B[V[i]]=r[i];
                                    end;elseif h>=6 then
                                    if h==7 then
                                        B[d[i]]=B[r[i]][V[i]];
                                    else
                                        B[r[i]]=B[d[i]]==B[V[i]];
                                    end;elseif h~=5 then
                                    B[r[i]]=#B[V[i]];
                                else
                                    B[d[i]]={};
                                end;elseif h>=12 then
                                if h>=14 then
                                    if h==15 then
                                        i=r[i];
                                    else
                                        B[r[i]](B[V[i]],B[d[i]]);
                                    end;elseif h==13 then
                                    B[r[i]](B[d[i]]);
                                else
                                    B[d[i]]=W[i]+y[i];
                                end;elseif h<10 then
                                if h==9 then
                                    B[V[i]]=B[d[i]]<=r[i];
                                else
                                    g,q,O,Z=r[i],Y();
                                    if q then
                                        B[g+1]=O;
                                        B[g+2]=Z;
                                        i=d[i];
                                    end;
                                end;elseif h==11 then
                                B[V[i]]=B[r[i]][B[d[i]]];
                            else
                                i=if B[r[i]]then V[i]else d[i];
                            end;elseif h>=48 then
                            if h>=56 then
                                if h<60 then
                                    if h>=58 then
                                        if h~=59 then
                                            B[r[i]]=B[d[i]]<V[i];
                                        else
                                            i=if B[d[i]]<=V[i]then r[i]else i;
                                        end;elseif h==57 then
                                        B[V[i]]();
                                    else
                                        B[d[i]][B[V[i]]]=B[r[i]];
                                    end;elseif h<62 then
                                    if h~=61 then
                                        if t then
                                            for f in F,t,nil do
                                                if t then
                                                    local P=t[f];
                                                    if P then
                                                        P[5]=P;
                                                        P[7]=B[f];
                                                        P[4]=7;
                                                        t[f]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    else
                                        g,q,O=r[i],d[i],V[i];
                                        Z=g+q;
                                        B[g]=C(B[g](o(B,g+1,Z)));
                                    end;elseif h<63 then
                                    B[V[i]]=c(B[d[i]],B[r[i]]);elseif h~=64 then
                                    B[d[i]]=B[V[i]]+r[i];
                                else
                                    B[d[i]]=B[V[i]]-B[r[i]];
                                end;elseif h<52 then
                                if h<50 then
                                    if h==49 then
                                        g,q,O=d[i],V[i],r[i];
                                        Z=O<16384 and 7 or(O<2097152 and 14 or 21);
                                        J,e=u(O,X(1,Z)-1),x(O,Z);
                                        local f,P,z=r,w:gP(J),w:gP(i);
                                        f[i]=w:gP(c(P,86)+w:AP(3057196779,4294967295)+(w:AP(1237770517,z)+w:AP(1237770517,(R(z)))));
                                        V[i]=w:gP(c(w:gP(q),4)+w:AP(667679176,4294967295)+(w:AP(3627288120,4)+w:AP(3627288120,(R(4)))));
                                        P,f=d,w:gP(g);
                                        P[i]=w:gP(w:AP(522671152,f)+w:AP(522671152,41)+(w:AP(3249624992,(u(41,f)))+w:AP(3772296145,(c(f,41)))));
                                        P,z,f=s,w:gP(e),w:gP(i);
                                        P[i]=w:gP(c(z,94)+w:AP(247147976,4294967295)+(w:AP(4047819320,f)+w:AP(4047819320,(R(f)))));
                                        i-=1;
                                    else
                                        g=S[d[i]];
                                        g[5][g[4]]=B[r[i]];
                                    end;elseif h==51 then
                                    B[r[i]]=B[V[i]]%d[i];
                                else
                                    g,q,O=d[i],V[i],r[i];
                                    Z=g<16384 and 7 or(g<2097152 and 14 or 21);
                                    J,e=u(g,X(1,Z)-1),x(g,Z);
                                    local f,P,z=r,w:gP(O),w:gP(e);
                                    f[i]=w:gP(c(P,45)+w:AP(1961423760,4294967295)+(w:AP(2333543536,z)+w:AP(2333543536,(R(z)))));
                                    f,z,P=V,w:gP(q),w:gP(i);
                                    f[i]=w:gP(c(z,93)+w:AP(553221613,P)+(w:AP(553221613,93)+(w:AP(553221613,(c(P,93)))+w:AP(3188524070,(j(P,93))))));
                                    P,f,z=d,w:gP(J),w:gP(g);
                                    P[i]=w:gP(c(f,27)+w:AP(2710807637,4294967295)+(w:AP(1584159659,z)+w:AP(1584159659,(R(z)))));
                                    s[i]=w:gP(c(w:gP(e),107)+w:AP(1677701969,4294967295)+(w:AP(2617265327,107)+w:AP(2617265327,(R(107)))));
                                    i-=1;
                                end;elseif h>=54 then
                                if h==55 then
                                    B[r[i]]=B[V[i]]==d[i];
                                else
                                    _,g,q={[5]=D,[9]=Y,[8]=G,[6]=_},r[i],n(U);
                                    q(w,B[g],B[g+1],B[g+2]);
                                    i,Y=V[i],q;
                                end;elseif h==53 then
                                local f,P,z=K,r[i],V[i];
                                local m=f[3];
                                f=m[6];
                                local H=c(f[P],464949426);
                                f[P]=H;
                                f,P=m[5],H+1;
                                m=N(f,P);
                                local p,wA;
                                if m<128 then
                                    p,wA=m,P+1;
                                else
                                    H=N(f,P+1);
                                    if H<128 then
                                        p,wA=m-128+H*128,P+2;
                                    else
                                        local SA=N(f,P+2);
                                        if SA<128 then
                                            p,wA=m-128+(H-128)*128+SA*16384,P+3;
                                        else
                                            local KA=N(f,P+3);
                                            p,wA=m-128+(H-128)*128+(SA-128)*16384+KA*2097152,P+4;
                                        end;
                                    end;
                                end;
                                for P=wA,wA+p-1,1 do
                                    E(f,P,(c(N(f,P),z)));
                                end;
                                r[i],V[i],d[i],s[i]=231,211,32,45;
                            else
                                B[d[i]]=I(V[i]);
                            end;elseif h<40 then
                            if h<36 then
                                if h>=34 then
                                    if h~=35 then
                                        B[r[i]]=B[V[i]](B[d[i]]);
                                    else
                                        B[V[i]]=d[i]*B[r[i]];
                                    end;elseif h==33 then
                                    B[d[i]]=W[i];
                                else
                                    g,q,O=r[i],{...},d[i];
                                    L(q,1,g-1,O,B);
                                    B[O+g-1]=C(Q(g,...));
                                end;elseif h>=38 then
                                if h~=39 then
                                    B[r[i]]=B[d[i]]+B[V[i]];
                                else
                                    g,q,O=r[i],V[i],d[i];
                                    Z=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    J,e=u(q,X(1,Z)-1),x(q,Z);
                                    local Q,f,P=r,w:gP(g),w:gP(O);
                                    Q[i]=w:gP(c(f,29)+w:AP(1260999855,4294967295)+(w:AP(3033967441,P)+w:AP(3033967441,(R(P)))));
                                    Q,f,P=V,w:gP(J),w:gP(e);
                                    Q[i]=w:gP(c(f,124)+w:AP(2181823901,4294967295)+(w:AP(2113143395,P)+w:AP(2113143395,(R(P)))));
                                    P,Q=d,w:gP(O);
                                    P[i]=w:gP(w:AP(1511200879,Q)+w:AP(1511200879,48)+(w:AP(1272565538,(u(48,Q)))+w:AP(2783766418,(c(Q,48)))));
                                    Q,f,P=s,w:gP(e),w:gP(Z);
                                    Q[i]=w:gP(c(f,120)+w:AP(1738082336,4294967295)+(w:AP(2556884960,P)+w:AP(2556884960,(R(P)))));
                                    i-=1;
                                end;elseif h==37 then
                                B[V[i]]=B[r[i]]/d[i];
                            else
                                g=S[r[i]];
                                g[5][g[4]][B[d[i]]]=B[V[i]];
                            end;elseif h<44 then
                            if h>=42 then
                                if h==43 then
                                    B[r[i]]=c(B[d[i]],y[i]);
                                else
                                    g=V[i]+1;
                                    for Q=1,r[i],1 do
                                        q=u(c(d[i],Q),127);
                                        r[g]=c(r[g],q);
                                        V[g]=c(V[g],q);
                                        d[g]=c(d[g],q);
                                        s[g]=c(s[g],q);
                                        g+=1;
                                    end;
                                    s[i]=45;
                                end;elseif h~=41 then
                                i=B[r[i]];
                            else
                                B[d[i]]=B[V[i]]*r[i];
                            end;elseif h<46 then
                            if h~=45 then
                                B[d[i]][V[i]]=B[r[i]];
                            end;elseif h==47 then
                            B[V[i]]=B[d[i]]%W[i];
                        else
                            B[V[i]]=B[r[i]];
                        end;
                        i+=1;
                    end;
                end;
                if a==227 then
                    while true do
                        local h=V[i];
                        if h<26 then
                            if h<13 then
                                if h<6 then
                                    if h<3 then
                                        if h<1 then
                                            i=if B[d[i]]<=r[i]then s[i]else i;elseif h~=2 then
                                            g=S[s[i]];
                                            g[5][g[4]][W[i]]=B[d[i]];
                                        else
                                            B[s[i]]=W[i];
                                        end;elseif h>=4 then
                                        if h==5 then
                                            B[s[i]]=B[r[i]]<=d[i];
                                        else
                                            B[r[i]]=B[s[i]]%d[i];
                                        end;
                                    else
                                        B[r[i]]=b[i]+k[i];
                                    end;elseif h>=9 then
                                    if h<11 then
                                        if h==10 then
                                            g=S[s[i]];
                                            B[d[i]]=g[5][g[4]][B[r[i]]];
                                        end;elseif h==12 then
                                        i=B[s[i]];
                                    else
                                        B[r[i]]=B[s[i]]();
                                    end;elseif h<7 then
                                    g,q=r[i],B[s[i]];
                                    B[g+1]=q;
                                    B[g]=q[b[i]];elseif h~=8 then
                                    B[d[i]]=I(s[i]);
                                else
                                    B[s[i]]=B[d[i]](B[r[i]]);
                                end;elseif h<19 then
                                if h<16 then
                                    if h<14 then
                                        g=r[i]+1;
                                        for Q=1,s[i],1 do
                                            q=u(c(d[i],Q),127);
                                            s[g]=c(s[g],q);
                                            d[g]=c(d[g],q);
                                            r[g]=c(r[g],q);
                                            V[g]=c(V[g],q);
                                            g+=1;
                                        end;
                                        V[i]=9;elseif h~=15 then
                                        B[r[i]](B[d[i]]);
                                    else
                                        B[r[i]]=c(B[d[i]],B[s[i]]);
                                    end;elseif h>=17 then
                                    if h==18 then
                                        B[r[i]]=B[s[i]]-d[i];
                                    else
                                        B[s[i]]=d[i]*B[r[i]];
                                    end;
                                else
                                    g,q,O=s[i],r[i],d[i];
                                    Z,J,e=g+O-1,g+q,C(B[g](o(B,g+1,g+q)));
                                    L(e,1,O,g,B);
                                end;elseif h<22 then
                                if h<20 then
                                    B[d[i]]=r[i]-B[s[i]];elseif h==21 then
                                    g,q,O=d[i],s[i],r[i];
                                    Z=O<16384 and 7 or(O<2097152 and 14 or 21);
                                    J,e=u(O,X(1,Z)-1),x(O,Z);
                                    local Q,f=s,w:gP(q);
                                    Q[i]=w:gP(w:AP(3589964326,f)+w:AP(3589964326,84)+(w:AP(1410005940,(j(84,f)))+w:AP(3589964327,(c(f,84)))));
                                    local Q,P,z=d,w:gP(g),w:gP(q);
                                    Q[i]=w:gP(c(P,42)+w:AP(932289494,4294967295)+(w:AP(3362677802,z)+w:AP(3362677802,(R(z)))));
                                    z,f,P=r,w:gP(J),w:gP(e);
                                    z[i]=w:gP(c(f,101)+w:AP(4280865,4294967295)+(w:AP(4290686431,P)+w:AP(4290686431,(R(P)))));
                                    V[i]=w:gP(c(w:gP(e),87)+w:AP(382869353,4294967295)+(w:AP(3912097943,87)+w:AP(3912097943,(R(87)))));
                                    i-=1;
                                else
                                    B[s[i]]=B[d[i]]-B[r[i]];
                                end;
                            else
                                local Q=i;
                                if h<24 then
                                    if h~=23 then
                                        a,i=s[Q],r[Q]+1;
                                        break;
                                    else
                                        B[d[Q]]=#B[s[Q]];
                                    end;elseif h==25 then
                                    g=r[Q];
                                    q,O,Z=B[g],B[g+1],B[g+2];
                                    B[g]=q(O,Z);
                                else
                                    B[s[Q]]=B[d[Q]][W[Q]];
                                end;
                            end;elseif h>=39 then
                            if h>=46 then
                                if h>=49 then
                                    if h>=51 then
                                        if h~=52 then
                                            B[r[i]](B[s[i]],b[i]);
                                        else
                                            g=W[i];
                                            local Q,f=k[i],S;
                                            local P=Q and#Q/2 or 0;
                                            local z,m=P>0 and{};
                                            if z then
                                                m=t;
                                                for H=1,P,1 do
                                                    local P=(H-1)*2;
                                                    local p,wA=Q[P+1],Q[P+2];
                                                    if p==1 then
                                                        m=if not m then{}else m;
                                                        local Q,P=m[wA];
                                                        if not Q then
                                                            Q={[4]=wA,[5]=B};
                                                            m[wA]=Q;
                                                            P=Q;
                                                        else
                                                            P=Q;
                                                        end;
                                                        z[H]=P;elseif p==2 then
                                                        z[H]=B[wA];elseif p==0 then
                                                        z[H]={[5]=B,[4]=wA};elseif p==3 then
                                                        z[H]=f[wA];
                                                    end;
                                                end;
                                            else
                                                m=t;
                                            end;
                                            O=w[g[1]](w,nil,z,g,nil,nil);
                                            M(O,A);
                                            B[d[i]]=O;
                                            q,t=z,m;
                                        end;elseif h==50 then
                                        B[r[i]]=B[d[i]]+B[s[i]];
                                    else
                                        g,q,O=d[i],r[i],s[i];
                                        Z=B[g];
                                        L(B,g+1,g+q,O+1,Z);
                                    end;elseif h>=47 then
                                    if h~=48 then
                                        g=S[d[i]];
                                        g[5][g[4]]=B[r[i]];
                                    else
                                        B[d[i]]=B[s[i]][r[i]];
                                    end;
                                else
                                    B[r[i]]=B[d[i]]+s[i];
                                end;elseif h>=42 then
                                if h>=44 then
                                    if h==45 then
                                        i=d[i];
                                    else
                                        if t then
                                            for Q in F,t,nil do
                                                if t then
                                                    local f=t[Q];
                                                    if f then
                                                        f[5]=f;
                                                        f[7]=B[Q];
                                                        f[4]=7;
                                                        t[Q]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return k[i];
                                    end;elseif h==43 then
                                    g,q,O=s[i],d[i],r[i];
                                    Z=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    J,e=u(q,X(1,Z)-1),x(q,Z);
                                    local Q,f,P=s,w:gP(g),w:gP(q);
                                    Q[i]=w:gP(c(f,57)+w:AP(1752458288,4294967295)+(w:AP(2542509008,P)+w:AP(2542509008,(R(P)))));
                                    Q,f,P=d,w:gP(J),w:gP(e);
                                    Q[i]=w:gP(c(f,10)+w:AP(35399802,4294967295)+(w:AP(4259567494,P)+w:AP(4259567494,(R(P)))));
                                    P,Q,f=r,w:gP(O),w:gP(Z);
                                    P[i]=w:gP(c(Q,48)+w:AP(1583436892,4294967295)+(w:AP(2711530404,f)+w:AP(2711530404,(R(f)))));
                                    Q,f,P=V,w:gP(e),w:gP(q);
                                    Q[i]=w:gP(c(f,36)+w:AP(181214325,4294967295)+(w:AP(4113752971,P)+w:AP(4113752971,(R(P)))));
                                    i-=1;
                                else
                                    i=if B[s[i]]then r[i]else d[i];
                                end;elseif h<40 then
                                B[d[i]]=not B[s[i]];elseif h~=41 then
                                B[d[i]]();
                            else
                                B[r[i]]=d[i];
                            end;elseif h<32 then
                            if h>=29 then
                                if h<30 then
                                    B[r[i]]=w[d[i]];elseif h~=31 then
                                    B[d[i]]=B[s[i]]/r[i];
                                else
                                    B[r[i]]=B[d[i]]*B[s[i]];
                                end;elseif h<27 then
                                local Q,f,P=K,r[i],s[i];
                                local z=Q[3];
                                Q=z[6];
                                local m=c(Q[f],464949426);
                                Q[f]=m;
                                Q,f=z[5],m+1;
                                z=N(Q,f);
                                local H,p;
                                if z<128 then
                                    H,p=z,f+1;
                                else
                                    m=N(Q,f+1);
                                    if m<128 then
                                        H,p=z-128+m*128,f+2;
                                    else
                                        local wA=N(Q,f+2);
                                        if wA<128 then
                                            H,p=z-128+(m-128)*128+wA*16384,f+3;
                                        else
                                            local SA=N(Q,f+3);
                                            H,p=z-128+(m-128)*128+(wA-128)*16384+SA*2097152,f+4;
                                        end;
                                    end;
                                end;
                                for f=p,p+H-1,1 do
                                    E(Q,f,(c(N(Q,f),P)));
                                end;
                                r[i],s[i],d[i],V[i]=67,177,146,9;elseif h~=28 then
                                B[s[i]]=B[r[i]];
                            else
                                B[r[i]]=B[s[i]]<=B[d[i]];
                            end;elseif h>=35 then
                            if h>=37 then
                                if h~=38 then
                                    B[r[i]](B[d[i]],B[s[i]]);
                                else
                                    B[d[i]][s[i]]=B[r[i]];
                                end;elseif h==36 then
                                B[r[i]]=B[s[i]]==B[d[i]];
                            else
                                g,q,O=s[i],d[i],r[i];
                                Z=g<16384 and 7 or(g<2097152 and 14 or 21);
                                J,e=u(g,X(1,Z)-1),x(g,Z);
                                local Q,f=s,w:gP(J);
                                Q[i]=w:gP(c(f,82)+w:AP(2647725247,4294967295)+(w:AP(1647242049,f)+w:AP(1647242049,(R(f)))));
                                Q,f=d,w:gP(q);
                                Q[i]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,f)+(w:AP(2147483648,82)+w:AP(2147483647,(R((c(f,82)))))));
                                local f,P,z=r,w:gP(O),w:gP(Z);
                                f[i]=w:gP(c(P,123)+w:AP(2147483648,z)+(w:AP(2147483648,123)+w:AP(2147483648,(c(123,z)))));
                                P,z,Q=V,w:gP(e),w:gP(g);
                                P[i]=w:gP(c(z,69)+w:AP(358059580,4294967295)+(w:AP(3936907716,Q)+w:AP(3936907716,(R(Q)))));
                                i-=1;
                            end;elseif h>=33 then
                            if h~=34 then
                                g=S[d[i]];
                                g[5][g[4]][B[s[i]]]=B[r[i]];
                            else
                                B[s[i]]=B[d[i]]>=B[r[i]];
                            end;
                        else
                            g=S[s[i]];
                            B[d[i]]=g[5][g[4]];
                        end;
                        i+=1;
                    end;
                end;
                if a==236 then
                    while true do
                        local h=V[i];
                        if h>=38 then
                            if h>=57 then
                                if h<67 then
                                    if h>=62 then
                                        if h>=64 then
                                            if h<65 then
                                                B[r[i]]=B[s[i]];
                                                B[r[i+1]]=B[s[i+1]];
                                                i+=1;elseif h==66 then
                                                B[r[i]]=B[s[i]][d[i]];
                                            else
                                                B[d[i]]=B[s[i]]%r[i];
                                            end;elseif h==63 then
                                            B[s[i]]=B[r[i]]();
                                        else
                                            B[d[i]]=B[s[i]]<=B[r[i]];
                                        end;
                                    else
                                        local Q=i;
                                        if h<59 then
                                            if h==58 then
                                                g=r[Q]+1;
                                                for f=1,s[Q],1 do
                                                    q=u(c(d[Q],f),127);
                                                    r[g]=c(r[g],q);
                                                    s[g]=c(s[g],q);
                                                    d[g]=c(d[g],q);
                                                    V[g]=c(V[g],q);
                                                    g+=1;
                                                end;
                                                V[Q]=60;
                                            else
                                                a,i=r[Q],d[Q]+1;
                                                break;
                                            end;elseif h>=60 then
                                            if not(h~=61)then
                                                B[s[Q]]=B[r[Q]]*b[Q];
                                            end;
                                        else
                                            g,q,O=s[Q],r[Q],d[Q];
                                            Z,J,e=g+O-1,g+q,C(B[g](o(B,g+1,g+q)));
                                            L(e,1,O,g,B);
                                        end;
                                    end;elseif h<72 then
                                    if h>=69 then
                                        if h<70 then
                                            B[s[i]]=d[i]*B[r[i]];elseif h==71 then
                                            g,q,O=s[i],d[i],r[i];
                                            Z=q<2097152 and 7 or 14;
                                            J,e=u(q,X(1,Z)-1),x(q,Z);
                                            local Q,f,P=r,w:gP(O),w:gP(e);
                                            Q[i]=w:gP(c(f,18)+w:AP(6535310,4294967295)+(w:AP(4288431986,P)+w:AP(4288431986,(R(P)))));
                                            Q,f,P=s,w:gP(g),w:gP(e);
                                            Q[i]=w:gP(c(f,93)+w:AP(1224590255,4294967295)+(w:AP(3070377041,P)+w:AP(3070377041,(R(P)))));
                                            d[i]=w:gP(c(w:gP(J),105)+w:AP(349484785,4294967295)+(w:AP(3945482511,105)+w:AP(3945482511,(R(105)))));
                                            Q,f,P=V,w:gP(e),w:gP(i);
                                            Q[i]=w:gP(c(f,119)+w:AP(116984281,4294967295)+(w:AP(4177983015,P)+w:AP(4177983015,(R(P)))));
                                            i-=1;
                                        else
                                            B[d[i]]=B[r[i]]-s[i];
                                            B[d[i+1]]=B[s[i+1]]*r[i+1];
                                            B[s[i+2]]=B[d[i+2]]+B[r[i+2]];
                                            i+=2;
                                        end;elseif h==68 then
                                        B[d[i]]=B[r[i]]*B[s[i]];
                                    else
                                        B[r[i]]=not B[d[i]];
                                    end;elseif h<74 then
                                    if h==73 then
                                        g,q,O=s[i],d[i],r[i];
                                        Z=B[g];
                                        L(B,g+1,g+q,O+1,Z);
                                    else
                                        i=B[s[i]];
                                    end;elseif h<75 then
                                    B[s[i]](B[d[i]]);elseif h==76 then
                                    i=if B[d[i]]then s[i]else r[i];
                                else
                                    g,q,O=r[i],s[i],d[i];
                                    Z=g+q;
                                    B[g]=C(B[g](o(B,g+1,Z)));
                                end;elseif h>=47 then
                                if h>=52 then
                                    if h<54 then
                                        if h~=53 then
                                            g,q,O=s[i],d[i],r[i];
                                            Z=g<16384 and 7 or(g<2097152 and 14 or 21);
                                            J,e=u(g,X(1,Z)-1),x(g,Z);
                                            local Q,f,P=r,w:gP(O),w:gP(g);
                                            Q[i]=w:gP(c(f,94)+w:AP(2126164875,4294967295)+(w:AP(2168802421,P)+w:AP(2168802421,(R(P)))));
                                            P,Q,f=s,w:gP(J),w:gP(g);
                                            P[i]=w:gP(c(Q,11)+w:AP(1265341330,4294967295)+(w:AP(3029625966,f)+w:AP(3029625966,(R(f)))));
                                            d[i]=w:gP(c(w:gP(q),20)+w:AP(536086387,4294967295)+(w:AP(3758880909,20)+w:AP(3758880909,(R(20)))));
                                            Q,f,P=V,w:gP(e),w:gP(Z);
                                            Q[i]=w:gP(c(f,26)+w:AP(500786316,4294967295)+(w:AP(3794180980,P)+w:AP(3794180980,(R(P)))));
                                            i-=1;
                                        else
                                            i=if B[s[i]]<d[i]then r[i]else i;
                                        end;elseif h>=55 then
                                        if h==56 then
                                            g=S[d[i]];
                                            B[r[i]]=g[5][g[4]][B[s[i]]];
                                        else
                                            B[s[i]]=I(d[i]);
                                        end;
                                    else
                                        B[d[i]]=B[s[i]](o(B[r[i]],1,B[r[i]][v]));
                                    end;elseif h>=49 then
                                    if h<50 then
                                        B[d[i]]=k[i]+W[i];elseif h==51 then
                                        B[r[i]]=B[s[i]];
                                        B[s[i+1]]=r[i+1];
                                        i+=1;
                                    else
                                        B[d[i]]=w[r[i]];
                                    end;elseif h~=48 then
                                    if t then
                                        for Q in F,t,nil do
                                            if t then
                                                local f=t[Q];
                                                if f then
                                                    f[5]=f;
                                                    f[7]=B[Q];
                                                    f[4]=7;
                                                    t[Q]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return;
                                else
                                    B[r[i]]=s[i]-B[d[i]];
                                end;elseif h>=42 then
                                if h>=44 then
                                    if h<45 then
                                        g,q,O=r[i],s[i],d[i];
                                        Z=q<2097152 and 7 or 14;
                                        J,e=u(q,X(1,Z)-1),x(q,Z);
                                        local Q,f,P=r,w:gP(g),w:gP(e);
                                        Q[i]=w:gP(c(f,33)+w:AP(748749377,4294967295)+(w:AP(3546217919,P)+w:AP(3546217919,(R(P)))));
                                        Q,f=s,w:gP(J);
                                        Q[i]=w:gP(w:AP(1710919409,4294967295)+w:AP(4294967295,(R((c(f,0)))))+(w:AP(2584047888,0)+w:AP(2584047888,(R(0)))));
                                        P,Q=d,w:gP(O);
                                        P[i]=w:gP(w:AP(815994880,Q)+w:AP(815994880,108)+(w:AP(2662977536,(j(Q,108)))+w:AP(815994881,(c(Q,108)))));
                                        P,f,Q=V,w:gP(e),w:gP(Z);
                                        P[i]=w:gP(c(f,60)+w:AP(2176767120,4294967295)+(w:AP(2118200176,Q)+w:AP(2118200176,(R(Q)))));
                                        i-=1;elseif h==46 then
                                        B[s[i]]=B[d[i]]+B[r[i]];
                                    else
                                        B[s[i]]=B[r[i]]-B[d[i]];
                                    end;elseif h~=43 then
                                    B[s[i]]=w;
                                else
                                    B[r[i]]=B[s[i]];
                                end;elseif h>=40 then
                                if h~=41 then
                                    B[d[i]]=B[s[i]]<r[i];
                                else
                                    i=if B[r[i]]<=s[i]then d[i]else i;
                                end;elseif h~=39 then
                                B[r[i]]();
                            else
                                g=S[s[i]];
                                g[5][g[4]]=B[r[i]];
                            end;elseif h>=19 then
                            if h>=28 then
                                if h<33 then
                                    if h>=30 then
                                        if h>=31 then
                                            if h~=32 then
                                                local Q,f,P=K,s[i],r[i];
                                                local z=Q[3];
                                                Q=z[6];
                                                local m=c(Q[f],464949426);
                                                Q[f]=m;
                                                Q,f=z[5],m+1;
                                                m=N(Q,f);
                                                local H,p;
                                                if m<128 then
                                                    H,p=m,f+1;
                                                else
                                                    z=N(Q,f+1);
                                                    if z<128 then
                                                        H,p=m-128+z*128,f+2;
                                                    else
                                                        local wA=N(Q,f+2);
                                                        if wA<128 then
                                                            H,p=m-128+(z-128)*128+wA*16384,f+3;
                                                        else
                                                            local SA=N(Q,f+3);
                                                            H,p=m-128+(z-128)*128+(wA-128)*16384+SA*2097152,f+4;
                                                        end;
                                                    end;
                                                end;
                                                for f=p,p+H-1,1 do
                                                    E(Q,f,(c(N(Q,f),P)));
                                                end;
                                                s[i],r[i],d[i],V[i]=152,238,162,60;
                                            else
                                                B[r[i]]=B[s[i]]<=d[i];
                                            end;
                                        else
                                            B[d[i]]=K;
                                        end;elseif h~=29 then
                                        B[s[i]]=B[d[i]]%B[r[i]];
                                    else
                                        B[r[i]]=B[s[i]]+d[i];
                                    end;elseif h<35 then
                                    if h~=34 then
                                        B[d[i]]=x(B[r[i]],s[i]);
                                    else
                                        g,q,O=r[i],d[i],s[i];
                                        Z=g<16384 and 7 or(g<2097152 and 14 or 21);
                                        J,e=u(g,X(1,Z)-1),x(g,Z);
                                        local Q,f,P=r,w:gP(J),w:gP(e);
                                        Q[i]=w:gP(c(f,13)+w:AP(582867840,4294967295)+(w:AP(3712099456,P)+w:AP(3712099456,(R(P)))));
                                        f,P,Q=s,w:gP(O),w:gP(e);
                                        f[i]=w:gP(c(P,49)+w:AP(468152535,4294967295)+(w:AP(3826814761,Q)+w:AP(3826814761,(R(Q)))));
                                        f,Q=d,w:gP(q);
                                        f[i]=w:gP(w:AP(1698081351,Q)+w:AP(1698081351,92)+(w:AP(898804594,(j(92,Q)))+w:AP(1698081352,(c(Q,92)))));
                                        Q,f=V,w:gP(e);
                                        Q[i]=w:gP(c(f,80)+w:AP(17480250,4294967295)+(w:AP(4277487046,f)+w:AP(4277487046,(R(f)))));
                                        i-=1;
                                    end;elseif h>=36 then
                                    if h~=37 then
                                        B[s[i]]=B[r[i]]==d[i];
                                    else
                                        B[s[i]]=B[d[i]]-W[i];
                                    end;
                                else
                                    B[s[i]]=B[r[i]]~=d[i];
                                end;elseif h<23 then
                                if h>=21 then
                                    if h==22 then
                                        B[s[i]]=-B[d[i]];
                                    else
                                        B[d[i]]=B[s[i]]>=r[i];
                                    end;elseif h==20 then
                                    g=b[i];
                                    local Q,f=k[i],S;
                                    local k=Q and#Q/2 or 0;
                                    local P,z=k>0 and{};
                                    if P then
                                        z=t;
                                        for m=1,k,1 do
                                            local k=(m-1)*2;
                                            local H,p=Q[k+1],Q[k+2];
                                            if H==1 then
                                                z=if not z then{}else z;
                                                local Q,k=z[p];
                                                if not Q then
                                                    Q={[4]=p,[5]=B};
                                                    z[p]=Q;
                                                    k=Q;
                                                else
                                                    k=Q;
                                                end;
                                                P[m]=k;elseif H==2 then
                                                P[m]=B[p];elseif H==0 then
                                                P[m]={[5]=B,[4]=p};elseif H==3 then
                                                P[m]=f[p];
                                            end;
                                        end;
                                    else
                                        z=t;
                                    end;
                                    O=w[g[1]](w,nil,P,g,nil,nil);
                                    M(O,A);
                                    B[r[i]]=O;
                                    q,t=P,z;
                                else
                                    g,q,O=s[i],d[i],r[i];
                                    Z=O<2097152 and 7 or 14;
                                    J,e=u(O,X(1,Z)-1),x(O,Z);
                                    local Q,k,f=r,w:gP(J),w:gP(i);
                                    Q[i]=w:gP(c(k,83)+w:AP(225252178,4294967295)+(w:AP(4069715118,f)+w:AP(4069715118,(R(f)))));
                                    f,Q=s,w:gP(g);
                                    f[i]=w:gP(w:AP(1598886904,Q)+w:AP(1598886904,37)+(w:AP(1097193488,(u(37,Q)))+w:AP(2696080393,(c(Q,37)))));
                                    f,Q=d,w:gP(q);
                                    f[i]=w:gP(c(Q,87)+w:AP(1160971105,4294967295)+(w:AP(3133996191,Q)+w:AP(3133996191,(R(Q)))));
                                    Q,k,f=V,w:gP(e),w:gP(J);
                                    Q[i]=w:gP(c(k,81)+w:AP(416132894,4294967295)+(w:AP(3878834402,f)+w:AP(3878834402,(R(f)))));
                                    i-=1;
                                end;elseif h<25 then
                                if h==24 then
                                    B[s[i]]=w[b[i]];
                                else
                                    B[d[i]]=W[i];
                                end;elseif h>=26 then
                                if h~=27 then
                                    g=S[d[i]];
                                    B[s[i]]=g[5][g[4]];
                                else
                                    g=r[i];
                                    q,O,Z,J=B[g],B[g+1],B[g+2],B[g+3];
                                    B[g]=q(O,Z,J);
                                end;
                            else
                                B[s[i]]=r[i];
                                B[s[i+1]]=r[i+1];
                                i+=1;
                            end;elseif h<9 then
                            if h>=4 then
                                if h<6 then
                                    if h==5 then
                                        B[s[i]]=u(B[r[i]],d[i]);
                                    else
                                        B[d[i]][B[s[i]]]=B[r[i]];
                                    end;elseif h>=7 then
                                    if h==8 then
                                        B[r[i]]=c(B[d[i]],B[s[i]]);
                                    else
                                        B[r[i]]=B[d[i]]>s[i];
                                    end;
                                else
                                    i=if B[d[i]]==r[i]then s[i]else i;
                                end;elseif h<2 then
                                if h~=1 then
                                    B[r[i]][s[i]]=B[d[i]];
                                else
                                    g,q,O=s[i],r[i],d[i];
                                    Z=O<16384 and 7 or(O<2097152 and 14 or 21);
                                    J,e=u(O,X(1,Z)-1),x(O,Z);
                                    local Q,k,f=r,w:gP(q),w:gP(Z);
                                    Q[i]=w:gP(c(k,58)+w:AP(100856360,4294967295)+(w:AP(4194110936,f)+w:AP(4194110936,(R(f)))));
                                    f,Q=s,w:gP(g);
                                    f[i]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,Q)+(w:AP(2147483648,56)+w:AP(2147483647,(R((c(Q,56)))))));
                                    f,Q=d,w:gP(J);
                                    f[i]=w:gP(w:AP(56414686,4294967295)+w:AP(4238552611,Q)+(w:AP(4294967295,(R((c(Q,97)))))+w:AP(4238552611,(R(Q)))));
                                    k,f,Q=V,w:gP(e),w:gP(O);
                                    k[i]=w:gP(c(f,30)+w:AP(1681402004,4294967295)+(w:AP(2613565292,Q)+w:AP(2613565292,(R(Q)))));
                                    i-=1;
                                end;elseif h~=3 then
                                B[r[i]]=B[d[i]](B[s[i]]);
                            else
                                g=r[i];
                                q,O,Z=B[g],B[g+1],B[g+2];
                                B[g]=q(O,Z);
                            end;elseif h>=14 then
                            if h<16 then
                                if h~=15 then
                                    B[s[i]]=B[d[i]]>=W[i];
                                else
                                    B[s[i]]=B[d[i]][B[r[i]]];
                                end;elseif h<17 then
                                B[d[i]]=B[s[i]]*r[i];elseif h==18 then
                                B[s[i]]=r[i];
                            else
                                for Q=d[i],s[i],1 do
                                    B[Q]=nil;
                                end;
                            end;elseif h<11 then
                            if h==10 then
                                B[s[i]]=B[r[i]]>=B[d[i]];
                            else
                                B[d[i]]=B[r[i]]-s[i];
                            end;elseif h>=12 then
                            if h==13 then
                                B[d[i]]=B[s[i]]==B[r[i]];
                            else
                                if t then
                                    for h in F,t,nil do
                                        if t then
                                            local Q=t[h];
                                            if Q then
                                                Q[5]=Q;
                                                Q[7]=B[h];
                                                Q[4]=7;
                                                t[h]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return B[r[i]];
                            end;
                        else
                            i=s[i];
                        end;
                        i+=1;
                    end;
                end;
                if a==92 then
                    while true do
                        local h=s[i];
                        if h>=55 then
                            if h>=83 then
                                if h<97 then
                                    if h>=90 then
                                        if h>=93 then
                                            if h<95 then
                                                if not(h==94)then
                                                    g=S[d[i]];
                                                    B[V[i]]=g[5][g[4]];
                                                end;elseif h==96 then
                                                B[d[i]]=r[i];
                                                B[d[i+1]]=r[i+1];
                                                i+=1;
                                            else
                                                local Q,k,f=r[i],B[d[i]],y[i];
                                                local a,P=u(k,4294967295),u(f,4294967295);
                                                local k,f,z,m=u(a,65535),x(a,16),u(P,65535),x(P,16);
                                                B[Q]=u(k*z+X(u(k*m+f*z,65535),16),4294967295)%4294967296;
                                            end;elseif h>=91 then
                                            if h==92 then
                                                w[b[i]]=B[r[i]];
                                            else
                                                g,q,O=d[i],V[i],r[i];
                                                Z=g+q;
                                                B[g]=C(B[g](o(B,g+1,Z)));
                                            end;
                                        else
                                            g=S[r[i]];
                                            g[5][g[4]]=B[V[i]];
                                        end;elseif h<86 then
                                        if h<84 then
                                            i=B[V[i]];elseif h~=85 then
                                            B[r[i]]=B[d[i]]();
                                        else
                                            i=if B[V[i]]<=d[i]then r[i]else i;
                                        end;elseif h<88 then
                                        if h~=87 then
                                            B[d[i]]=B[r[i]]+B[V[i]];
                                        else
                                            B[r[i]]=w[d[i]];
                                        end;elseif h==89 then
                                        B[r[i]]=I(d[i]);
                                    else
                                        B[d[i]]=u(W[i],B[V[i]]);
                                    end;elseif h>=104 then
                                    if h>=107 then
                                        if h<109 then
                                            if h~=108 then
                                                Y,G,D,_=_[9],_[8],_[5],_[6];
                                            else
                                                B[V[i]]=c(b[i],W[i]);
                                            end;elseif h==110 then
                                            B[V[i]]=d[i]%B[r[i]];
                                        else
                                            if t then
                                                for I in F,t,nil do
                                                    if t then
                                                        local Q=t[I];
                                                        if Q then
                                                            Q[5]=Q;
                                                            Q[7]=B[I];
                                                            Q[4]=7;
                                                            t[I]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return W[i];
                                        end;elseif h>=105 then
                                        if h==106 then
                                            B[r[i]]=u(B[d[i]],y[i]);
                                        else
                                            B[r[i]]=B[V[i]]<d[i];
                                        end;
                                    else
                                        g=b[i];
                                        local I,Q=y[i],S;
                                        local S=I and#I/2 or 0;
                                        local k,f=S>0 and{};
                                        if k then
                                            f=t;
                                            for a=1,S,1 do
                                                local S=(a-1)*2;
                                                local P,z=I[S+1],I[S+2];
                                                if P==1 then
                                                    f=if not f then{}else f;
                                                    local S,I=f[z];
                                                    if not S then
                                                        S={[4]=z,[5]=B};
                                                        f[z]=S;
                                                        I=S;
                                                    else
                                                        I=S;
                                                    end;
                                                    k[a]=I;elseif P==2 then
                                                    k[a]=B[z];elseif P==0 then
                                                    k[a]={[5]=B,[4]=z};elseif P==3 then
                                                    k[a]=Q[z];
                                                end;
                                            end;
                                        else
                                            f=t;
                                        end;
                                        O=w[g[1]](w,nil,k,g,nil,nil);
                                        M(O,A);
                                        B[r[i]]=O;
                                        q,t=k,f;
                                    end;elseif h>=100 then
                                    if h<102 then
                                        if h~=101 then
                                            B[V[i]]=b[i];
                                        else
                                            g=d[i];
                                            q,O,Z,J=B[g],B[g+1],B[g+2],B[g+3];
                                            B[g]=q(O,Z,J);
                                        end;elseif h~=103 then
                                        B[V[i]]=r[i]*B[d[i]];
                                    else
                                        B[d[i]]=B[V[i]]%4294967296;
                                    end;elseif h<98 then
                                    B[r[i]]=B[V[i]]%B[d[i]];elseif h==99 then
                                    B[r[i]]=w[y[i]];
                                else
                                    B[d[i]]=B[r[i]];
                                end;elseif h<69 then
                                if h>=62 then
                                    if h<65 then
                                        if h<63 then
                                            g,q,O,Z=r[i],Y();
                                            if q then
                                                B[g+1]=O;
                                                B[g+2]=Z;
                                                i=V[i];
                                            end;elseif h~=64 then
                                            B[V[i]]=C(B[r[i]](B[d[i]]));
                                        else
                                            B[V[i]]=B[r[i]](b[i]);
                                        end;elseif h>=67 then
                                        if h~=68 then
                                            B[d[i]]();
                                        else
                                            B[d[i]]=u(B[r[i]],B[V[i]]);
                                        end;elseif h==66 then
                                        B[d[i]]=B[V[i]](B[r[i]]);
                                    else
                                        B[V[i]][b[i]]=W[i];
                                    end;elseif h<58 then
                                    if h>=56 then
                                        if h==57 then
                                            B[d[i]]=B[r[i]][V[i]];
                                        else
                                            i=if r[i]<B[d[i]]then V[i]else i;
                                        end;
                                    else
                                        B[d[i]]=j(B[V[i]],B[r[i]]);
                                    end;elseif h<60 then
                                    if h==59 then
                                        g,q,O=r[i],V[i],d[i];
                                        Z=O<16384 and 7 or(O<2097152 and 14 or 21);
                                        J,e=u(O,X(1,Z)-1),x(O,Z);
                                        local S,I,M=V,w:gP(q),w:gP(Z);
                                        S[i]=w:gP(c(I,54)+w:AP(3975487089,4294967295)+(w:AP(319480207,M)+w:AP(319480207,(R(M)))));
                                        I,M=d,w:gP(J);
                                        I[i]=w:gP(w:AP(2182550758,4294967295)+w:AP(2112416539,M)+(w:AP(4294967295,(R((c(M,46)))))+w:AP(2112416539,(R(M)))));
                                        I,S,M=r,w:gP(g),w:gP(i);
                                        I[i]=w:gP(c(S,115)+w:AP(333006838,4294967295)+(w:AP(3961960458,M)+w:AP(3961960458,(R(M)))));
                                        M,S=s,w:gP(e);
                                        M[i]=w:gP(w:AP(910627612,S)+w:AP(910627612,83)+(w:AP(2473712072,(j(83,S)))+w:AP(910627613,(c(S,83)))));
                                        i-=1;
                                    else
                                        B[d[i]]=A[W[i]];
                                    end;elseif h~=61 then
                                    B[r[i]]=u(y[i],b[i]);
                                else
                                    B[r[i]]=u(B[V[i]],d[i]);
                                end;elseif h<76 then
                                if h<72 then
                                    if h<70 then
                                        B[d[i]]=not B[V[i]];elseif h==71 then
                                        if t then
                                            for S in F,t,nil do
                                                if t then
                                                    local I=t[S];
                                                    if I then
                                                        I[5]=I;
                                                        I[7]=B[S];
                                                        I[4]=7;
                                                        t[S]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return B[d[i]];
                                    else
                                        B[V[i]]=c(B[r[i]],b[i]);
                                    end;elseif h<74 then
                                    if h==73 then
                                        B[V[i]]=r[i]-B[d[i]];
                                    else
                                        i=if B[r[i]]<V[i]then d[i]else i;
                                    end;elseif h~=75 then
                                    B[r[i]]=B[V[i]]<=B[d[i]];
                                else
                                    B[d[i]]=R(B[V[i]]);
                                end;elseif h>=79 then
                                if h>=81 then
                                    if h~=82 then
                                        B[r[i]](B[d[i]]);
                                    else
                                        B[r[i]]=x(B[d[i]],V[i]);
                                    end;elseif h==80 then
                                    B[V[i]]=C(B[r[i]](o(B[d[i]],1,B[d[i]][v])));
                                else
                                    g,q,O=V[i],r[i],d[i];
                                    Z=q<2097152 and 7 or 14;
                                    J,e=u(q,X(1,Z)-1),x(q,Z);
                                    local S,I,M=V,w:gP(g),w:gP(e);
                                    S[i]=w:gP(c(I,121)+w:AP(1910489630,4294967295)+(w:AP(2384477666,M)+w:AP(2384477666,(R(M)))));
                                    M,S,I=d,w:gP(O),w:gP(e);
                                    M[i]=w:gP(c(S,98)+w:AP(1129504271,4294967295)+(w:AP(3165463025,I)+w:AP(3165463025,(R(I)))));
                                    S,M=r,w:gP(J);
                                    S[i]=w:gP(w:AP(3649244302,M)+w:AP(3649244302,40)+(w:AP(1291445988,(j(40,M)))+(w:AP(3649244303,4294967295)+w:AP(645722993,(R((c(M,40))))))));
                                    I,S,M=s,w:gP(e),w:gP(J);
                                    I[i]=w:gP(c(S,58)+w:AP(250783487,4294967295)+(w:AP(4044183809,M)+w:AP(4044183809,(R(M)))));
                                    i-=1;
                                end;elseif h>=77 then
                                if h==78 then
                                    B[V[i]]=B[r[i]][B[d[i]]];
                                else
                                    g=r[i];
                                    q,O,Z=B[g],B[g+1],B[g+2];
                                    B[g]=q(O,Z);
                                end;
                            else
                                if t then
                                    for S in F,t,nil do
                                        if t then
                                            local I=t[S];
                                            if I then
                                                I[5]=I;
                                                I[7]=B[S];
                                                I[4]=7;
                                                t[S]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return;
                            end;elseif h<27 then
                            if h>=13 then
                                if h>=20 then
                                    if h<23 then
                                        if h>=21 then
                                            if h==22 then
                                                B[d[i]](B[V[i]],B[r[i]]);
                                            else
                                                B[r[i]]=B[V[i]]<=d[i];
                                            end;
                                        else
                                            g,q,O=d[i],r[i],V[i];
                                            Z=B[g];
                                            L(B,g+1,g+q,O+1,Z);
                                        end;elseif h>=25 then
                                        if h~=26 then
                                            B[d[i]]=c(y[i],B[r[i]]);
                                        else
                                            _,g,q={[5]=D,[9]=Y,[8]=G,[6]=_},d[i],n(U);
                                            q(w,B[g],B[g+1],B[g+2]);
                                            i,Y=r[i],q;
                                        end;elseif h~=24 then
                                        B[d[i]]=V[i]+B[r[i]];
                                    else
                                        if t then
                                            for S in F,t,nil do
                                                if t then
                                                    local I=t[S];
                                                    if I then
                                                        I[5]=I;
                                                        I[7]=B[S];
                                                        I[4]=7;
                                                        t[S]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return o(B[r[i]],1,B[r[i]][v]);
                                    end;elseif h>=16 then
                                    if h<18 then
                                        if h==17 then
                                            local S,I,M=d[i],B[V[i]],B[r[i]];
                                            local F,n=u(I,4294967295),u(M,4294967295);
                                            local I,M,U,Q=u(F,65535),x(F,16),u(n,65535),x(n,16);
                                            B[S]=u(I*U+X(u(I*Q+M*U,65535),16),4294967295)%4294967296;
                                        else
                                            local S,I,M=V[i],W[i],B[d[i]];
                                            local F,n=u(I,4294967295),u(M,4294967295);
                                            local I,M,U,Q=u(F,65535),x(F,16),u(n,65535),x(n,16);
                                            B[S]=u(I*U+X(u(I*Q+M*U,65535),16),4294967295)%4294967296;
                                        end;elseif h~=19 then
                                        g,q,O=r[i],V[i],d[i];
                                        Z,J=B[g],g+q;
                                        e=B[J];
                                        L(B,g+1,J-1,O+1,Z);
                                        L(e,1,e[v],O+q,Z);
                                    else
                                        B[V[i]]=W[i]+b[i];
                                    end;elseif h>=14 then
                                    if h==15 then
                                        local S=r[i];
                                        if t then
                                            local I=t[S];
                                            if I then
                                                I[5]=I;
                                                I[7]=B[S];
                                                I[4]=7;
                                                t[S]=nil;
                                            end;
                                        end;
                                    else
                                        B[V[i]][d[i]]=B[r[i]];
                                    end;
                                else
                                    local S,I,M=d[i],V[i],B[r[i]];
                                    local F,n=u(I,4294967295),u(M,4294967295);
                                    local I,M,U,Q=u(F,65535),x(F,16),u(n,65535),x(n,16);
                                    B[S]=u(I*U+X(u(I*Q+M*U,65535),16),4294967295)%4294967296;
                                end;elseif h>=6 then
                                if h<9 then
                                    if h<7 then
                                        B[V[i]](W[i]);elseif h==8 then
                                        B[V[i]]=B[d[i]][W[i]];
                                    else
                                        B[d[i]]=r[i];
                                    end;elseif h>=11 then
                                    if h~=12 then
                                        g,q=d[i],B[V[i]];
                                        B[g+1]=q;
                                        B[g]=q[W[i]];
                                    else
                                        B[r[i]]=w;
                                    end;elseif h~=10 then
                                    B[V[i]][r[i]]=d[i];
                                else
                                    B[r[i]]=j(B[V[i]],b[i]);
                                end;elseif h<3 then
                                if h>=1 then
                                    if h==2 then
                                        B[V[i]]=#B[r[i]];
                                    else
                                        B[V[i]]=B;
                                    end;
                                else
                                    g,q,O=d[i],r[i],V[i];
                                    Z=O<2097152 and 7 or 14;
                                    J,e=u(O,X(1,Z)-1),x(O,Z);
                                    local S,I,M=V,w:gP(J),w:gP(q);
                                    S[i]=w:gP(c(I,108)+w:AP(2794216255,4294967295)+(w:AP(1500751041,M)+w:AP(1500751041,(R(M)))));
                                    M,I=d,w:gP(g);
                                    M[i]=w:gP(c(I,115)+w:AP(1751124756,4294967295)+(w:AP(2543842540,I)+w:AP(2543842540,(R(I)))));
                                    I,M,S=r,w:gP(q),w:gP(J);
                                    I[i]=w:gP(c(M,58)+w:AP(970662199,4294967295)+(w:AP(3324305097,S)+w:AP(3324305097,(R(S)))));
                                    I,M,S=s,w:gP(e),w:gP(q);
                                    I[i]=w:gP(c(M,39)+w:AP(876463732,4294967295)+(w:AP(3418503564,S)+w:AP(3418503564,(R(S)))));
                                    i-=1;
                                end;elseif h>=4 then
                                if h==5 then
                                    B[d[i]]=B[V[i]]-r[i];
                                else
                                    g,q,O=r[i],V[i],d[i];
                                    Z=g+q;
                                    J=B[Z];
                                    e=J[v];
                                    l=q+e-1;
                                    J[v]=l;
                                    L(J,1,e,q,J);
                                    L(B,g+1,Z-1,1,J);
                                    B[g]=C(B[g](o(J,1,J[v])));
                                end;
                            else
                                B[V[i]]=c(B[d[i]],B[r[i]]);
                            end;elseif h>=41 then
                            if h>=48 then
                                if h>=51 then
                                    if h>=53 then
                                        if h~=54 then
                                            g,q,O=V[i],d[i],r[i];
                                            Z=O<16384 and 7 or(O<2097152 and 14 or 21);
                                            J,e=u(O,X(1,Z)-1),x(O,Z);
                                            local S,I,M=V,w:gP(g),w:gP(Z);
                                            S[i]=w:gP(c(I,43)+w:AP(121437186,4294967295)+(w:AP(4173530110,M)+w:AP(4173530110,(R(M)))));
                                            I,M,S=d,w:gP(q),w:gP(O);
                                            I[i]=w:gP(c(M,49)+w:AP(1051607856,4294967295)+(w:AP(3243359440,S)+w:AP(3243359440,(R(S)))));
                                            I,M,S=r,w:gP(J),w:gP(O);
                                            I[i]=w:gP(c(M,125)+w:AP(1603286472,4294967295)+(w:AP(2691680824,S)+w:AP(2691680824,(R(S)))));
                                            M,S,I=s,w:gP(e),w:gP(O);
                                            M[i]=w:gP(c(S,69)+w:AP(244419520,4294967295)+(w:AP(4050547776,I)+w:AP(4050547776,(R(I)))));
                                            i-=1;
                                        else
                                            w[r[i]]=B[V[i]];
                                        end;elseif h==52 then
                                        B[V[i]]=j(b[i],B[r[i]]);
                                    else
                                        B[d[i]][W[i]]=V[i];
                                    end;elseif h>=49 then
                                    if h==50 then
                                        B[r[i]]=B[V[i]]+d[i];
                                    else
                                        B[V[i]]=B[d[i]]/r[i];
                                    end;
                                else
                                    w[y[i]]=W[i];
                                end;elseif h<44 then
                                if h<42 then
                                    B[r[i]](B[d[i]]);
                                    B[d[i+1]]=B[r[i+1]][V[i+1]];
                                    B[r[i+2]](B[d[i+2]]);
                                    B[d[i+3]]=B[r[i+3]][V[i+3]];
                                    i+=3;elseif h==43 then
                                    B[V[i]]={};
                                else
                                    local S,I,M=K,d[i],r[i];
                                    local K=S[3];
                                    S=K[6];
                                    local F=c(S[I],464949426);
                                    S[I]=F;
                                    S,I=K[5],F+1;
                                    F=N(S,I);
                                    local j,n;
                                    if F<128 then
                                        j,n=F,I+1;
                                    else
                                        K=N(S,I+1);
                                        if K<128 then
                                            j,n=F-128+K*128,I+2;
                                        else
                                            local U=N(S,I+2);
                                            if U<128 then
                                                j,n=F-128+(K-128)*128+U*16384,I+3;
                                            else
                                                local Q=N(S,I+3);
                                                j,n=F-128+(K-128)*128+(U-128)*16384+Q*2097152,I+4;
                                            end;
                                        end;
                                    end;
                                    for K=n,n+j-1,1 do
                                        E(S,K,(c(N(S,K),M)));
                                    end;
                                    d[i],r[i],V[i],s[i]=20,156,233,94;
                                end;elseif h<46 then
                                if h~=45 then
                                    B[d[i]](B[r[i]],y[i]);
                                else
                                    g,q,O=d[i],V[i],r[i];
                                    Z,J,e=g+O-1,g+q,C(B[g](o(B,g+1,g+q)));
                                    L(e,1,O,g,B);
                                end;elseif h==47 then
                                B[d[i]][y[i]]=B[r[i]];
                            else
                                B[d[i]]=B[r[i]]%V[i];
                            end;elseif h<34 then
                            if h<30 then
                                if h>=28 then
                                    if h==29 then
                                        B[d[i]]=B[r[i]];
                                        B[d[i+1]]=r[i+1];
                                        i+=1;
                                    else
                                        g=V[i]+1;
                                        for S=1,r[i],1 do
                                            q=u(c(d[i],S),127);
                                            V[g]=c(V[g],q);
                                            d[g]=c(d[g],q);
                                            r[g]=c(r[g],q);
                                            s[g]=c(s[g],q);
                                            g+=1;
                                        end;
                                        s[i]=94;
                                    end;
                                else
                                    B[r[i]](B[d[i]]);
                                    B[d[i+1]]=B[r[i+1]][V[i+1]];
                                    B[r[i+2]](B[d[i+2]]);
                                    i+=2;
                                end;elseif h>=32 then
                                if h~=33 then
                                    B[V[i]][B[r[i]]]=B[d[i]];
                                else
                                    B[d[i]]=B[V[i]]>=B[r[i]];
                                end;elseif h~=31 then
                                B[r[i]]=B[V[i]]-B[d[i]];
                            else
                                g,q,O=V[i],d[i],r[i];
                                Z,J=g+O-1,g+q;
                                e=B[J];
                                l=e[v];
                                T=q+l-1;
                                e[v]=T;
                                L(e,1,l,q,e);
                                L(B,g+1,J-1,1,e);
                                J=C(B[g](o(e,1,e.n)));
                                L(J,1,O,g,B);
                            end;elseif h<37 then
                            if h>=35 then
                                if h==36 then
                                    i=r[i];
                                else
                                    local S,K,I=r[i],b[i],y[i];
                                    local v,L=u(K,4294967295),u(I,4294967295);
                                    local K,I,M,F=u(v,65535),x(v,16),u(L,65535),x(L,16);
                                    B[S]=u(K*M+X(u(K*F+I*M,65535),16),4294967295)%4294967296;
                                end;
                            else
                                i=if B[V[i]]then r[i]else d[i];
                            end;elseif h>=39 then
                            if h==40 then
                                B[r[i]]=X(B[d[i]],V[i]);
                            else
                                B[V[i]]=B[r[i]]~=b[i];
                            end;elseif h==38 then
                            g,q,O=r[i],V[i],d[i];
                            Z=q<16384 and 7 or(q<2097152 and 14 or 21);
                            J,e=u(q,X(1,Z)-1),x(q,Z);
                            local S,K,I=V,w:gP(J),w:gP(O);
                            S[i]=w:gP(c(K,46)+w:AP(312912466,4294967295)+(w:AP(3982054830,I)+w:AP(3982054830,(R(I)))));
                            K,I,S=d,w:gP(O),w:gP(J);
                            K[i]=w:gP(c(I,14)+w:AP(71173974,4294967295)+(w:AP(4223793322,S)+w:AP(4223793322,(R(S)))));
                            K,S,I=r,w:gP(g),w:gP(Z);
                            K[i]=w:gP(c(S,96)+w:AP(584537100,4294967295)+(w:AP(3710430196,I)+w:AP(3710430196,(R(I)))));
                            S,K=s,w:gP(e);
                            S[i]=w:gP(w:AP(2147483649,4294967295)+w:AP(2147483648,K)+(w:AP(2147483648,117)+w:AP(2147483647,(R((c(K,117)))))));
                            i-=1;
                        else
                            g,q,O=V[i],r[i],d[i];
                            Z=O<2097152 and 7 or 14;
                            J,e=u(O,X(1,Z)-1),x(O,Z);
                            local S,K,I=V,w:gP(g),w:gP(J);
                            S[i]=w:gP(c(K,41)+w:AP(1056477011,4294967295)+(w:AP(3238490285,I)+w:AP(3238490285,(R(I)))));
                            S,K,I=d,w:gP(J),w:gP(q);
                            S[i]=w:gP(c(K,2)+w:AP(624869926,4294967295)+(w:AP(3670097370,I)+w:AP(3670097370,(R(I)))));
                            K,I=r,w:gP(q);
                            K[i]=w:gP(w:AP(2544348085,I)+w:AP(2544348085,105)+(w:AP(3501238422,(u(105,I)))+w:AP(1750619212,(c(I,105)))));
                            K,S,I=s,w:gP(e),w:gP(q);
                            K[i]=w:gP(c(S,3)+w:AP(283820847,4294967295)+(w:AP(4011146449,I)+w:AP(4011146449,(R(I)))));
                            i-=1;
                        end;
                        i+=1;
                    end;
                end;
            end;
        end;
    end;
end,XQ=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if o<=194 then
        local X,u,x,R,j,n=1+C,9,251,(135+K)%256,w[92](12),0;
        local U=(R*u+x)%256;
        w[84](j,n,(w[104](U,135,(w[35](I,n+X)))));
        return 99,X,135,u,x,j,1,(U*u+x)%256;elseif o<=195 then
        local w,I,o=v[1],v[4],v[3];
        local X,u=w+I,I<=0;
        local w,x,R=not u,X>=o,X<=o;
        I=u and x or w and R;
        v[1]=X;
        if I then
            return 188,K,C,h,S,F,L,X;
        else
            return 108,K,C,h,S,F,L,c;
        end;
    else
        local w,I=C-128,(M-128)*128;
        local v=16384*h+w+I;
        return 177,3+K,v,h,S,F,L,c;
    end;
end,dQ=function(w,S,K,I,h,v,L,M,F)
    if h<=206 then
        if h<=205 then
            local C,o=F-128,128*(v-128);
            local c=16384*I+o+C;
            return 217,K,S+3,c,M,L;
        else
            local I=w[92](S);
            w[118](I,0,v,K,S);
            local C=K+S;
            return 98,I,S,F,M,L;
        end;elseif h<=207 then
        local I=w[35](M,S+2);
        if I<128 then
            return 97,K,S,F,I,L;
        else
            return 174,K,S,F,M,I;
        end;
    else
        return not not(195<v)and 16 or 2,K,S,F,M,L;
    end;
end,f=function(w,S,K,I,h,v,L,M,F,C)
    if S<=72 then
        local o,c,X,u=w[35](h,3+F),I-128,(M-128)*128,16384*(C-128);
        local h=o*2097152;
        local o,x=c+u+X+h,4+F;
        return 9,L[1],L[2],x,o,C,K;elseif S<=73 then
        local S=w[35](v,M);
        return not not(128<=S)and 130 or 168,L[1],L[2],F,I,S,K;
    else
        local S=w[35](v,2+M);
        return not(S>=128)and 113 or 98,L[1],L[2],F,I,C,S;
    end;
end,[59]=function(w,S,S,S,K,K,K)
    local K=S[8];
    return function()
        local S,I,h=K[3],K[25];
        while S do
            if I<=K[25]then
                local S,v,L,M={},(function(F,C,o)
                    local c,X,u,x,R,j,n,U,N=w[27](),K[3],K[47];
                    local E,Q,t,y,B,W,V,b,s=o,F,C;
                    while X do
                        local X,A,r,k,d,f;
                        if u<=K[7]then
                            if u<=K[51]then
                                if u<=K[46]then
                                    if u<=K[52]then
                                        if u<=K[25]then
                                            X=U-K[10];
                                            u,U=K[5],X;
                                        else
                                            u=B and K[42]or K[56];
                                        end;elseif u<=K[28]then
                                        A=N-n;
                                        u,N=K[22],A;elseif u<=K[42]then
                                        if not y then
                                            u=K[27];
                                        else
                                            u,x,R,j,n,U,N,E,Q,t=K[8],Q,t,E,x,R,j,n,U,N;
                                        end;
                                    else
                                        u=(U*K[12]+K[4])%K[41]==K[53]and K[11]or K[39];
                                    end;elseif u<=K[9]then
                                    if u<=K[27]then
                                        return U,N,n;elseif u<=K[6]then
                                        u=n==U and K[23]or K[2];
                                    else
                                        r=K[3];
                                        u,y=K[15],r;
                                    end;elseif u<=K[45]then
                                    u=n>U and K[23]or K[55];elseif u<=K[48]then
                                    k=K[50];
                                    u,B,W,V,b=K[31],k,n,U,N;
                                else
                                    A=n-K[10];
                                    u,n=A<K[29]and K[42]or K[9],A;
                                end;elseif u<=K[15]then
                                if u<=K[47]then
                                    if u<=K[37]then
                                        A=N+K[10];
                                        u,N=A>n and K[17]or K[20],A;
                                    else
                                        d,X=Q+t,t-E;
                                        u,Q,t=K[8],d,X;
                                    end;elseif u<=K[34]then
                                    o=N==K[53];
                                    u,B=K[52],o;elseif u<=K[11]then
                                    C=U==K[53];
                                    if C then
                                        u=K[34];
                                    else
                                        u,B=K[52],C;
                                    end;elseif K[3]then
                                    u=K[42];
                                else
                                    u,n,U,N,E,Q,t=K[38],W,V,b,n,U,N;
                                end;elseif u<=K[19]then
                                if u<=K[20]then
                                    f=K[3];
                                    u,s=K[17],f;elseif u<=K[59]then
                                    u=N==K[53]and K[23]or K[6];elseif n+U+N<K[53]then
                                    u,n,U,N=K[11],N,n,U;
                                else
                                    u=K[46];
                                end;elseif u<=K[5]then
                                u=K[3]and K[49]or K[59];elseif u<=K[33]then
                                u=U<N and K[60]or K[36];
                            else
                                u=U==n and K[24]or K[35];
                            end;elseif u<=K[38]then
                            if u<=K[22]then
                                if u<=K[23]then
                                    if u<=K[32]then
                                        r=K[3];
                                        u,y=K[42],r;
                                    else
                                        u=not B and K[19]or K[38];
                                    end;elseif u<=K[58]then
                                    F=y;
                                    if(U+N)%K[30]==K[16]then
                                        u=K[32];
                                    else
                                        u,y=K[51],F;
                                    end;elseif u<=K[31]then
                                    u=(n*U+N)%K[61]==K[53]and K[45]or K[25];
                                else
                                    u=n<K[53]and K[17]or K[43];
                                end;elseif u<=K[54]then
                                if u<=K[56]then
                                    u=n>K[1]and K[44]or K[58];elseif u<=K[2]then
                                    k=K[3];
                                    u,B=K[23],k;
                                else
                                    r=K[50];
                                    u,y=K[38],r;
                                end;elseif u<=K[8]then
                                if K[3]then
                                    u=K[54];
                                else
                                    u,n,U,N=K[27],E,Q,t;
                                end;elseif u<=K[49]then
                                f=K[50];
                                u,s=K[57],f;elseif K[3]then
                                u=K[48];
                            else
                                u,W,V,b=K[19],n,U,N;
                            end;elseif u<=K[24]then
                            if u<=K[26]then
                                if u<=K[55]then
                                    d,k=n+N,K[3];
                                    u,n,B=K[23],d,k;elseif u<=K[60]then
                                    d,A=n-K[10],N+K[10];
                                    u,n,N=K[22],d,A;
                                else
                                    u,n,U=K[3]and K[17]or K[57],U,n;
                                end;elseif u<=K[57]then
                                u=c[K[14]][K[13]](n,U)%K[18]==K[10]and K[37]or K[21];elseif u<=K[39]then
                                if c[K[14]][K[13]](c[K[14]][K[13]](U,N),n)%K[40]==K[53]then
                                    u=K[11];
                                else
                                    u,x,R,j,n,U,N=K[38],U,N,n,W,V,b;
                                end;
                            else
                                X=n-K[10];
                                u,n=K[35],X;
                            end;elseif u<=K[43]then
                            if u<=K[21]then
                                u=n==U and K[22]or K[33];elseif u<=K[36]then
                                X=U+N;
                                u,U=X>n*n and K[22]or K[28],X;
                            else
                                u=U==K[53]and K[17]or K[7];
                            end;elseif u<=K[44]then
                            return U,N,n;elseif u<=K[35]then
                            f=K[3];
                            u,s=K[26],f;
                        else
                            u=not s and K[59]or K[5];
                        end;
                    end;
                end)(K[10],K[16],K[18]);
                w:iP(S,0,v,L,M);
                I,h=K[52],S;
            else
                return h;
            end;
        end;
    end;
end,SP=":(%d+)[:\13\10]",GP=function(w,S,K,I,h,v,L,M)
    if L<=9 then
        if L<=8 then
            local F=M-128+h*128;
            return 19,K+2,I,F,v;
        else
            local h=w[35](S,2+K);
            return not not(h>=128)and 32 or 5,K,I,M,h;
        end;elseif L<=10 then
        local h=w[35](S,1+K);
        return not(128>h)and 7 or 30,K,I,M,h;
    else
        local I=w[35](S,K);
        return not not(128<=I)and 20 or 25,K,{},I,v;
    end;
end,[11]=pcall,gP=function(w,w)
    return w%4294967296;
end,z=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if K<=119 then
        if K<=118 then
            local X=(o+F*M)%256;
            w[84](h,C,(w[104](w[35](c,C+I),S,X)));
            return 159,v[1],v[2],X,S,M,o,C;
        else
            local c=C-128;
            local X,u=128*L+c,M+2;
            return 120,v[1],v[2],F,S,u,o,X;
        end;elseif K<=120 then
        I[o]=C;
        local I=w[35](h,M);
        return I<128 and 67 or 79,v[1],v[2],F,S,M,1,I;elseif K<=121 then
        local w,K=S-128,(M-128)*128;
        local I=w+16384*o+K;
        return 48,v[1],v[2],F,I,3,o,C;
    else
        local w=1+M;
        return 137,v[1],v[2],F,S,w,o,C;
    end;
end,q=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if L<=87 then
        if L<=86 then
            local X=c[8];
            X[0]=c[9];
            w[26](X,S);
            return 165,I,C[1],C[2],K,o;
        else
            c[K]=h;
            local S,h=w[112](v),w[112](v);
            c[11]=S;
            c[9]=h;
            h=1+0;
            local c=1-h;
            return 144,{v+0,c,I,nil,h},C[1],C[2],S,o;
        end;elseif L<=88 then
        return 138,I[3],C[1],C[2],K,o;elseif L<=89 then
        local S=w[35](M,F+1);
        return 128>S and 51 or 63,I,C[1],C[2],K,S;
    else
        return 33,I[5],C[1],C[2],K,o;
    end;
end,XP=function(w,S,K,I,h,v)
    if S<=4 then
        if S<=3 then
            return not(22>=I)and 183 or 126,h;
        else
            return not not(I>165)and 150 or 22,h;
        end;elseif S<=5 then
        local S=w[35](K,1);
        return S<128 and 182 or 92,S;
    else
        return not(v~=218)and 120 or 229,h;
    end;
end,[52]=string.pack,hQ=function(w,S,K,I,h,v,L)
    if L<=123 then
        if L<=122 then
            local M,F,C=I[1],I[4],I[5];
            local o,c=M+F,F<=0;
            local F,X,u=not c,o>=C,o<=C;
            M=c and X or F and u;
            I[1]=o;
            if M then
                return 72,K,o;
            else
                return 204,K,h;
            end;
        else
            return not(170>=v)and 210 or 179,K,h;
        end;elseif L<=124 then
        local I=w[35](K,S+1);
        if not not(128<=I)then
            return 207,K,I;
        else
            return 73,I,h;
        end;
    else
        local w,I=v-128,(h-128)*128;
        local v,L=16384*S+w+I,K+3;
        return 18,v,h;
    end;
end,[40]=next,NQ=function(w,w,S,K,I)
    if S<=164 then
        return 215,1+I,K;elseif S<=165 then
        return 68,1+I,K;
    else
        local S,h,v=w[5],w[2],w[1];
        local L,M=S+h,h<=0;
        local S,h,F=not M,L>=v,L<=v;
        v=M and h or S and F;
        w[5]=L;
        if v then
            return 140,I,L;
        else
            return 133,I,K;
        end;
    end;
end,HQ=function(w,S,K,I,h,v,L,M,F)
    if L<=224 then
        local C=w[35](h,F+2);
        return not(128<=C)and 176 or 145,v,F,I,K,C;elseif L<=225 then
        local h=F-128;
        local L=S*128+h;
        return 206,2+v,L,I,K,M;
    else
        local S=I+K;
        local I=w[35](F,S);
        if 128>I then
            return 209,v,S,I,K,M;
        else
            return 60,v,F,S,I,M;
        end;
    end;
end,CP=function(w,S,K,I,h,v,L,M)
    if L<=30 then
        if L<=29 then
            local F,C,o,c=w[35](M,h+3),v-128,(S-128)*128,(I-128)*16384;
            local X=F*2097152;
            F=c+(C+o+X);
            return 1,19,M,h+4,F,S,I;
        else
            local F=I-128+K*128;
            return 1,14,M,h+2,v,S,F;
        end;elseif L<=31 then
        return 2;elseif L<=32 then
        local L,F,C,o=w[35](M,3+h),S-128,(I-128)*128,(K-128)*16384;
        local w=L*2097152+(o+C+F);
        return 1,24,M,4+h,v,w,I;
    else
        return 1,26,M+1,h,v,S,I;
    end;
end,Y=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if F<=1 then
        if F<=0 then
            local u=w[35](h,2+K);
            return 128>u and 1 or 72,c[1],c[2],K,I,M,u,o,S;
        else
            local u=I-128;
            local x,R=128*(M-128)+16384*L+u,K+3;
            return 9,c[1],c[2],R,x,M,L,o,S;
        end;elseif F<=2 then
        local u,x=w[35](X,M),M+1;
        w[51](h,I+v,u,L);
        return not c[1][4]and 162 or 18,c[1],c[2],K,I,M,L,o,S;elseif F<=3 then
        local h=w[35](X,2+M);
        return not not(h>=128)and 17 or 112,c[1],c[2],K,I,M,L,o,h;
    else
        local w,h=o-128,(S-128)*128;
        local v,F=w+C*16384+h,M+3;
        return 167,c[1],c[2],K,I,F,L,v,S;
    end;
end,W=function(w,S,K,I,h,v,L,M)
    if L<=80 then
        local F,C=M[11],M[14];
        F[0]=M[9];
        C[0]=M[12];
        w[26](F,S);
        w[26](C,S);
        return 165,h[1],h[2],I;elseif L<=81 then
        local L=w[35](K,2+v);
        return not not(L>=128)and 101 or 64,h[1],h[2],L;
    else
        local K,v,L,F=M[14],M[16],M[15],M[9];
        K[0]=M[8];
        v[0]=M[10];
        L[0]=M[12];
        F[0]=M[11];
        w[26](K,S);
        w[26](v,S);
        w[26](L,S);
        w[26](F,S);
        return 165,h[1],h[2],I;
    end;
end,i=function(w,S,K,I,h,v,L)
    if v<=12 then
        local M=S+1;
        return 120,K[1],K[2],M,I;elseif v<=13 then
        local v=w[35](h,S+2);
        return not(128<=v)and 143 or 55,K[1],K[2],S,v;
    else
        local w,h,v=L[1],L[3],L[4];
        local M,F=w+h,h<=0;
        local w,C,o=not F,M>=v,M<=v;
        h=F and C or w and o;
        L[1]=M;
        if h then
            return 100,K[1],K[2],S,M;
        else
            return 5,K[1],K[2],S,I;
        end;
    end;
end,[35]=buffer.readu8,L=function(w,S,K,I,h,v,L,M,F,C)
    if h<=142 then
        local o=w[35](K,1+v);
        return not(o>=128)and 148 or 59,M[1],M[2],L,v,S,o;elseif h<=143 then
        local w,K=L-128,(F-128)*128;
        local h,F=S*16384+(w+K),3+v;
        return 27,M[1],M[2],h,F,S,C;
    else
        local w,K,h=I[2],I[5],I[1];
        local F,o=w+K,K<=0;
        local w,c,X=not o,F>=h,F<=h;
        K=o and c or w and X;
        I[2]=F;
        if K then
            return 128,M[1],M[2],L,v,F,C;
        else
            return 88,M[1],M[2],L,v,S,C;
        end;
    end;
end,[37]=function(w,w,w,S)
    return function()
        local S=0;
        while true do
            if S<=0 then
                w[1][5][w[1][4]],S=(269123*w[1][5][w[1][4]]+188968225)%268435456,1;
            else
                return;
            end;
        end;
    end;
end,MQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if v<=187 then
        if v<=186 then
            local u=(F*K+I)%256;
            w[84](C,L,(w[104](w[35](S,L+M),h,u)));
            local x,R=7,(I+u*F)%256;
            w[84](C,x,(w[104](R,h,(w[35](S,x+M)))));
            return 80,M,h,c,8,I+R*F,256;
        else
            local u,x,R=X[4],X[2],X[3];
            local j,n=u+x,x<=0;
            local x,U,N=not n,j>=R,j<=R;
            u=n and U or x and N;
            X[4]=j;
            if u then
                return 163,M,h,j,K,L,o;
            else
                return 135,M,h,c,K,L,o;
            end;
        end;elseif v<=188 then
        local v=(M*I+C)%256;
        w[84](K,L,(w[104](w[35](S,L+h),v,F)));
        return 195,v,h,c,K,L,o;
    else
        return 103,M,1+h,c,K,L,o;
    end;
end,hP=function(w,S,K,I,h,v,L,M,F)
    if K<=13 then
        if K<=12 then
            local C=v-128;
            local o=(S-128)*128+(C+16384*I);
            return 14,L,M+3,h,F,o;
        else
            local S=w[35](L,M+1);
            if 128>S then
                return 18,S,M,h,F,v;
            else
                return 4,L,M,h,S,v;
            end;
        end;elseif K<=14 then
        h[F]=v;
        return 6,L,M,h,F,v;elseif K<=15 then
        local S,K=h-128,(F-128)*128;
        local I=16384*v+(S+K);
        return 19,L,3+M,I,F,v;
    else
        local S=w[35](L,M+2);
        return not(128<=S)and 15 or 29,L,M,h,F,S;
    end;
end,jQ=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if c<=108 then
        if c<=107 then
            local X=w[35](K,1+h);
            return 128>X and 222 or 121,o,M,h,C,I,X,F,v,L;
        else
            local K,X=o[5],w[35](v,C);
            return not(128>X)and 5 or 236,K,X,h,C,I,S,F,v,L;
        end;elseif c<=109 then
        local K=w[35](v,1+h);
        return not(128<=K)and 70 or 224,o,M,h,C,K,S,F,v,L;
    else
        local S,K,v,L,F,C=1+h,9,251,(245+M)%256,w[92](8),0;
        local h=(v+L*K)%256;
        w[84](F,C,(w[104](w[35](I,C+S),h,245)));
        return 96,o,S,245,K,I,v,F,1,(h*K+v)%256;
    end;
end,[65]=coroutine.status,YP=": ",[24]=buffer.readf64,[49]=buffer.len,IQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if c<=146 then
        if c<=145 then
            local u,x,R=w[35](L,X+3),v-128,128*(F-128);
            local j=16384*(K-128)+(u*2097152+(x+R));
            return 62,X+4,j,L,I;
        else
            return 90,1+X,v,L,I;
        end;elseif c<=147 then
        return 70<K and 180 or 55,X,v,L,I;
    else
        M(o,L,S);
        local S,L=4,(C*I+K)%256;
        w[84](o,S,(w[104](L,X,(w[35](F,h+S)))));
        S=5;
        local I=(K+L*C)%256;
        w[84](o,S,(w[104](I,w[35](F,h+S),X)));
        return 39,X,v,6,K+C*I;
    end;
end,X=function(w,w,S,K,I,h,v,L)
    if h<=49 then
        if h<=48 then
            return v==2 and 53 or 6,I[1],I[2],S,K,w;
        else
            local v=1+S;
            return 158,I[1],I[2],v,K,w;
        end;elseif h<=50 then
        local v=K-128;
        local M,F=128*(w-128)+(v+L*16384),3+S;
        return 120,I[1],I[2],F,M,w;elseif h<=51 then
        local h=w-128;
        local v,M=128*L+h,2+S;
        return 167,I[1],I[2],M,K,v;
    else
        local h,v=K-128+128*w,S+2;
        return 87,I[1],I[2],v,h,w;
    end;
end,A=function(w,S,K,I,h,v,L,M,F,C)
    if L<=22 then
        if L<=21 then
            C[M]=h;
            return 144,I[1],I[2],F,M,h;
        else
            local C=w[35](K,F);
            return not(C>=128)and 49 or 19,I[1],I[2],F,M,C;
        end;elseif L<=23 then
        local C,o,c,X=w[35](K,F+3),h-128,(S-128)*128,16384*(v-128);
        local w,S=2097152*C+o+X+c,F+4;
        return 21,I[1],I[2],S,M,w;elseif L<=24 then
        local w=M-128;
        local S,K=h*128+w,2+F;
        return 131,I[1],I[2],K,S,h;
    else
        local w=1+F;
        return 27,I[1],I[2],w,M,h;
    end;
end,qP=function(w,S,K,I,h,v,L,M)
    if v<=41 then
        if v<=40 then
            local F,C,o,c=w[35](M,L+3),I-128,(h-128)*128,(S-128)*16384;
            local X=2097152*F+(C+(o+c));
            return 215,K,4+L,X;
        else
            local F,C,o,c=1+L,(K+69)%256,w[92](1),0;
            w[84](o,c,(w[104]((251+C*9)%256,w[35](h,c+F),69)));
            return 98,w[35](o,M),L,I;
        end;elseif v<=42 then
        return 98,L(K,M,I),L,I;
    else
        local w=I-128+(128*(h-128)+16384*S);
        return 215,K,L+3,w;
    end;
end,kP=function(w,S,K,I,h,v,L,M,F)
    if S<=5 then
        if S<=4 then
            local C=w[35](h,L+2);
            if not not(128<=C)then
                return 23,h,L,v,C,F;
            else
                return 21,C,L,v,I,F;
            end;
        else
            local C=v-128;
            local o=(I-128)*128+16384*M+C;
            return 24,h,3+L,o,I,F;
        end;elseif S<=6 then
        local S,M,C=K[1],K[3],K[4];
        local o,c=S+M,M<=0;
        local S,X,u=not c,o>=C,o<=C;
        M=c and X or S and u;
        K[1]=o;
        if M then
            return 1,h,L,o,I,F;
        else
            return 28,h,L,v,I,F;
        end;
    else
        local S=w[35](h,2+L);
        return not(128<=S)and 12 or 22,h,L,v,I,S;
    end;
end,lP=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if I<=79 then
        local I,u,x,R=w[35](K,S+3),o-128,128*(X-128),(C-128)*16384;
        local X=I*2097152+(u+R)+x;
        return 206,S+4,X,c,v,h,L;
    else
        local I=v%h;
        w[84](F,c,(w[104](w[35](C,c+S),I,o)));
        local h,v=9,(M+K*I)%256;
        w[84](F,h,(w[104](v,w[35](C,h+S),o)));
        return 57,S,o,10,(M+v*K)%256,w[84],w[35];
    end;
end,[95]=string.char,[109]=table.move,[113]=Vector2.new,g=function(w,S,K,I,h,v,L,M)
    if S<=18 then
        w[111](h,L[1]);
        return 165,L[1],L[2],K,I;elseif S<=19 then
        local S=w[35](M,1+v);
        return not(S<128)and 81 or 37,L[1],L[2],K,S;
    else
        local w=K+1;
        return 71,L[1],L[2],w,I;
    end;
end,[76]=buffer.writei16,YQ=function(w,S,K,I,h,v,L)
    if L<=149 then
        local M=K-128;
        return 141,(S-128)*128+16384*h+M,3;elseif L<=150 then
        return not not(I<169)and 110 or 162,K,S;
    else
        local K=1+S;
        local S=w[35](v,K);
        return not not(128<=S)and 128 or 11,K,S;
    end;
end,[80]=bit32.lrotate,iQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u,x)
    if I<=161 then
        if I<=160 then
            local R,j=x-128+128*v,c+2;
            return 18,K,L,v,M,R,x,X,C,S,F,h,u,o;
        else
            return 101,K,1+L,v,M,c,x,X,C,S,F,h,u,o;
        end;elseif I<=162 then
        local I,R,j,n,U=v+1,9,251,(130+L)%256,0;
        return 105,K,I,130,R,c,x,j,w[92](2),U,(j+n*R)%256,w[84],w[35],I+U;
    else
        local I,x=w[112](c),1+0;
        return 122,{1-x,K,nil,x,c+0},L,v,M,c,I,X,C,S,F,h,u,o;
    end;
end,mP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if F<=104 then
        local x=w[35](L,2+c);
        return not(128<=x)and 196 or 81,c,L,x;elseif F<=105 then
        S(I,o,(w[104](C,X(K,u),h)));
        local S=1;
        w[84](I,S,(w[104](C,(v+h*M)%256,(w[35](K,c+S)))));
        return 98,w[93](I,L),L,K;
    else
        local S,h,M,F=w[35](C,L+3),K-128,128*(v-128),16384*(I-128);
        local w,I=M+(h+(2097152*S+F)),4+L;
        return 18,c,w,K;
    end;
end,_Q=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if C<=202 then
        if C<=201 then
            local x=M+1;
            local R=w[35](c,x);
            return R<128 and 161 or 114,S,x,R,L,h,F,I,o;
        else
            local c=w[35](v,1+K);
            return not not(c>=128)and 192 or 50,S,K,M,c,h,F,I,o;
        end;elseif C<=203 then
        local C=F%I;
        w[84](X,h,(w[104](w[35](v,h+K),C,M)));
        local c,x=9,(L*C+u)%256;
        w[84](X,c,(w[104](M,x,(w[35](v,c+K)))));
        return 82,S,K,M,L,10,(x*L+u)%256,w[84],w[35];
    else
        local w=S[2];
        M[L]=v;
        return 187,w,K,M,L,h,F,I,o;
    end;
end,n=function(w,...)
    return(...)[...];
end,UP=function(w,S,K,I,h,v,L,M,F,C,o)
    if F<=89 then
        local c,X,u=I[4],I[5],I[2];
        local x,R=c+X,X<=0;
        local c,j,n=not R,x>=u,x<=u;
        X=R and j or c and n;
        I[4]=x;
        if X then
            return 67,I,C,K,x,o,S,h,L;
        else
            return 237,I,C,K,v,o,S,h,L;
        end;elseif F<=90 then
        local F,c,X,u,x=w[36],(C+72)%256,w[92](M),M-1,1+0;
        local w=0-x;
        return 35,{I,nil,u+0,x,w},c,72,v,F,9,251,X;
    else
        return 53<o and 193 or 61,I,C,K,v,o,S,h,L;
    end;
end,[120]=coroutine.resume,vQ=function(w,S,K,I,h,v,L,M)
    if h<=198 then
        if h<=197 then
            local F=K-128;
            local C=v*128+F;
            return 19,M,S+2,C,I;
        else
            return 100,M,S+1,K,I;
        end;elseif h<=199 then
        local h=1+S;
        local v,F,F=w[35](L,h),h+1,S+2;
        h=w[35](L,F);
        return not(h<128)and 134 or 165,v,F,h,I;
    else
        local I=w[35](L,2+S);
        return I<128 and 43 or 40,M,S,K,I;
    end;
end,[124]=tonumber,[90]=bit32.bor,[92]=buffer.create,x=function(w,S,K,I,h,v,L,M,F)
    if I<=65 then
        if I<=64 then
            local C=S-128;
            local o,c=128*(K-128)+16384*M+C,3+F;
            return 158,L,h[1],h[2],c,o,M;
        else
            return 103,L[1],h[1],h[2],F,S,M;
        end;elseif I<=66 then
        local K=w[35](v,F+2);
        return not not(128<=K)and 23 or 97,L,h[1],h[2],F,S,K;elseif I<=67 then
        local K=F+1;
        return 163,L,h[1],h[2],K,S,M;
    else
        local S=w[35](v,F+2);
        return not(128>S)and 145 or 164,L,h[1],h[2],F,S,M;
    end;
end,l=function(w,S,K,I,h,v,L,M,F,C,o)
    if S<=137 then
        v[o]=F;
        return 14,h,L[1],L[2],v,C,K;elseif S<=138 then
        local S,c=w[112](K),w[112](K);
        M[12]=S;
        M[15]=c;
        c=1+0;
        local M=1-c;
        return 57,{K+0,c,nil,M,h},L[1],L[2],S,C,K;
    else
        local S,M,c,X=w[35](I,3+C),K-128,128*(o-128),(F-128)*16384;
        local w,K=M+(c+2097152*S)+X,4+C;
        return 2,h,L[1],L[2],v,K,w;
    end;
end,WP=function(w,S,K,I,h,v,L,M,F)
    if K<=36 then
        local K,C,o=I[4],I[1],I[3];
        local c,X=K+C,C<=0;
        local C,u,x=not X,c>=o,c<=o;
        K=X and u or C and x;
        I[4]=c;
        if K then
            return 94,c,v,h;
        else
            return 25,M,v,h;
        end;
    else
        local K,I,C,o=w[35](F,3+v),h-128,(S-128)*128,(L-128)*16384;
        local w=I+(C+K*2097152+o);
        return 226,M,4+v,w;
    end;
end,qQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if v<=236 then
        if v<=235 then
            local x=I-128;
            local R=128*K+x;
            return 68,u,X,2+o,R;
        else
            return 141,u,X,1,I;
        end;elseif v<=237 then
        return 98,u[3],o,o,I;
    else
        c(M,F,(w[104](h,o,(C(K,X+F)))));
        local v=15;
        w[84](M,v,(w[104](o,(L+I*h)%256,(w[35](K,v+X)))));
        return 98,u,w[23](w[15](M,S),w[15](M,4),w[15](M,8),(w[15](M,12))),o,I;
    end;
end,_P=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if S<=11 then
        if S<=10 then
            local X=L-128;
            local u=(K-128)*128+16384*v+X;
            return 42,I,M,C+3,u,F,o,c;
        else
            return 177,1+I,M,C,L,F,o,c;
        end;elseif S<=12 then
        local S=(K+C*F)%256;
        w[84](h,o,(w[104](M,S,(w[35](v,I+o)))));
        local X,u=7,(K+C*S)%256;
        w[84](h,X,(w[104](u,M,(w[35](v,I+X)))));
        return 203,I,M,C,L,8,K+u*C,256;
    else
        local S,h,X,u=w[35](L,M+3),C-128,128*(v-128),(K-128)*16384;
        local w=h+(S*2097152+(X+u));
        return 19,I,M+4,w,L,F,o,c;
    end;
end,a=function(w,S,K,I,h,v,L,M,F)
    if M<=28 then
        if M<=26 then
            local C=w[35](h,1+K);
            return not not(128<=C)and 39 or 119,v[1],v[2],S,K,L,I,C;elseif M<=27 then
            local C=w[35](h,K);
            return not(C>=128)and 166 or 132,v[1],v[2],S,K,C,I,F;
        else
            local C=K+1;
            return 76,v[1],v[2],S,C,L,I,F;
        end;elseif M<=29 then
        local C,o,c,X=w[35](h,3),S-128,(K-128)*128,16384*(L-128);
        local u=C*2097152;
        C=o+(c+X+u);
        return 48,v[1],v[2],C,4,L,I,F;elseif M<=30 then
        local M=1+K;
        return 127,v[1],v[2],S,M,L,I,F;
    else
        local I=w[35](h,K+2);
        return not not(128<=I)and 84 or 157,v[1],v[2],S,K,L,I,F;
    end;
end,S=function(w,S,K,I,h,v,L,M,F,C,o)
    if L<=6 then
        if L<=5 then
            return 116,v[2],S[1],S[2],M,h,I,o,C,F;
        else
            return h==1 and 161 or 103,v,S[1],S[2],M,h,I,o,C,F;
        end;elseif L<=7 then
        local c=o-128;
        local X,u=(K-128)*128+(c+F*16384),I+3;
        return 2,v,S[1],S[2],M,h,u,X,C,F;elseif L<=8 then
        local K=w[35](C,2+I);
        return not(K<128)and 139 or 7,v,S[1],S[2],M,h,I,o,C,K;
    else
        local K,I,L,C=(171+M)%256,w[92](h),h-1,1+0;
        local w=0-C;
        return 159,{v,L+0,C,nil,w},S[1],S[2],K,171,9,251,I,F;
    end;
end,[4]=table.concat,[25]=buffer.readi16,_=function(w,S,K,I,h,v,L,M,F,C)
    if F<=55 then
        local o,c,X,u=w[35](K,I+3),v-128,(S-128)*128,(M-128)*16384;
        local S,x=o*2097152+c+(X+u),4+I;
        return 27,L[1],L[2],S,x,M,C;elseif F<=56 then
        local S=w[35](K,I+1);
        return S<128 and 42 or 111,L[1],L[2],v,I,M,S;
    else
        local w,S,K=h[4],h[2],h[1];
        local F,o=w+S,S<=0;
        local S,c,X=not o,F>=K,F<=K;
        w=o and c or S and X;
        h[4]=F;
        if w then
            return 22,L[1],L[2],v,I,F,C;
        else
            return 90,L[1],L[2],v,I,M,C;
        end;
    end;
end,OQ=function(w,S,K,I,h,v,L,M,F,C)
    if S<=232 then
        if S<=231 then
            local o=w[35](F,C+2);
            return not(128<=o)and 56 or 13,L,F,o,M;
        else
            return 2147483648<=C and 26 or 143,L,F,I,M;
        end;elseif S<=233 then
        local S,C,o=w[35](K,L+3),F-128,(I-128)*128;
        local w=(v-128)*16384+(C+(o+S*2097152));
        return 42,L+4,w,I,M;
    else
        local w,S,K=h[3],h[5],h[1];
        local v,C=w+S,S<=0;
        local S,o,c=not C,v>=K,v<=K;
        w=C and o or S and c;
        h[3]=v;
        if w then
            return 54,L,F,I,v;
        else
            return 223,L,F,I,M;
        end;
    end;
end,v=function(w,S,K,I,h,v,L,M)
    if I<=53 then
        local I=w[35](L,K);
        return not(128<=I)and 41 or 10,v[1],v[2],1,I,M;
    else
        local I=w[35](L,K+2);
        return not not(128<=I)and 43 or 96,v[1],v[2],h,S,I;
    end;
end,aP=false,wP="__index",[70]=table.pack,o=function(w,S,K,I,h,v,L,M,F,C)
    if h<=108 then
        if h<=107 then
            return 147,I[1],F[1],F[2],C,K,S,M;
        else
            local o,c=K-128+((L-128)*128+16384*S),3+C;
            return 87,I,F[1],F[2],c,o,S,M;
        end;elseif h<=109 then
        local L=w[35](v,C);
        return not not(L>=128)and 36 or 30,I,F[1],F[2],C,L,S,M;elseif h<=110 then
        local h=w[35](v,C+2);
        return not(h>=128)and 58 or 134,I,F[1],F[2],C,K,h,M;
    else
        local h=w[35](v,C+2);
        return not(128<=h)and 125 or 85,I,F[1],F[2],C,K,S,h;
    end;
end,RQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u,x,R,j,n,U)
    if X then
        if U<=216 then
            return L<=68 and 132 or 118,F,x,C,I,o,c,L,u;
        else
            local X,N,E,Q=(x+103)%256,w[92](I),I-1,1+0;
            local t=0-Q;
            return 166,{E+0,Q,nil,F,t},X,C,103,o,9,251,N;
        end;elseif U<=218 then
        local X=j[0][v];
        local v,j,U=S[2][X],S[1],0;
        local S=j[5];
        local N,E=w[35](S,v),1+v;
        if not(N>169)then
            return 216,F,X,v,j,U,S,N,u;
        else
            return 208,F,X,v,U,S,N,L,u;
        end;
    else
        n(u,R,(w[104](K(c,M),C,h)));
        local S,K=2,(L+I*h)%256;
        w[84](u,S,(w[104](K,C,(w[35](c,x+S)))));
        S=3;
        local h=(I*K+L)%256;
        w[84](u,S,(w[104](w[35](c,S+x),h,C)));
        return 98,F,w[15](u,o),C,I,o,c,L,u;
    end;
end,HP=function(w,S,K,I,h,v,L,M,F)
    if I<=33 then
        if I<=32 then
            local C=L-128;
            local o=S*128+C;
            return 101,F+2,o,h,v;
        else
            return 19,F,1+L,h,v;
        end;elseif I<=34 then
        local S=w[35](K,1+L);
        return not(128>S)and 29 or 48,F,L,S,v;
    else
        local w,S,K=M[5],M[4],M[3];
        local I,C=w+S,S<=0;
        local w,S,o=not C,I>=K,I<=K;
        K=C and S or w and o;
        M[5]=I;
        if K then
            return 119,F,L,h,I;
        else
            return 127,F,L,h,v;
        end;
    end;
end,zP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if S<=67 then
        if S<=66 then
            local x=o%256;
            w[84](C,h,(w[104](M,x,(w[35](I,h+F)))));
            local R,j=5,(v*x+u)%256;
            w[84](C,R,(w[104](w[35](I,R+F),j,M)));
            R=6;
            return 156,c,L,I,R,(u+j*v)%256,w[84],(w[104](M,(w[35](I,R+F))));
        else
            local C,u,x=w[58](F,1+I%v,2+I%v),1+I,1+0;
            local v=u-x;
            return 103,{c,L+0,nil,v,x},L,C,h,o,K,X;
        end;elseif S<=68 then
        local S=w[35](L,M);
        if not(S>=128)then
            return 111,c,S,I,h,o,K,X;
        else
            return 124,c,L,S,h,o,K,X;
        end;
    else
        return not not(222<I)and 178 or 201,c,L,I,h,o,K,X;
    end;
end,EQ=function(w,w,S,K,I,h)
    if S<=209 then
        local v=w+1;
        return 18,h;elseif S<=210 then
        return not(I<183)and 199 or 194,h;
    else
        local S,v=I-128,128*(K-128);
        local K,I=h*16384+v+S,3+w;
        return 185,K;
    end;
end,[105]=string.unpack,[58]=string.sub,wQ=function(w,w,S,K,I,h,v,L)
    if L<=183 then
        if L<=182 then
            return 141,v,S-128+h*128,2,K;
        else
            return not(28~=I)and 28 or 41,v,S,h,K;
        end;elseif L<=184 then
        local I,L=w-128+128*K,h+2;
        return 185,v,S,h,I;
    else
        local w=1+0;
        local I=1-w;
        return 89,{nil,K+0,v,I,w},S,0,K;
    end;
end,[82]=string.rep,cP=function(w,S,K,I,h,v,L,M,F,C,o)
    if S<=0 then
        local c,X,u,x=K+1,(182+M)%256,w[92](1),0;
        local R=(251+X*9)%256;
        w[84](u,x,(w[104](w[35](L,c+x),R,182)));
        return 98,w[35](u,o)~=95,v;elseif S<=1 then
        w[84](h,v,(w[104](K,I,(w[35](F,v+M)))));
        local S,L=10,(o*I+C)%256;
        w[84](h,S,(w[104](K,w[35](F,S+M),L)));
        S=11;
        local I=(L*o+C)%256;
        w[84](h,S,(w[104](w[35](F,S+M),I,K)));
        return 9,M,I;
    else
        return 183<F and 130 or 123,M,v;
    end;
end,Z=function(w,S,K,I,h,v,L,M,F,C)
    if v<=134 then
        local o=w[35](h,3+L);
        local c,X=M-128+((C-128)*128+((S-128)*16384+2097152*o)),4+L;
        return 127,F[1],F[2],X,I,c,C;elseif v<=135 then
        K[I]=M;
        local S=w[35](h,L);
        return 128>S and 12 or 26,F[1],F[2],L,7,S,C;
    else
        local S,K=I-88726,w[35](h,L);
        return not(K>=128)and 146 or 89,F[1],F[2],L,S,2,K;
    end;
end,T=function(w,...)
    return(...)();
end,w=function(w,S,K,I,h,v,L)
    if v<=34 then
        local M=w[35](h,1+K);
        return 128>M and 104 or 31,S[1],S[2],K,M,I;elseif v<=35 then
        local v,M=w[10](h,K),4+K;
        local F=v/2;
        if not not(v%2==0)then
            return 129,S[1],S[2],M,L,F;
        else
            return 32,S[1],S[2],M,F,I;
        end;
    else
        local I=w[35](h,1+K);
        return 128>I and 46 or 110,S[1],S[2],K,L,I;
    end;
end,DP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if L<=56 then
        if L<=55 then
            local x,R,j,n,U,N=1+S,9,251,(158+I)%256,w[92](4),0;
            local E=(j+n*R)%256;
            w[84](U,N,(w[104](E,158,(w[35](v,N+x)))));
            N=1;
            return 93,x,158,R,j,U,N,(R*E+j)%256,w[84],w[35],x+N;
        else
            local x=h-128;
            local R=(v-128)*128+o*16384+x;
            return 19,I,3+S,R,o,M,c,C,X,K,F;
        end;elseif L<=57 then
        X(M,c,(w[104](K(u,I+c),C,S)));
        local L,x=11,(o+v*C)%256;
        w[84](M,L,(w[104](w[35](u,L+I),x,S)));
        return 98,w[23](w[15](M,h),w[15](M,4),(w[15](M,8))),S,h,o,M,c,C,X,K,F;
    else
        return 217,I,S+1,h,o,M,c,C,X,K,F;
    end;
end,E=function(w,S,K,I,h,v,L)
    if h<=61 then
        local M=v+1;
        return 21,S[1],S[2],M,I,K;elseif h<=62 then
        local h=w[35](L,1+v);
        return not(h<128)and 66 or 170,S[1],S[2],v,h,K;
    else
        local K=w[35](L,2+v);
        return K<128 and 4 or 149,S[1],S[2],v,I,K;
    end;
end,[50]=string.byte,[67]=bit32.lshift,AP=function(w,S,K)
    local I=w[41];
    S,K=I(S,4294967295),I(K,4294967295);
    local h,v=I(S,65535),w[116];
    local L,M,F=v(S,16),I(K,65535),v(K,16);
    return I(h*M+w[67](I(h*F+L*M,65535),16),4294967295)%4294967296;
end,m=function(w,S,K,I,h,v,L,M,F,C,o)
    if o<=169 then
        if o<=167 then
            I[L]=v;
            I[4]=C;
            local c,X=w[112](h),w[112](h);
            I[10]=c;
            I[16]=X;
            X=1+0;
            return 14,{1-X,M,X,h+0,nil},K[1],K[2],c,S,L,v;elseif o<=168 then
            local w=S+1;
            return 136,M,K[1],K[2],C,w,L,v;
        else
            return 1==I[4]and 82 or 60,M,K[1],K[2],C,S,L,v;
        end;elseif o<=170 then
        local w,I=v-128+F*128,2+S;
        return 21,M,K[1],K[2],C,I,L,w;elseif o<=171 then
        local w=L-128;
        local I,h=(v-128)*128+(F*16384+w),S+3;
        return 131,M,K[1],K[2],C,h,I,v;
    else
        local w=S+1;
        return 87,M,K[1],K[2],C,w,L,v;
    end;
end,iP=function(w,S,K,...)
    local I=w[70](...);
    w[109](I,1,I[w.p],K+1,S);
end,MP=function(w)
    return true,218,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,PP=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if c<=48 then
        if c<=47 then
            return 89,C[1],X,M,S,K,F;
        else
            local u=S-128;
            local x=128*o+u;
            return 217,C,X,2+M,x,K,F;
        end;elseif c<=49 then
        I(v,K,(w[104](F,M,h)));
        local I,h=4,(L+S*F)%256;
        w[84](v,I,(w[104](M,h,(w[35](o,I+X)))));
        I=5;
        local c=(S*h+L)%256;
        w[84](v,I,(w[104](c,M,(w[35](o,I+X)))));
        return 12,C,X,M,S,c,6;
    else
        local w=M-128+128*S;
        return 129,C,2+X,w,S,K,F;
    end;
end,fP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if C<=29 then
        local x=w[35](M,K+2);
        return 1,x<128 and 205 or 78,x,X,h;elseif C<=30 then
        return 2;
    else
        F(c,X,(w[104](K,h,(u(o,L)))));
        local L,M=2,(h*I+v)%256;
        w[84](c,L,(w[104](M,w[35](o,L+S),K)));
        L=3;
        local h=(v+M*I)%256;
        w[84](c,L,(w[104](K,h,(w[35](o,L+S)))));
        return 1,66,v,4,I*h+v;
    end;
end,WQ=function(w,S,K,I,h,v,L,M)
    if I<=228 then
        if I<=227 then
            local F=L-128;
            local C=128*h+F;
            return 90,v,S+2,C,K,M;
        else
            local F=w[35](K,1+L);
            if F<128 then
                return 212,v,S,L,F,M;
            else
                return 76,v,S,L,K,F;
            end;
        end;elseif I<=229 then
        local I=S+1;
        local F=w[35](h,I);
        return not not(128<=F)and 107 or 198,v,I,L,F,M;
    else
        local I,F,C,o=w[35](K,3+v),S-128,(L-128)*128,16384*(h-128);
        local w=C+(I*2097152+o)+F;
        return 129,v+4,w,L,K,M;
    end;
end,KQ=function(w,w,S,K,I,h,v,L,M)
    if h<=131 then
        if h<=130 then
            return not(I<=184)and 17 or 151,S,K,w,L;
        else
            local F,C=L-128,(I-128)*128;
            local I=16384*M+C+F;
            return 68,S,K,w+3,I;
        end;elseif h<=132 then
        return not(M<=31)and 91 or 3,S,K,w,L;
    else
        return 98,S[4],v,w,L;
    end;
end,dP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if F<=14 then
        X(L,I,(w[104](C,w[35](o,c+I),h)));
        local x,R=2,(M+h*S)%256;
        w[84](L,x,(w[104](C,R,(w[35](o,x+c)))));
        x=3;
        local j=(M+S*R)%256;
        return 155,c,C,v,M,L,x,j,w[84],w[104](C,w[35](o,c+x),j),K;elseif F<=15 then
        local F,o,x,R,j,n=1+C,9,251,(c+198)%256,w[92](4),0;
        local U=(x+o*R)%256;
        w[84](j,n,(w[104](w[35](S,n+F),U,198)));
        n=1;
        return 219,F,198,o,x,j,n,(U*o+x)%256,w[84],w[35],F+n;
    else
        return not(S>218)and 137 or 88,c,C,v,M,L,I,h,X,u,K;
    end;
end,TQ=function(w,S,K,I,h,v,L,M)
    if v<=134 then
        local F=w[35](M,K+1);
        return not(F>=128)and 235 or 75,I,S,L,F;elseif v<=135 then
        return 98,I[1],K,L,h;
    else
        local K=w[35](h,1+S);
        return not(128<=K)and 225 or 144,I,S,K,h;
    end;
end,[93]=buffer.readu16,[3]=xpcall,aQ=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if c<=176 then
        if c<=175 then
            local X,u,x,R=w[35](v,3),C-128,(M-128)*128,(L-128)*16384;
            return 141,x+X*2097152+(u+R),4,F,I,h,S,v,K,o;
        else
            local L,X=F-128,128*(I-128);
            local u=h*16384+(X+L);
            return 62,C,M+3,u,I,h,S,v,K,o;
        end;elseif c<=177 then
        return 98,w[112](M,w[35](F,C),1+C),M,F,I,h,S,v,K,o;
    else
        local S,K,I,h,v,L=1+M,9,251,(220+C)%256,w[92](8),0;
        local M=(h*K+I)%256;
        w[84](v,L,(w[104](M,w[35](F,S+L),220)));
        return 14,S,220,F,K,I,v,1,(I+K*M)%256,w[84];
    end;
end,TP=function(w,S,K,I,h,v,L,M)
    if M<=26 then
        if M<=25 then
            return 19,h,v,K+1,L,S;
        else
            w[2]=v;
            return 31,h,w:C(I,K),K,L,S;
        end;elseif M<=27 then
        local I=w[35](v,K);
        return 128>I and 17 or 3,h,v,K,5,I;
    else
        return 27,h[5],v,K,L,S;
    end;
end,[44]=error,pQ=function(w,S,K,I,h,v,L,M)
    if v<=142 then
        if v<=141 then
            local F,C=w[112](2*K),1+0;
            local o=1-C;
            return 36,{C,L,K+0,o,nil},F,I,h;
        else
            local F,C,o=L[2],L[5],L[1];
            local c,X=F+C,C<=0;
            local F,C,u=not X,c>=o,c<=o;
            o=X and C or F and u;
            L[2]=c;
            if o then
                return 95,L,K,I,c;
            else
                return 154,L,K,I,h;
            end;
        end;elseif v<=143 then
        return 98,L,K+4294967296*M,I,h;
    else
        local I=w[35](S,K+2);
        return not(I<128)and 79 or 116,L,K,I,h;
    end;
end,[41]=bit32.band,[5]=string.match,BP=function(w,...)
    local S,K=0,w[70](...);
    local I;
    while true do
        if S<=0 then
            w.k=w:uQ(K);
            local K=w:G(w.k,w[2]);
            S,I=1,(w[K[1]](w,nil,w.K,K,nil,nil));
        else
            return 1,I;
        end;
    end;
    return 0;
end,[34]=buffer.readstring,b=function(w,S,K,I,h,v,L,M,F,C,o)
    if S<=163 then
        if S<=162 then
            local c=K[1][7];
            if not not c then
                return 2,169,I,K[1],K[2],c,L,C,v;
            else
                return 2,45,I,K[1],K[2],o,L,C,v;
            end;
        else
            M[C]=v;
            local c={};
            M[5]=c;
            local M,X,u=w[10](F,L),4+L,1+0;
            return 2,71,{I,nil,1-u,M+0,u},K[1],K[2],o,X,1,c;
        end;elseif S<=164 then
        local w,M=C-128+(128*(v-128)+h*16384),3+L;
        return 2,76,I,K[1],K[2],o,M,w,v;elseif S<=165 then
        return 1;
    else
        local w=L+1;
        return 2,2,I,K[1],K[2],o,w,C,v;
    end;
end,sQ=function(w,S,K,I,h,v,L,M)
    if h<=112 then
        if h<=111 then
            local F=K+1;
            return 173,S,M,L;
        else
            local F=L-128+128*v;
            return 226,S,2+M,F;
        end;elseif h<=113 then
        local h=w[35](M,1+K);
        return not(h>=128)and 197 or 231,S,M,h;
    else
        local S=w[35](M,1+I);
        return 128>S and 32 or 159,S,M,L;
    end;
end,F=function(w,S,K,I,h,v,L)
    if L<=140 then
        return not(2==I[4])and 165 or 86,S[1],S[2],h;
    else
        local I=w[35](K,1+v);
        return not not(I>=128)and 13 or 91,S[1],S[2],I;
    end;
end,[118]=buffer.copy,LP=function(w,w,S,K,I)
    if K<=86 then
        if K<=85 then
            return 129,1+w,S;
        else
            return 62,w,S+1;
        end;elseif K<=87 then
        local K=w[2]-1;
        w[2]=K;
        return not(K==0)and 98 or 170,w,S;
    else
        return not(237<I)and 69 or 24,w,S;
    end;
end,d=function(w,S,K,I,h,v,L,M,F)
    if F<=58 then
        local C,o=L-128,128*(v-128);
        local v,c=16384*I+C+o,S+3;
        return 127,K[1],K[2],c,v,I;elseif F<=59 then
        local v=w[35](M,2+S);
        return not(128>v)and 16 or 77,K[1],K[2],S,L,v;
    else
        return not not(0~=h[4])and 140 or 80,K[1],K[2],S,L,I;
    end;
end,[97]=buffer.writei8,[2]=(0),[15]=buffer.readf32,uP=function(w,S,K,I,h,v,L)
    if h<=44 then
        return 42,v,1+L,S;elseif h<=45 then
        local h,M=L-128,(K-128)*128;
        local K=16384*S+h+M;
        return 90,v+3,K,S;
    else
        local S=w[35](I,v+2);
        return not(128>S)and 213 or 45,v,L,S;
    end;
end,[7]=coroutine.yield,[84]=buffer.writeu8,[72]=coroutine.running,nP=function(w,S,K,I,h,v,L,M)
    if M<=18 then
        if M<=17 then
            return 24,I,L,K+1,v,S;
        else
            local F=v-128+128*L;
            return 26,I,K+2,F,v,S;
        end;elseif M<=19 then
        local M=v-40382;
        local F=w[112](M);
        h[6]=F;
        local h=1+0;
        return 6,{1-h,nil,h,M+0,I},L,K,F,S;
    else
        local S=w[35](L,K+1);
        return S<128 and 8 or 16,I,L,K,v,S;
    end;
end,[110]=coroutine.close,[28]=Vector3.new,D=function(w,w,S,K,I,h,v,L)
    if S<=104 then
        local M=K-128;
        local F,C=128*L+M,h+2;
        return 11,w[1],w[2],F,C,I;elseif S<=105 then
        local S=1+h;
        return 135,w[1],w[2],K,S,I;
    else
        local S,L,M=v[2],v[5],v[4];
        local F,C=S+L,L<=0;
        local S,o,c=not C,F>=M,F<=M;
        L=C and o or S and c;
        v[2]=F;
        if L then
            return 150,w[1],w[2],K,h,F;
        else
            return 115,w[1],w[2],K,h,I;
        end;
    end;
end,[32]=string.find,VP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if L<=93 then
        if L<=92 then
            local x=w[35](I,2);
            return not(128<=x)and 149 or 175,S,x,c;
        else
            C(v,I,(w[104](h,K,(u(F,X)))));
            local C,X=2,(o+M*h)%256;
            w[84](v,C,(w[104](K,w[35](F,S+C),X)));
            C=3;
            w[84](v,C,(w[104]((M*X+o)%256,K,(w[35](F,S+C)))));
            return 98,w[10](v,c),M,c;
        end;elseif L<=94 then
        local L=w[35](I,K);
        return 128>L and 86 or 109,S,M,L;
    else
        local L=(v+S*o)%256;
        w[84](I,h,(w[104](w[35](c,h+K),L,M)));
        return 142,L,M,c;
    end;
end,[19]=string.gmatch,O=function(w,S,K,I,h,v,L,M,F,C,o)
    if S<=83 then
        local c=w[35](C,1);
        return 128>c and 160 or 38,h[1],h[2],o,c,K;elseif S<=84 then
        local S,c,X,u=w[35](C,L+3),o-128,128*(I-128),16384*(v-128);
        local I,v=c+(X+S*2097152)+u,L+4;
        return 11,h[1],h[2],I,v,K;
    else
        local S,I,v,c=w[35](C,3+L),K-128,(F-128)*128,16384*(M-128);
        local w=S*2097152;
        local S,K=c+I+w+v,L+4;
        return 137,h[1],h[2],o,K,S;
    end;
end,[61]=tostring,P=function(w,S,K,I,h,v,L,M,F,C)
    if v<=97 then
        if v<=96 then
            local o,c=F-128,(S-128)*128;
            local X,u=o+(K*16384+c),3+M;
            return 154,I[1],I[2],u,C,X,S;
        else
            local o,c=S-128,128*(K-128);
            local K,X=L*16384+(o+c),3+M;
            return 21,I[1],I[2],X,C,F,K;
        end;elseif v<=98 then
        local K,L,o=w[35](h,3+M),C-128,(F-128)*128;
        local c,X=16384*(S-128)+2097152*K+(o+L),M+4;
        return 136,I[1],I[2],X,c,F,S;elseif v<=99 then
        local K=C-128;
        local v,L=F*128+K,2+M;
        return 2,I[1],I[2],L,v,F,S;
    else
        local S=w[35](h,M);
        return not(128<=S)and 122 or 56,I[1],I[2],M,C,F,S;
    end;
end,[81]=unpack,[103]=typeof,GQ=function(w,S,K,I,h,v,L,M,F,C,o)
    if I<=119 then
        local c=(K+M*v)%256;
        w[84](h,o,(w[104](c,F,(w[35](S,L+o)))));
        return 35,c,L,C,M;elseif I<=120 then
        local S=1+L;
        local K=w[35](F,S);
        return not not(K>=128)and 65 or 164,v,S,K,M;
    else
        local S=w[35](F,L+2);
        return not(S>=128)and 7 or 8,v,L,C,S;
    end;
end,c=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if M then
        if C<=43 then
            local M,x,R,j=w[35](h,o+3),X-128,128*(L-128),(c-128)*16384;
            local c,n=M*2097152+x+(j+R),o+4;
            return 154,F,S[1],S[2],u,K,I,v,n,c;
        else
            S[2]=S[1][6];
            local M,c=S[2][u],S[1][5];
            local x=1+M;
            M=w[35](c,x);
            return not not(128<=M)and 117 or 94,F,S[1],S[2],u,c,x,M,o,X;
        end;elseif C<=45 then
        local M={[w.wP]=function(c,x)
            local R,j,n,U,N,E,Q,t,y,B,W,V,b,s,A=w:MP();
            local r,k,d,f,Z,q,g,e,l,J,G,Y,T,i,a,_=j,n,c,x,U,N,E,Q,t,y,B,W,V,b,s,A;
            while R do
                if r<=118 then
                    if r<=58 then
                        if r<=28 then
                            if r<=13 then
                                if r<=6 then
                                    if r<=2 then
                                        y,j=nil;
                                        r,Z,Y,y,j=w:cP(r,q,T,G,Y,e,Z,l,J,g);
                                    else
                                        r,q=w:XP(r,Y,J,q,l);
                                    end;elseif r<=9 then
                                    r,q,l,Y,T,i,a=w:vP(e,r,i,l,a,Z,q,g,G,Y,T,J);
                                else
                                    r,Z,q,g,e,Y,T,i=w:_P(r,J,Z,G,l,e,q,Y,g,T,i);
                                end;elseif r<=20 then
                                if r<=16 then
                                    r,Z,q,g,J,G,Y,T,i,a,_=w:dP(l,_,Y,T,g,G,J,r,q,e,Z,i,a);
                                else
                                    r,k,Z,e,l,J,G,Y,T=w:EP(Y,r,k,l,e,g,Z,T,G,J);
                                end;elseif r<=24 then
                                r,J=w:xP(J,Z,q,l,e,g,r);
                            else
                                r,k,Z,q,g,J,G,Y,T=w:RP(l,g,k,T,q,r,G,Z,J,Y,e);
                            end;elseif r<=43 then
                            if r<=35 then
                                if r<=31 then
                                    A,b,x,N,W=w:fP(Z,q,g,T,J,_,e,i,r,l,G,Y,a);
                                    if A==1 then
                                        r,J,Y,T=b,x,N,W;elseif A==2 then
                                        return Z;
                                    end;
                                else
                                    r,Z,q,l,i=w:HP(g,e,r,l,i,q,k,Z);
                                end;elseif r<=39 then
                                if r<=37 then
                                    r,g,e,l=w:WP(J,r,k,l,e,G,g,q);
                                else
                                    r,Z,q=w:OP(l,G,J,q,Z,e,r,g,T,Y);
                                end;
                            else
                                U=nil;
                                r,Z,q,g,U=w:qP(J,Z,g,l,r,q,e);
                            end;elseif r<=50 then
                            if r<=46 then
                                r,q,g,J=w:uP(J,e,l,r,q,g);
                            else
                                r,k,Z,q,g,Y,T=w:PP(g,Y,i,a,G,J,q,T,k,l,r,Z);
                            end;elseif r<=54 then
                            r,Z,q,l,J,G,Y,T,i,a,_=w:QP(J,Y,r,a,G,_,q,l,i,e,Z,T,g);
                        else
                            r,Z,q,g,J,G,Y,T,i,a,_=w:DP(q,a,Z,g,l,r,G,_,T,J,Y,i,e);
                        end;elseif r<=88 then
                        if r<=73 then
                            if r<=65 then
                                if r<=61 then
                                    r,Z,q,g,J,G,Y,T,i,a,_=w:oP(Y,Z,r,q,J,e,l,i,g,G,_,T,a);
                                else
                                    r,Z,q,g,l=w:tP(r,g,q,e,l,Z);
                                end;elseif r<=69 then
                                r,k,e,l,Y,T,i,a=w:zP(r,i,l,Y,g,e,q,Z,G,T,k,a,J);
                            else
                                r,Z,q,e=w:JP(q,Z,e,i,_,G,T,J,Y,a,r,l,g);
                            end;elseif r<=80 then
                            if r<=76 then
                                r,Z,q,l,J,G=w:eP(q,Z,G,l,J,r,g,e);elseif r<=78 then
                                r,q,g,Y,T,i,a=w:ZP(g,G,Z,r,e,Y,l,T,q,i,a,J);
                            else
                                r,Z,q,Y,T,i,a=w:lP(Z,l,r,i,T,a,J,G,e,q,Y,g);
                            end;elseif r<=84 then
                            r,Z,q=w:FP(i,q,J,G,e,r,Z,T,l,a,Y,g);
                        else
                            r,Z,q=w:LP(Z,q,r,l);
                        end;elseif r<=103 then
                        if r<=95 then
                            if r<=91 then
                                r,k,Z,e,l,J,G,Y,T=w:UP(G,e,k,Y,l,T,g,r,Z,J);
                            else
                                r,Z,g,e=w:VP(Z,q,Y,T,G,r,g,l,i,J,e,_,a);
                            end;elseif r<=99 then
                            r,e,Y,T,i,a,_=w:rP(f,Z,e,_,Y,q,i,G,a,d,l,r,T,g,J);
                        else
                            r,k,Z,l,J,G,Y=w:bP(g,q,k,i,Y,a,_,G,r,J,l,T,Z,e);
                        end;elseif r<=110 then
                        if r<=106 then
                            r,Z,e,l=w:mP(i,l,G,T,J,e,g,r,q,Y,Z,a,_);
                        else
                            r,k,Z,q,g,l,J,G,Y,T=w:jQ(J,e,l,q,Y,T,Z,G,g,k,r);
                        end;elseif r<=114 then
                        r,g,e,l=w:sQ(g,q,Z,r,J,l,e);
                    else
                        r,Z,q,g,Y,T=w:kQ(J,T,r,e,Y,q,i,l,a,Z,g,G);
                    end;elseif r<=178 then
                    if r<=148 then
                        if r<=133 then
                            if r<=125 then
                                if r<=121 then
                                    r,Z,q,g,G=w:GQ(l,Y,r,T,Z,q,G,e,g,i);
                                else
                                    r,e,J=w:hQ(q,e,k,J,l,r);
                                end;elseif r<=129 then
                                r,k,Z,q,g,e=w:nQ(Z,l,q,g,J,k,T,e,r);
                            else
                                r,k,Z,q,g=w:KQ(q,k,Z,l,r,G,g,J);
                            end;elseif r<=140 then
                            if r<=136 then
                                r,k,Z,g,l=w:TQ(Z,q,k,l,r,g,e);
                            else
                                n,c=nil;
                                r,Z,q,n,c=w:CQ(r,e,G,l,i,Z,J,r<=138,T,q,Y,g);
                            end;elseif r<=144 then
                            r,k,Z,e,T=w:pQ(l,Z,e,T,r,k,q);
                        else
                            r,q,e,Y,T=w:IQ(a,J,T,Z,e,Y,i,l,g,G,r,q);
                        end;elseif r<=163 then
                        if r<=155 then
                            if r<=151 then
                                r,Z,q=w:YQ(q,Z,J,g,e,r);
                            else
                                r,k,Z,q,e,l,J,Y,T,i=w:SQ(Y,a,k,l,q,Z,G,e,T,i,g,J,r);
                            end;elseif r<=159 then
                            r,q,g,l,Y,T=w:BQ(J,g,Z,q,e,T,i,G,l,Y,r,a);
                        else
                            r,k,Z,q,g,e,l,J,G,Y,T,i,a,_=w:iQ(Y,k,r,i,q,Z,g,T,G,_,e,J,a,l);
                        end;elseif r<=170 then
                        if r<=166 then
                            r,q,Y=w:NQ(k,r,Y,q);
                        else
                            r,Z,q,g,e,l,J,G,Y,T,i,a,_=w:gQ(a,e,G,Y,g,r,_,l,J,T,Z,i,q);
                        end;elseif r<=174 then
                        r,k,Z,q,e=w:AQ(r,G,e,k,l,J,q,g,Z);
                    else
                        r,Z,q,e,l,J,G,Y,T,i=w:aQ(G,T,l,J,Y,g,q,e,Z,i,r);
                    end;elseif r<=208 then
                    if r<=193 then
                        if r<=185 then
                            if r<=181 then
                                r,q,g,e=w:yQ(q,e,G,g,r,l,J);
                            else
                                r,k,Z,q,e=w:wQ(l,Z,e,J,q,k,r);
                            end;elseif r<=189 then
                            r,Z,q,g,Y,T,i=w:MQ(e,Y,J,q,r,T,Z,l,G,i,g,k);
                        else
                            r,e,Y,T,i,a=w:cQ(T,J,Y,g,_,a,e,i,Z,l,q,r,r<=191,G);
                        end;elseif r<=200 then
                        if r<=196 then
                            r,Z,q,l,J,G,Y,T=w:XQ(J,Z,e,l,k,Y,g,G,q,r,T);
                        else
                            r,Z,q,g,J=w:vQ(q,g,J,r,l,e,Z);
                        end;elseif r<=204 then
                        r,k,Z,q,g,Y,T,i,a=w:_Q(k,Z,i,Y,l,g,q,T,r,a,e,G,J);
                    else
                        r,Z,q,g,e,G=w:dQ(q,Z,J,r,l,G,e,g);
                    end;elseif r<=223 then
                    if r<=215 then
                        if r<=211 then
                            r,e=w:EQ(q,r,J,l,e);
                        else
                            r,k,Z,q,g,e,l,J,G,Y=w:xQ(Z,l,Y,g,J,k,G,e,q,r);
                        end;elseif r<=219 then
                        r,k,Z,q,g,e,l,J,G=w:RQ(S,a,g,T,f,J,_,k,q,e,l,r<=217,G,Z,Y,d,i,r);
                    else
                        r,k,Z,q,e,l,G=w:fQ(e,g,l,G,Z,J,q,T,k,r);
                    end;elseif r<=230 then
                    if r<=226 then
                        r,Z,q,e,l,J=w:HQ(g,l,e,Y,Z,r,J,q);
                    else
                        r,Z,q,g,l,J=w:WQ(q,l,r,e,Z,g,J);
                    end;elseif r<=234 then
                    r,g,e,J,i=w:OQ(r,l,J,k,G,g,i,e,q);
                else
                    r,k,Z,q,g=w:qQ(e,l,g,T,r,J,G,Y,a,q,i,Z,k);
                end;
            end;
        end};
        S[1][7]=M;
        return 169,F,S[1],S[2],M,K,I,v,o,X;elseif C<=46 then
        local M=X-128;
        local C,c=128*L+M,o+2;
        return 127,F,S[1],S[2],u,K,I,v,c,C;
    else
        local v,L,M=F[1],{[3]=S[1]},w[35](h,0);
        return M<128 and 95 or 83,v,S[1],S[2],I,K,L,M,o,X;
    end;
end,bP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u,x)
    if C<=101 then
        if C<=100 then
            local R,j,n,U=(u+34)%256,w[92](c),c-1,1+0;
            return 195,{0-U,nil,n+0,U,I},R,34,9,251,j;
        else
            return 98,I,w[34](x,u,K),c,o,F,v;
        end;elseif C<=102 then
        h(F,v,(w[104](X,K,(L(x,M)))));
        local h,L=1,(c*X+o)%256;
        w[84](F,h,(w[104](w[35](x,u+h),L,K)));
        return 98,I,w[25](F,S),c,o,F,v;
    else
        local w,S,K=I[4],I[5],I[2];
        local h,L=w+S,S<=0;
        local w,S,M=not L,h>=K,h<=K;
        K=L and S or w and M;
        I[4]=h;
        if K then
            return 23,I,u,c,h,F,v;
        else
            return 47,I,u,c,o,F,v;
        end;
    end;
end,[27]=getfenv,IP="LPH:",t=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if F<=114 then
        if F<=112 then
            local u,x=I-128,(h-128)*128;
            local R,j=16384*S+(x+u),3+M;
            return 163,X,o[1],o[2],c,j,L,R;elseif F<=113 then
            local S,u=L-128,(I-128)*128;
            local x,R=16384*h+(u+S),3+M;
            return 136,X,o[1],o[2],c,R,x,I;
        else
            local S=w[35](C,M);
            return not(128<=S)and 93 or 75,X,o[1],o[2],c,M,L,S;
        end;elseif F<=115 then
        return 20,X[1],o[1],o[2],c,h,M,I;elseif F<=116 then
        local S=w[35](C,M);
        return not(128<=S)and 172 or 124,X,o[1],o[2],6,M,L,S;
    else
        local S=w[35](v,K+1);
        return S<128 and 155 or 0,X,o[1],o[2],c,S,L,I;
    end;
end,G=function(w,S,K)
    local I,h,v,L,M,F,C,o,c=w:jP();
    local X,u,x,R,j,n,U,N,E,Q=h,v,S,K,L,M,F,C,o,c;
    while I do
        if X<=16 then
            if X<=7 then
                if X<=3 then
                    X,R,U,N=w:sP(X,x,U,R,N);
                else
                    X,x,R,U,N,Q=w:kP(X,u,N,x,U,R,E,Q);
                end;elseif X<=11 then
                X,R,j,n,E=w:GP(x,R,j,U,E,X,n);
            else
                X,x,R,n,U,N=w:hP(E,X,Q,n,N,x,R,U);
            end;elseif X<=24 then
            if X<=20 then
                X,u,x,R,n,U=w:nP(U,R,u,j,n,x,X);
            else
                X,x,R,n,N=w:KP(x,Q,U,X,N,j,X<=22,E,R,n);
            end;elseif X<=28 then
            X,u,x,R,n,U=w:TP(U,R,j,u,x,n,X);
        else
            v,c,C,h,F,M,S=w:CP(U,E,N,R,n,X,x);
            if v==1 then
                X,x,R,n,U,N=c,C,h,F,M,S;elseif v==2 then
                return x;
            end;
        end;
    end;
end,R=function(w,S,K,I,h,v,L,M)
    if M<=69 then
        return 73,h[1],K[1],K[2],v,L;elseif M<=70 then
        local M=w[35](S,I+2);
        return not(128<=M)and 171 or 102,h,K[1],K[2],v,M;
    else
        local w,S,I=h[3],h[5],h[4];
        local M,F=w+S,S<=0;
        local w,C,o=not F,M>=I,M<=I;
        S=F and C or w and o;
        h[3]=M;
        if S then
            return 35,h,K[1],K[2],M,L;
        else
            return 69,h,K[1],K[2],v,L;
        end;
    end;
end,u=function(w,S,K,I,h,v,L,M,F)
    if M<=92 then
        if M<=91 then
            local C,o=F-128+128*K,2+L;
            return 27,h[1],h[2],S,C,o,I;
        else
            local K=w[35](v,1+L);
            return not(K>=128)and 151 or 68,h[1],h[2],S,F,L,K;
        end;elseif M<=93 then
        local w=L+1;
        return 131,h[1],h[2],S,F,w,I;elseif M<=94 then
        local w=S+1;
        return 9,h[1],h[2],w,F,L,I;
    else
        return 48,h[1],h[2],S,F,1,I;
    end;
end,Q=function(w,S,K,I,h,v,L,M,F,C)
    if S<=101 then
        local o,c,X,u=w[35](K,3+C),v-128,(M-128)*128,16384*(F-128);
        local F,x=o*2097152+c+(u+X),C+4;
        return 158,h[1],h[2],I,x,L,F;elseif S<=102 then
        local S,F,o,c=w[35](K,3+C),L-128,128*(v-128),16384*(M-128);
        local M=S*2097152;
        local S,X=o+(F+c)+M,C+4;
        return 131,h[1],h[2],I,X,S,v;
    else
        local S=w[35](K,C);
        return not(128>S)and 141 or 25,h[1],h[2],S,C,L,v;
    end;
end,p="n",[14]=rawget,sP=function(w,S,K,I,h,v)
    if S<=1 then
        if S<=0 then
            local L=I-128+128*v;
            return 24,2+h,L,v;
        else
            local L=w[35](K,h);
            return not not(128<=L)and 10 or 2,h,I,L;
        end;elseif S<=2 then
        return 14,h+1,I,v;
    else
        local S=w[35](K,1+h);
        return 128>S and 0 or 9,h,I,S;
    end;
end,[36]=buffer.tostring,[62]=setfenv,jP=function(w)
    return true,11,nil,nil,nil,nil,nil,nil,nil;
end,oP=function(w,S,K,I,h,v,L,M,F,C,o,c,X,u)
    if I<=59 then
        return 206,K+1,h,C,v,o,S,X,F,u,c;elseif I<=60 then
        local I=w[35](h,L+1);
        if not(I<128)then
            return 53,K,h,C,I,o,S,X,F,u,c;
        else
            return 160,K,I,C,v,o,S,X,F,u,c;
        end;
    else
        local S,I,v,L,F,C=h+1,9,251,(235+K)%256,w[92](16),0;
        local K=(I*L+v)%256;
        w[84](F,C,(w[104](235,w[35](M,C+S),K)));
        C=1;
        return 31,S,235,I,v,F,C,(I*K+v)%256,w[84],w[35],C+S;
    end;
end,KP=function(w,S,K,I,h,v,L,M,F,C,o)
    if M then
        if h<=21 then
            local M=o-128+(128*(I-128)+S*16384);
            return 26,C+3,M,o,v;
        else
            local M,c,X=w[35](S,3+C),v-128,(F-128)*128;
            local F=(K-128)*16384+(c+2097152*M)+X;
            return 14,S,C+4,o,F;
        end;elseif h<=23 then
        local K,h,M,F=w[35](S,C+3),o-128,128*(I-128),(v-128)*16384;
        local c=K*2097152;
        K=h+F+(M+c);
        return 26,C+4,K,o,v;
    else
        local K=w[92](I);
        w[118](K,0,S,C,I);
        local h=I+C;
        L[o]=K;
        local K,I=w[35](S,h),1+h;
        L[4]=K~=0;
        K=w[35](S,I);
        if not(128>K)then
            return 13,S,I,K,v;
        else
            return 33,I,K,o,v;
        end;
    end;
end,RP=function(w,S,K,I,h,v,L,M,F,C,o,c)
    if L<=26 then
        if L<=25 then
            return 98,I[2],F,v,K,C,M,o,h;
        else
            return 143,I,F,v-4294967296,K,C,M,o,h;
        end;elseif L<=27 then
        local L,X=v-128,(K-128)*128;
        local u=L+c*16384+X;
        return 129,I,F+3,u,K,C,M,o,h;
    else
        local K,h,L,M,C,o=v+1,9,251,(F+28)%256,w[92](12),0;
        local v=(L+M*h)%256;
        w[84](C,o,(w[104](w[35](S,K+o),v,28)));
        return 77,I,K,28,h,L,C,1,(h*v+L)%256;
    end;
end,K={},[121]=getmetatable,NP=function(w,S,K,I)
    local h=w[7];
    h();
    local v=w.pP;
    for w,L in S,K,I do
        h(v,w,L);
    end;
end,fQ=function(w,S,K,I,h,v,L,M,F,C,o)
    if o<=221 then
        if o<=220 then
            local c=w[35](M,S+2);
            return not not(c>=128)and 37 or 221,C,v,M,S,I,c;
        else
            local c,X=I-128,128*(L-128);
            local u=c+(16384*h+X);
            return 226,C,v,M,3+S,u,h;
        end;elseif o<=222 then
        local o=I-128+128*L;
        return 100,C,v,M+2,S,o,h;
    else
        local v,o,c=C[4],L(F),M+K;
        local K=w[35](S,c);
        if not(128<=K)then
            return 158,v,o,c,K,I,h;
        else
            return 153,v,o,c,S,K,h;
        end;
    end;
end,[21]=select,CQ=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if F then
        if S<=137 then
            return h>203 and 6 or 63,L,o;
        else
            local F,u,x,R=1+o,(L+228)%256,w[92](1),0;
            w[84](x,R,(w[104](228,(251+9*u)%256,(w[35](K,F+R)))));
            return 98,-w[35](x,X),o;
        end;elseif S<=139 then
        local S=C%v;
        w[84](I,c,(w[104](S,o,(w[35](K,c+L)))));
        local v=7;
        w[84](I,v,(w[104]((h*S+M)%256,w[35](K,L+v),o)));
        S,v=w[10](I,X),w[10](I,4);
        if not not(0~=v)then
            return 232,S,v;
        else
            return 98,S,o;
        end;
    else
        local S=(h*L+M)%256;
        w[84](I,c,(w[104](X,w[35](K,o+c),S)));
        return 166,S,o;
    end;
end,EP=function(w,S,K,I,h,v,L,M,F,C,o)
    if K<=18 then
        if K<=17 then
            return not not(192==h)and 0 or 169,I,M,v,h,o,C,S,F;
        else
            local c=w[v];
            if not not c then
                return 87,I,c,v,h,o,C,S,F;
            else
                return 83,I,M,v,h,o,C,S,F;
            end;
        end;elseif K<=19 then
        local K,c,X,u,x=w[36],(72+M)%256,w[92](L),L-1,1+0;
        local w=0-x;
        return 234,{u+0,nil,w,I,x},c,v,72,K,9,251,X;
    else
        return 226,I,M,v+1,h,o,C,S,F;
    end;
end,C=function(w,S,K)
    local I={[1]=S};
    local h,v,L,M,F,C,o,c,X,u,x,R,j=w:I(I);
    local n,U=v,L;
    S=I[1];
    local L,N,E,Q,t,y,B,W,V,b,s,A=I[2],K,M,F,C,o,c,X,u,x,R,j;
    while h do
        if n<=85 then
            if n<=42 then
                if n<=20 then
                    if n<=9 then
                        if n<=4 then
                            n,S,L,Q,t,y,B,b,s=w:Y(s,Q,t,E,N,B,y,n,A,b,I,W);
                            continue;
                        else
                            n,U,S,L,N,t,y,B,W,b=w:S(I,V,y,t,U,n,N,b,W,B);
                            continue;
                        end;elseif n<=14 then
                        if n<=11 then
                            n,U,S,L,t,b=w:B(t,U,y,n,W,Q,b,I);
                            continue;
                        else
                            n,S,L,y,V=w:i(y,I,V,W,n,U);
                            continue;
                        end;elseif n<=17 then
                        n,S,L,y,V=w:N(b,y,n,s,V,I,W);
                        continue;
                    else
                        n,S,L,B,s=w:g(n,B,s,Q,y,I,W);
                        continue;
                    end;elseif n<=31 then
                    if n<=25 then
                        n,S,L,y,V,b=w:A(s,W,I,b,A,n,V,y,t);
                        continue;
                    else
                        n,S,L,t,y,B,V,b=w:a(t,y,V,W,I,B,n,b);
                        continue;
                    end;elseif n<=36 then
                    if n<=33 then
                        n,U,S,L,t,y,B,b=w:y(U,Q,b,y,B,I,t,n,W);
                        continue;
                    else
                        n,S,L,y,B,b=w:w(I,y,b,W,n,B);
                        continue;
                    end;
                else
                    n,S,L,y,B,V,b,s=w:M(b,s,n,W,y,I,B,V);
                    continue;
                end;elseif n<=63 then
                if n<=52 then
                    if n<=47 then
                        n,U,S,L,N,E,Q,t,y,V=w:c(I,E,Q,W,t,b,n<=44,U,n,y,s,V,N);
                        continue;
                    else
                        n,S,L,y,V,b=w:X(b,y,V,I,n,t,s);
                        continue;
                    end;elseif n<=57 then
                    if n<=54 then
                        n,S,L,B,V,s=w:v(V,y,n,B,I,W,s);
                        continue;
                    else
                        n,S,L,t,y,V,s=w:_(B,W,y,U,t,I,V,n,s);
                        continue;
                    end;elseif n<=60 then
                    n,S,L,y,V,s=w:d(y,I,s,Q,b,V,W,n);
                    continue;
                else
                    n,S,L,y,s,A=w:E(I,A,s,n,y,W);
                    continue;
                end;elseif n<=74 then
                if n<=68 then
                    n,U,S,L,y,b,A=w:x(b,s,n,I,W,U,A,y);
                    continue;elseif n<=71 then
                    n,U,S,L,b,s=w:R(W,I,y,U,b,s,n);
                    continue;
                else
                    n,S,L,Q,t,B,b=w:f(n,b,t,E,W,I,y,Q,B);
                    continue;
                end;elseif n<=79 then
                n,S,L,y,B,V,b=w:H(b,U,s,y,B,n,t,V,Q,W,I);
                continue;elseif n<=82 then
                n,S,L,A=w:W(N,W,A,I,y,n,Q);
                continue;
            else
                n,S,L,t,y,b=w:O(n,b,B,I,V,y,A,s,W,t);
                continue;
            end;elseif n<=128 then
            if n<=106 then
                if n<=95 then
                    if n<=90 then
                        n,U,S,L,t,s=w:q(N,t,U,V,B,n,W,y,I,s,Q);
                        continue;
                    else
                        n,S,L,Q,t,y,V=w:u(Q,B,V,I,W,y,n,t);
                        continue;
                    end;elseif n<=100 then
                    n,S,L,y,B,V,b=w:P(b,s,I,W,n,A,y,V,B);
                    continue;elseif n<=103 then
                    n,S,L,t,y,V,b=w:Q(n,W,t,I,b,V,s,A,y);
                    continue;
                else
                    n,S,L,t,y,s=w:D(I,n,t,s,y,U,B);
                    continue;
                end;elseif n<=117 then
                if n<=111 then
                    n,U,S,L,y,V,s,A=w:o(s,V,U,n,W,b,A,I,y);
                    continue;
                else
                    n,U,S,L,t,y,B,V=w:t(s,Q,V,b,E,B,y,n,W,I,t,U);
                    continue;
                end;elseif n<=122 then
                n,S,L,N,t,y,B,V=w:z(t,n,Q,W,I,b,y,N,V,B,E);
                continue;
            else
                n,S,L,y,V,b=w:J(b,W,A,s,V,y,I,n,B,t);
                continue;
            end;elseif n<=150 then
            if n<=139 then
                if n<=133 then
                    n,S,L,y,V=w:e(W,I,V,B,b,y,n,t);
                    continue;elseif n<=136 then
                    n,S,L,y,B,V,b=w:Z(s,Q,B,W,n,y,V,I,b);
                    continue;
                else
                    n,U,S,L,t,y,B=w:l(n,B,W,U,t,I,Q,b,y,V);
                    continue;
                end;elseif n<=144 then
                if n<=141 then
                    n,S,L,B=w:F(I,W,Q,B,y,n);
                    continue;
                else
                    n,S,L,t,y,V,b=w:L(V,W,U,n,y,t,I,B,b);
                    continue;
                end;
            else
                n,S,L,t,y,B,V,b=w:U(A,s,y,b,B,V,W,I,t,n);
                continue;
            end;elseif n<=161 then
            if n<=155 then
                n,S,L,Q,t,y,B,s=w:V(y,n,t,Q,U,I,B,s,W,V);
                continue;
            else
                n,S,L,t,y,B,V=w:r(n<=158,t,V,y,b,W,U,I,B,n);
                continue;
            end;elseif n<=166 then
            c,o,v,R,x,F,K,u,C=w:b(n,I,U,b,V,y,Q,W,B,N);
            if c==2 then
                n,U,S,L,N,y,B,V=o,v,R,x,F,K,u,C;
                continue;elseif c==1 then
                return Q;
            end;
        else
            n,U,S,L,t,y,V,b=w:m(y,I,Q,B,b,V,U,s,t,n);
            continue;
        end;
        S,L=I[1],I[2];
    end;
    I[2]=L;
    I[1]=S;
end,[6]=assert,M=function(w,S,K,I,h,v,L,M,F)
    if I<=39 then
        if I<=37 then
            local C,o=S-128+128*K,2+v;
            return 158,L[1],L[2],o,M,F,C,K;elseif I<=38 then
            local C=w[35](h,2);
            return not(128>C)and 29 or 121,L[1],L[2],v,C,F,S,K;
        else
            local C=w[35](h,v+2);
            return not(128<=C)and 50 or 123,L[1],L[2],v,M,F,S,C;
        end;elseif I<=40 then
        local w,h=F-128+S*128,v+2;
        return 154,L[1],L[2],h,M,w,S,K;elseif I<=41 then
        local w=1+v;
        return 154,L[1],L[2],w,M,F,S,K;
    else
        local w=S-128;
        local S,I=128*K+w,v+2;
        return 137,L[1],L[2],I,M,F,S,K;
    end;
end,vP=function(w,S,K,I,h,v,L,M,F,C,o,c,X)
    if K<=7 then
        local u=h-128;
        local x=(X-128)*128+(16384*C+u);
        return 100,M+3,x,o,c,I,v;elseif K<=8 then
        local K,u=w[35](S,M+3),h-128;
        local S=(X-128)*128+((C-128)*16384+(u+K*2097152));
        return 100,M+4,S,o,c,I,v;
    else
        local S,K=12,(X+o*F)%256;
        w[84](C,S,(w[104](K,w[35](h,L+S),M)));
        S=13;
        local I=(X+K*F)%256;
        w[84](C,S,(w[104](I,w[35](h,L+S),M)));
        return 238,M,h,14,(X+F*I)%256,w[84],w[35];
    end;
end,h=function(w,...)
    (...)[...]=nil;
end},{}):PQ(...);