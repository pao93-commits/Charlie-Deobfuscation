return setmetatable({[125]=string.gmatch,Zq=function(A,u,I,r,Y,G,j,B)
    if u<=29 then
        if u<=28 then
            local F=A[41](j,2+I);
            return 128>F and 17 or 9,G,I,B,Y,F;
        else
            local A=r+128*(Y-128);
            return 27,2+G,I,B,A,r;
        end;elseif u<=30 then
        local A=Y+(B-128)*128;
        return 24,G,I+2,A,Y,r;
    else
        local A=16384*(B-128);
        local u=Y-128+128*r+A;
        return 21,G+3,I,u,Y,r;
    end;
end,mt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X,s,J)
    if Y<=155 then
        local x=s+1;
        return 145,X,B,J,G,v,r,f,u,j,l,I,D;elseif Y<=156 then
        local Y,v=0,B[7];
        local x,t=A[41](v,F),F+1;
        if x<=123 then
            return 201,X,B,Y,v,x,r,f,u,j,l,I,D;
        else
            return 203,X,Y,J,v,x,r,f,u,j,l,I,D;
        end;
    else
        local u,I,r,Y=A[88],(s+144)%256,A[31](F),F-F%4;
        local A,j=Y-1,4+0;
        return 54,{X,nil,0-j,j,A+0},B,J,G,I,144,u,93,181,r,2425393296,Y;
    end;
end,[3]=rawset,b=function(A,u,I,r,Y,G,j,B,F)
    if I<=121 then
        local I,D,v=(B-128)*16384,Y-128,r*128;
        local r=D+I+v;
        return 228,3+G,u,r;
    else
        local I=A[41](F,3);
        local A,r,Y,F=(G-128)*128,(u-128)*2097152,16384*(j-128),I%128;
        return 203,r+(A+(I-I%128)*2097152+Y+F),4,B;
    end;
end,Ut=function(A,u,I,r,Y,G,j,B,F)
    if u<=64 then
        if u<=63 then
            local D=A[41](r,2+j);
            return 128<=D and 208 or 26,B,G,D;
        else
            local D=A[41](r,1+j);
            return 128<=D and 127 or 71,B,D,Y;
        end;elseif u<=65 then
        local u=A[41](r,1+j);
        return 128>u and 188 or 95,B,G,u;
    else
        local A,u=F-1,1+0;
        return 108,{I-u,nil,u,B,A+0},G,Y;
    end;
end,[14]=3.974789738E9,Hq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f)
    if G<=10 then
        if G<=9 then
            return 110<v and 25 or 17,l,F,D,I,f,v,r,Y,j,u,B;
        else
            local X,s,J=16384*(D-128),f-128,v*128;
            local x=s+X+J;
            return 27,l,F+3,x,I,f,v,r,Y,j,u,B;
        end;elseif G<=11 then
        local G,X,s,J=A[88],(144+I)%256,A[31](D),D-D%4;
        local A,x=J-1,4+0;
        return 117,{0-x,nil,x,A+0,l},F,D,X,144,G,93,181,s,2425393296,J;
    else
        local A=f+(D-128)*128;
        return 11,l,2+F,A,I,f,v,r,Y,j,u,B;
    end;
end,Pq=function(A,u,I,r,Y,G,j,B)
    if I<=163 then
        if I<=162 then
            local F,D,v=B[3],B[4],B[2];
            local l,f=F+D,D<=0;
            D,F=l>=v,l<=v;
            v=f and D or not f and F;
            B[3]=l;
            if v then
                return 101,B,Y,l;
            else
                return 28,B,Y,r;
            end;
        else
            local F=A[41](G,u+1);
            return F>=128 and 252 or 145,B,F,r;
        end;elseif I<=164 then
        return 177,B[5],Y,r;
    else
        return j~=1 and 8 or 7,B,Y,r;
    end;
end,[11]=function(A,A,A)
    return function(A,A,A,u)
        local u=A[1];
        local I=A[2];
        return function()
            local A,r,Y=0;
            while true do
                if A<=1 then
                    if A<=0 then
                        u[6][u[5]]=(1011279*u[6][u[5]]+70222375)%268435456;
                        u[6][u[5]]=(978417*u[6][u[5]]+139938355)%268435456;
                        u[6][u[5]]=(844503*u[6][u[5]]+14176487)%268435456;
                        A,r=2,289801*u[6][u[5]];
                    else
                        return;
                    end;elseif A<=2 then
                    u[6][u[5]]=(r+227450365)%268435456;
                    u[6][u[5]]=(859103*u[6][u[5]]+129595411)%268435456;
                    u[6][u[5]]=(628795*u[6][u[5]]+238736121)%268435456;
                    A,r,Y=3,83041*u[6][u[5]]+242964063,268435456;
                else
                    u[6][u[5]]=r%Y;
                    u[6][u[5]]=(456869*u[6][u[5]]+112039727)%268435456;
                    I[6][I[5]]=(1*I[6][I[5]]+257932302)%268435456;
                    u[6][u[5]],A=(672271*u[6][u[5]]+45717593)%268435456,1;
                end;
            end;
        end;
    end;
end,S=function(A,u,I,r,Y,G,j,B,F,D)
    if F<=131 then
        if F<=130 then
            local v=128*(Y-128)+D;
            return 131,I,u,r+2,v,D,G,B;
        else
            local v=Y-87018;
            local l,f,X=A[85](v),A[85](v),1+0;
            return 175,{I,X,nil,1-X,v+0},u,r,l,f,G,B;
        end;elseif F<=132 then
        local F=A[41](j,2+u);
        return 128>F and 210 or 155,I,u,r,Y,D,G,F;
    else
        local A=B+128*(G-128);
        return 240,I,u+2,r,Y,D,A,B;
    end;
end,dq=function(A,A,u,I,r,Y)
    if u<=54 then
        local G,j,B=Y[3],Y[4],Y[5];
        local F,D=G+j,j<=0;
        G,j=F>=B,F<=B;
        B=D and G or not D and j;
        Y[3]=F;
        if B then
            return 141,r,F;
        else
            return 112,r,A;
        end;elseif u<=55 then
        return I>140 and 142 or 138,r,A;
    else
        local u,I,G=Y[1],Y[3],Y[5];
        local j,B=u+I,I<=0;
        u,I=j>=G,j<=G;
        G=B and u or not B and I;
        Y[1]=j;
        if G then
            return 116,j,A;
        else
            return 209,r,A;
        end;
    end;
end,Rq=function(A,u,I,r,Y,G,j)
    if r<=248 then
        if r<=247 then
            local B=A[41](G,Y+2);
            return 128>B and 17 or 251,Y,B,I;
        else
            return 71,1+Y,u,I;
        end;elseif r<=249 then
        local r=A[41](G,Y+2);
        return 128>r and 104 or 169,Y,u,r;
    else
        local A,r=16384*(u-128),I-128;
        local u=128*j+(r+A);
        return 33,Y+3,u,I;
    end;
end,Jq=function(A,u,I,r,Y,G,j,B,F,D,v)
    if j<=171 then
        if j<=170 then
            local l=(I-128)*128+Y;
            return 225,v,B+2,F,l,Y;
        else
            local l,f=16384*(B-128),G-128;
            local G=l+128*r+f;
            return 47,3+v,G,F,I,Y;
        end;elseif j<=172 then
        local r=A[41](D,3+B);
        local G,j,l,f,X=(F-128)*128,(u-128)*2097152,16384*(I-128),r%128,r%128;
        local u=(r-X)*2097152;
        X=G+l+(u+(f+j));
        return 228,v,B+4,X,I,Y;
    else
        local u=A[41](D,B);
        return u<128 and 178 or 76,v,B,F,I,u;
    end;
end,[19]=function(A,A,A,A)
    return function(A,A,u,u,u)
        local u=A[1];
        local I=A[2];
        return function()
            local A=0;
            while true do
                if A<=0 then
                    u[6][u[5]](I[6][I[5]]);
                    A=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,fq=function(A,u,I,r,Y,G,j)
    if Y<=255 then
        local Y=A[41](r,2+G);
        if 128>Y then
            return 229,Y,I,j;
        else
            return 30,r,I,Y;
        end;
    else
        local A,Y,G=u[5],u[2],u[4];
        local B,F=A+Y,Y<=0;
        Y,A=B>=G,B<=G;
        G=F and Y or not F and A;
        u[5]=B;
        if G then
            return 173,r,B,j;
        else
            return 44,r,I,j;
        end;
    end;
end,uq=function(A,u,I,r,Y,G,j,B)
    if Y<=13 then
        local F=A[41](j,B+2);
        return 128>F and 149 or 90,B,u,F;elseif Y<=14 then
        local Y=1+u;
        local F=A[41](j,Y);
        return 128<=F and 185 or 84,Y,F,r;
    else
        local A,Y=16384*(r-128),G-128;
        local r=128*I+(A+Y);
        return 96,B,u+3,r;
    end;
end,tq=function(A,u,I,r,Y,G,j,B)
    if B<=18 then
        local B=A[41](Y,3+u);
        local F,D,v,l=(r-128)*128,(I-128)*2097152,16384*(j-128),B%128;
        local f=D+((B-B%128)*2097152+l+(F+v));
        return 96,u+4,f;
    else
        local B=A[41](Y,3+G);
        local A,Y,F,D,v=(r-128)*128,2097152*(I-128),16384*(j-128),B%128,B%128;
        local I=2097152*(B-v);
        B,v=D+(A+F)+I+Y,4+G;
        return 145,u,B;
    end;
end,[24]=string.byte,x=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if j<=159 then
        if j<=158 then
            local s=A[41](G,1+u);
            return 128>s and 133 or 202,r,G,u,B,l,s,Y,f;
        else
            l[-1]=B;
            l[-2]={};
            A[70](l,v);
            return 127,r,u,u,F,A[X](A,l,nil),I,Y,f;
        end;elseif j<=160 then
        local j=A[41](G,B);
        return j>=128 and 72 or 65,r,G,u,B,l,I,Y,j;
    else
        return 232,r[3],G,D,B,l,I,u,f;
    end;
end,[1]=string.rep,[48]=table.move,N=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X,s,J,x,t,m)
    if u<=60 then
        local u={};
        X[-1]=x;
        m[-1]=s;
        t[-1]=r;
        F[-1]=Y;
        X[-2]=u;
        m[-2]=u;
        t[-2]=u;
        F[-2]=u;
        A[70](X,D);
        A[70](m,D);
        A[70](t,D);
        A[70](F,D);
        return 127,l,A[f](A,I,s,t,m,J,F,X,nil,r,x,v,B,Y,G),f;
    else
        local u=A[41](j,l);
        return u<128 and 221 or 78,G,B,u;
    end;
end,[94]=xpcall,Ct=function(A,u,I,r,Y,G,j,B,F)
    if F<=87 then
        local D=A[41](j,u+2);
        return 128<=D and 178 or 199,I,B,D;elseif F<=88 then
        local j=A[41](u,r+1);
        return j>=128 and 160 or 191,I,j,G;
    else
        local I,j,j=A[41](u,Y),1+Y,A[31](r);
        A[28](j,0,I);
        return 192,j,B,G;
    end;
end,[25]=buffer.readu32,TU=buffer.create(16),nt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if r<=94 then
        local s=A[41](F,1);
        return s<128 and 143 or 213,l,s,Y,I,G,D,F,B,X;elseif r<=95 then
        local r=A[41](u,2+f);
        return 128<=r and 132 or 38,l,v,Y,I,r,D,F,B,X;
    else
        local u,I,r=(27+Y)%256,A[31](j),j-j%4;
        local A,Y=r-1,4+0;
        local G=0-Y;
        return 200,{A+0,l,nil,Y,G},v,u,27,93,181,I,454761243,r;
    end;
end,[109]=bit32.band,Jt=function(A,u,I,r,Y,G,j)
    if u<=67 then
        return j>29 and 214 or 151,Y,G,j;elseif u<=68 then
        local u,B=r-1,1+0;
        return 176,{Y,I-B,B,nil,u+0},G,j;
    else
        local u=A[41](G,r+1);
        if 128<=u then
            return 198,Y,G,u;
        else
            return 51,Y,u,j;
        end;
    end;
end,[40]=pairs,[31]=buffer.create,cq=function(A,u,I,r,Y,G,j,B,F)
    if u<=257 then
        local D=(G-128)*128+F;
        return 90,Y+2,D,j,I;elseif u<=258 then
        local u=A[41](B,1+G);
        return 128>u and 216 or 96,Y,G,j,u;
    else
        local A,u,B=r[2],r[5],r[4];
        local F,D=A+u,u<=0;
        u,A=F>=B,F<=B;
        B=D and u or not D and A;
        r[2]=F;
        if B then
            return 230,Y,G,F,I;
        else
            return 161,Y,G,j,I;
        end;
    end;
end,[63]=coroutine.yield,P={3484,3037626111,3410104356,3867897620,1963502830,1196861999,3671649140,1517012217,2846567853},Fq=function(A,A,u,I,r,Y)
    if r<=1 then
        if r<=0 then
            return 19,I,u,(Y-128)*128+A;
        else
            local A,G,j=I[5],I[1],I[2];
            local B,F=A+G,G<=0;
            G,A=B>=j,B<=j;
            j=F and G or not F and A;
            I[5]=B;
            if j then
                return 7,I,u,B;
            else
                return 13,I,u,Y;
            end;
        end;elseif r<=2 then
        return 22,I[1],u,Y;
    else
        return 21,I,1+u,Y;
    end;
end,[113]=bit32.countlz,[23]=buffer.writeu16,kt=function(A,u,I,r,Y,G,j,B)
    if G<=105 then
        if G<=104 then
            return u>48 and 20 or 114,r,j,Y,B;
        else
            local F,D,v,l=j+1,(Y+176)%256,2964369584,0;
            A[36](A.TU,l,(A[126](A[25](I,l+F),v,A.qU[D])));
            return 21,r,F,D,v;
        end;elseif G<=106 then
        local G=A[41](I,3+j);
        local I,F,D,v=(Y-128)*128,(B-128)*2097152,(u-128)*16384,G%128;
        local u=F+(G-G%128)*2097152+(D+(v+I));
        return 79,r,4+j,u,B;
    else
        local u,I=A[85](j*3),1+0;
        local A=1-I;
        return 197,{j+0,r,A,I,nil},u,Y,B;
    end;
end,wq=function(A)
    return true,156,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,St=function(A)
    return true,5,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,k=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if G<=13 then
        if G<=12 then
            local f=A[41](B,u);
            return 128>f and 82 or 105,v,f,I,Y;
        else
            j[D]=r;
            return 162,v,l,I,Y;
        end;elseif G<=14 then
        local u=F+(I-128)*128;
        return 68,2+v,l,u,Y;
    else
        local u=A[41](B,2+v);
        return 128<=u and 19 or 227,v,l,I,u;
    end;
end,Q=function(A,A,u,I,r,Y,G,j,B,F,D,v)
    if Y<=98 then
        if Y<=97 then
            local l,f,X=(I-128)*16384,D-128,v*128;
            return 246,G,A,B,j,X+(l+f),v;
        else
            local D=128*(j-128)+F;
            return 110,G,2+A,B,D,I,v;
        end;elseif Y<=99 then
        local Y=(B-128)*128+j;
        return 213,G,2+A,Y,j,I,v;
    else
        local Y,F=(v-128)*16384,r-128;
        local r=Y+u*128+F;
        return 142,3+G,A,B,j,I,r;
    end;
end,Oq=function(A,u,I,r,Y,G,j,B,F,D)
    if D<=2 then
        if D<=0 then
            local v=A[41](B,3+F);
            local l,f,X,s,J=128*(Y-128),2097152*(u-128),(G-128)*16384,v%128,2097152*(v-v%128);
            return 136,I,j,X+l+f+J+s,r,4+F;elseif D<=1 then
            return 182,I,j,Y,1+r,F;
        else
            return 136,I,j,u+128*(Y-128),r,2+F;
        end;elseif D<=3 then
        return 136,I,j,Y,r,1+F;elseif D<=4 then
        local u,G=I[3],A[41](B,j);
        return 128<=G and 94 or 146,u,G,Y,r,F;
    else
        return 66,I[5],j,Y,r,F;
    end;
end,VU=function(A,u,I,r)
    local Y=A[63];
    Y();
    for A,G in u,I,r do
        Y(true,A,G);
    end;
end,[126]=bit32.bxor,[116]=buffer.readi16,xq=function(A,A,u,I,r)
    if A<=57 then
        local Y,G,j=I[2],I[1],I[3];
        local B,F=Y+G,G<=0;
        G,Y=B>=j,B<=j;
        j=F and G or not F and Y;
        I[2]=B;
        if j then
            return 131,B;
        else
            return 124,u;
        end;elseif A<=58 then
        return 87==r and 129 or 78,u;
    else
        return 213==r and 41 or 210,u;
    end;
end,[86]=function(A,u,u,u,I,r,Y,G,j,B,F,F,D,D,v,v,v)
    local v,l,f,X,s,J,x,t,m,L,i,S,N,h,M,W,H,V=A[85],A[108],A[126],A[109],A[98],A[41],A[36],A[25],A[54],A[48],A[79],A[6],A[59],A[42],A[91],A.WU,A[73],A.CU;
    return function(p,p,a,R,T,b)
        local b,e,C,U,P,o,n,K,z,Q,c,O,y,g,_,Z,q,E=v,l,f,X,s,J,x,t,m,L,i,S,N,h,M,W,H,V;
        return function(...)
            local v,l,f,X,s,J,x,t,m;
            local L=b(r);
            local r,i,S,N,h,M;
            if I==125 then
                r,i,S,N,h,M=G,B,I,T,R,a;
                while true do
                    local W=u[r];
                    if W>=48 then
                        if W<72 then
                            if W>=60 then
                                if W>=66 then
                                    if W<69 then
                                        if W<67 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=e(L[i],J);
                                        else
                                            if W~=68 then
                                                i+=1;
                                                L[i]=L[C(Y[r],(U(C(u[r],r,S),127)))];
                                            else
                                                r=C(Y[r],(U(C(16,u[r],S),127)));
                                            end;
                                        end;
                                    else
                                        if W>=70 then
                                            if W==71 then
                                                L[i-C(Y[r],(U(C(u[r],r,107),127)))]=L[i];
                                                i=i-1;
                                            else
                                                J=L[i];
                                                r,i=J,i-1;
                                            end;
                                        else
                                            J=C(Y[r],(U(C(N,(U(P(N,29),7))),536870911)));
                                            local H,V,k=P(J,8),U(J,255),F[4];
                                            local d=C(k[H],102499434);
                                            k[H]=d;
                                            k,H=F[7],d+1;
                                            d=o(k,H);
                                            local w,Ap;
                                            if d<128 then
                                                w,Ap=d,H+1;
                                            else
                                                local up=o(k,H+1);
                                                if up<128 then
                                                    w,Ap=(d-128)*128+up,H+2;
                                                else
                                                    local Ip=o(k,H+2);
                                                    if Ip<128 then
                                                        w,Ap=(d-128)*16384+(up-128)+Ip*128,H+3;
                                                    else
                                                        local rp=o(k,H+3);
                                                        w,Ap=(d-128)*128+(up-128)*2097152+(Ip-128)*16384+rp%128+(rp-rp%128)*2097152,H+4;
                                                    end;
                                                end;
                                            end;
                                            d,H=V*16843009,Ap+w;
                                            local up=H-w%4;
                                            for w=Ap,up-1,4 do
                                                n(k,w,(C(K(k,w),d)));
                                            end;
                                            for d=up,H-1,1 do
                                                z(k,d,(C(o(k,d),V)));
                                            end;
                                            Y[r]=197;
                                            u[r]=95;
                                        end;
                                    end;
                                else
                                    if W>=63 then
                                        if W<64 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]-J;
                                        else
                                            if W==65 then
                                                J,m=L[i],L[i-1];
                                                L[i-1]=m[J];
                                                L[i]=m;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]//J;
                                            end;
                                        end;
                                    else
                                        if W<61 then
                                            J=i-1;
                                            m=L[J];
                                            L[J]=L[i];
                                            L[i]=m;
                                        else
                                            if W~=62 then
                                                i+=1;
                                                L[i]=p[C(Y[r],(U(S,127)))];
                                            else
                                                i+=1;
                                                L[i]=Y[r];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if W<54 then
                                    if W<51 then
                                        if W<49 then
                                            J={...};
                                            Q(J,1,C(Y[r],(U(S,127))),1,L);
                                        else
                                            if W~=50 then
                                                L[i]=#L[i];
                                            else
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(h,(U(P(h,29),7))),536870911))),Y[r+2];
                                                for H=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=95;
                                                r=r+2;
                                            end;
                                        end;
                                    else
                                        if W<52 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]..J;
                                        else
                                            if W~=53 then
                                                J,m=C(Y[r],(U(S,127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                L[f]=O(L[f](y(L,f+1,i)));
                                                i=f;
                                            else
                                                J,m=p[C(Y[r],(U(C(u[r],S,76),127)))],L[i];
                                                i-=1;
                                                J[6][J[5]]=m;
                                            end;
                                        end;
                                    end;
                                else
                                    local H=m;
                                    if W>=57 then
                                        if W<58 then
                                            i=i-1;
                                        else
                                            if W~=59 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<J;
                                            else
                                                if v then
                                                    for V in g,v,nil do
                                                        local k=v[V];
                                                        if k then
                                                            k[6]=k;
                                                            k[4]=L[V];
                                                            k[5]=4;
                                                            v[V]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if X then
                                                    for V,k in g,X,nil do
                                                        local d=k[4];
                                                        if X then
                                                            k=X[V];
                                                            if k then
                                                                local w,Ap=V+d-1,b(d);
                                                                Q(L,V,w,1,Ap);
                                                                k[6]=Ap;
                                                                k[5]=1;
                                                                X[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                J=C(Y[r],(U(C(S,u[r]),127)));
                                                if J==0 then
                                                    return;
                                                end;
                                                return y(L,i-J+1,i);
                                            end;
                                        end;
                                    else
                                        if W<55 then
                                            i+=1;
                                            L[i]=L[Y[r]];
                                            r+=1;
                                            i+=1;
                                            L[i]=D[r];
                                        else
                                            if W==56 then
                                                i+=1;
                                                L[i]=A[C(Y[r],(U(C(u[r],S),127)))];
                                            else
                                                local V,k=L[i];
                                                repeat
                                                    local d=V%4294967296;
                                                    if d~=d then
                                                        k=0;
                                                        break;
                                                    end;
                                                    k=d-d%1;
                                                until true;
                                                L[i]=k;
                                            end;
                                        end;
                                    end;
                                    m=H;
                                end;
                            end;
                        else
                            if W>=84 then
                                if W>=90 then
                                    if W<93 then
                                        if W<91 then
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                        else
                                            if W==92 then
                                                N=L[i];
                                                i=i-1;
                                            else
                                                J,m=C(Y[r],(U(C(u[r],r),127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                                Q(s,1,m,f,L);
                                            end;
                                        end;
                                    else
                                        if W>=94 then
                                            if W==95 then
                                             else
                                                r,i=if L[i]then r else C(Y[r],(U(C(S,66,u[r]),127))),i-1;
                                            end;
                                        else
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                else
                                    if W>=87 then
                                        if W>=88 then
                                            if W==89 then
                                                r=if L[i]then C(Y[r],(U(C(u[r],S,123),127)))else r;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=U(L[i],J);
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]>=J;
                                        end;
                                    else
                                        if W>=85 then
                                            if W~=86 then
                                                for H=1,C(Y[r],(U(C(u[r],r),127))),1 do
                                                    L[i+H]=nil;
                                                end;
                                                i=i+C(Y[r],(U(C(u[r],r),127)));
                                            else
                                                L[Y[r]]=L[i];
                                                i-=1;
                                                r+=1;
                                                L[Y[r]]=L[i];
                                                i=i-1;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]>J;
                                        end;
                                    end;
                                end;
                            else
                                if W>=78 then
                                    if W<81 then
                                        if W<79 then
                                            J,m,f=L[i],L[i-1],L[i-2];
                                            i-=3;
                                            f[m]=J;
                                        else
                                            if W~=80 then
                                                if L[i]then
                                                 else
                                                    i-=1;
                                                    r=C(Y[r],78);
                                                end;
                                            else
                                                J,m=C(Y[r],(U(C(S,87,u[r]),127))),L[i];
                                                i-=1;
                                                f,s=i-J,L[i];
                                                x=s.n;
                                                t=J-1+x;
                                                s.n=t;
                                                Q(s,1,x,J,s);
                                                Q(L,f+1,i-1,1,s);
                                                l,i=O(L[f](y(s,1,s.n))),f+m-1;
                                                Q(l,1,m,f,L);
                                            end;
                                        end;
                                    else
                                        if W>=82 then
                                            if W~=83 then
                                                i+=1;
                                                L[i]=C(Y[r],(U(C(S,17),127)));
                                            else
                                                if v then
                                                    local H=C(Y[r],(U(C(u[r],r,S),127)));
                                                    local V=v[H];
                                                    if V then
                                                        V[6]=V;
                                                        V[4]=L[H];
                                                        V[5]=4;
                                                        v[H]=nil;
                                                    end;
                                                end;
                                            end;
                                        else
                                            L[C(Y[r],(U(S,127)))]=L[i];
                                            i-=1;
                                        end;
                                    end;
                                else
                                    if W<75 then
                                        if W<73 then
                                            i+=1;
                                            L[i]=D[r];
                                            r+=1;
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<=J;
                                        else
                                            if W~=74 then
                                                J=p[C(Y[r],(U(C(r,20,S),127)))];
                                                i+=1;
                                                L[i]=J[6][J[5]];
                                            else
                                                J,i=L[i],B+1;
                                                L[B+1]=J;
                                            end;
                                        end;
                                    else
                                        if W<76 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]/J;
                                        else
                                            if W==77 then
                                                J=L[i-C(Y[r],(U(C(15,S),127)))];
                                                i+=1;
                                                L[i]=J;
                                            else
                                                if L[i]then
                                                    i-=1;
                                                    r=C(Y[r],(U(C(S,u[r]),127)));
                                                else
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if W>=24 then
                            if W>=36 then
                                if W<42 then
                                    if W>=39 then
                                        if W>=40 then
                                            if W==41 then
                                                J,m=C(Y[r],(U(C(r,72,S),127))),L[i];
                                                i-=1;
                                                f=L[i-m];
                                                Q(L,i-m+1,i,J+1,f);
                                                i=i-m;
                                            else
                                                L[i]=not L[i];
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=c(L[i],J);
                                        end;
                                    else
                                        if W<37 then
                                            J=C(Y[r],(U(C(M,(U(P(M,29),7))),536870911)));
                                            local H,V,k=P(J,8),U(J,255),F[4];
                                            local d=C(k[H],102499434);
                                            k[H]=d;
                                            k,H=F[7],d+1;
                                            d=o(k,H);
                                            local w,Ap;
                                            if d<128 then
                                                w,Ap=d,H+1;
                                            else
                                                local up=o(k,H+1);
                                                if up<128 then
                                                    w,Ap=(d-128)*128+up,H+2;
                                                else
                                                    local Ip=o(k,H+2);
                                                    if Ip<128 then
                                                        w,Ap=(d-128)*16384+(up-128)+Ip*128,H+3;
                                                    else
                                                        local rp=o(k,H+3);
                                                        w,Ap=(d-128)*128+(up-128)*2097152+(Ip-128)*16384+rp%128+(rp-rp%128)*2097152,H+4;
                                                    end;
                                                end;
                                            end;
                                            H,d=V*16843009,Ap+w;
                                            local up=d-w%4;
                                            for w=Ap,up-1,4 do
                                                n(k,w,(C(K(k,w),H)));
                                            end;
                                            for H=up,d-1,1 do
                                                z(k,H,(C(o(k,H),V)));
                                            end;
                                            Y[r]=39;
                                            u[r]=95;
                                        else
                                            if W~=38 then
                                                J,m=Y[r],C(N,U(P(N,14),262143),(U(P(N,28),15)));
                                                f=J<2097152 and 7 or 14;
                                                s,x=U(J,c(1,f)-1),P(J,f);
                                                Y[r]=C(s,56,(U(m,127)));
                                                u[r]=C(x,98,(U(P(m,7),127)));
                                                r=r-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]%J;
                                            end;
                                        end;
                                    end;
                                else
                                    if W<45 then
                                        if W<43 then
                                            i+=1;
                                            L[i]=D[r];
                                        else
                                            if W~=44 then
                                                i+=1;
                                                L[i]={};
                                            else
                                                L[i]=_(L[i]);
                                            end;
                                        end;
                                    else
                                        if W>=46 then
                                            if W==47 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i][J];
                                            else
                                                i+=1;
                                                L[i]=u;
                                            end;
                                        else
                                            J,m,f=Y[r]+1,Y[r+1],Y[r+2];
                                            for H=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=95;
                                            r=r+2;
                                        end;
                                    end;
                                end;
                            else
                                if W<30 then
                                    if W>=27 then
                                        if W<28 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<=J;
                                        else
                                            if W==29 then
                                                J,m,f=L[i],L[i-1],L[i-2];
                                                i-=2;
                                                f[m]=J;
                                            else
                                                r,i=if L[i]then C(Y[r],(U(C(82,S),127)))else r,i-1;
                                            end;
                                        end;
                                    else
                                        if W>=25 then
                                            if W==26 then
                                                local H;
                                                local V,k=L[i],D[r];
                                                local d=k[-2];
                                                if d then
                                                    local w=#d/3;
                                                    if w>0 then
                                                        H={};
                                                        local Ap,up=v,X;
                                                        for Ip=1,w,1 do
                                                            local w=(Ip-1)*3;
                                                            local rp,Yp=d[w+3],d[w+2];
                                                            if rp==2 then
                                                                Ap=Ap or{};
                                                                local Gp=Ap[Yp];
                                                                if Gp then
                                                                 else
                                                                    Gp={[6]=L,[5]=Yp};
                                                                    Ap[Yp]=Gp;
                                                                end;
                                                                H[Ip]=Gp;
                                                            else
                                                                if rp==3 then
                                                                    H[Ip]=L[Yp];
                                                                else
                                                                    if rp==1 then
                                                                        H[Ip]=p[Yp];
                                                                    else
                                                                        if rp==0 then
                                                                            up=up or{};
                                                                            local rp=up[Yp];
                                                                            if rp then
                                                                             else
                                                                                rp={[5]=Yp,[6]=L,[4]=d[w+1]};
                                                                                up[Yp]=rp;
                                                                            end;
                                                                            H[Ip]=rp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        v,X=Ap,up;
                                                    else
                                                    end;
                                                else
                                                end;
                                                d=k[-1];
                                                k[d]=H;
                                                local H=V(y(k,1,k[0]));
                                                k[d]=nil;
                                                L[i]=H;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]~=J;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=h;
                                        end;
                                    end;
                                else
                                    if W<33 then
                                        if W<31 then
                                            L[Y[r]]=L[i];
                                            i-=1;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i-=1;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i=i-1;
                                        else
                                            if W==32 then
                                                J=C(Y[r],(U(C(r,S),127)));
                                                m={n=J};
                                                Q(L,i-J+1,i,1,m);
                                                i=i-J+1;
                                                L[i]=m;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]==J;
                                            end;
                                        end;
                                    else
                                        if W<34 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]+J;
                                        else
                                            if W~=35 then
                                                i-=C(Y[r],(U(C(S,14),127)));
                                            else
                                                i+=1;
                                                L[i]=M;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W<12 then
                                if W>=6 then
                                    if W<9 then
                                        if W>=7 then
                                            if W~=8 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]^J;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]*J;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=N;
                                        end;
                                    else
                                        if W>=10 then
                                            if W==11 then
                                                i+=1;
                                                L[i]=Y;
                                            else
                                                i+=1;
                                                L[i]=Z[D[r]];
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            local H,V=U(L[i],4294967295),U(J,4294967295);
                                            local k,d,w,Ap=U(H,65535),P(H,16),U(V,65535),P(V,16);
                                            V=U(k*w+c(U(k*Ap+d*w,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                k=V%4294967296;
                                                if k~=k then
                                                    w=0;
                                                    break;
                                                end;
                                                w=k-k%1;
                                            until true;
                                            L[i]=w;
                                        end;
                                    end;
                                else
                                    if W<3 then
                                        if W>=1 then
                                            if W==2 then
                                                J=L[i];
                                                i+=1;
                                                L[i]=J;
                                                r+=1;
                                                i+=1;
                                                L[i]=D[r];
                                            else
                                                J=Y[r];
                                                local H,V,k=P(J,8),U(J,255),F[4];
                                                local d=C(k[H],102499434);
                                                k[H]=d;
                                                k,H=F[7],d+1;
                                                d=o(k,H);
                                                local w,Ap;
                                                if d<128 then
                                                    w,Ap=d,H+1;
                                                else
                                                    local up=o(k,H+1);
                                                    if up<128 then
                                                        w,Ap=(d-128)*128+up,H+2;
                                                    else
                                                        local Ip=o(k,H+2);
                                                        if Ip<128 then
                                                            w,Ap=(d-128)*16384+(up-128)+Ip*128,H+3;
                                                        else
                                                            local rp=o(k,H+3);
                                                            w,Ap=(d-128)*128+(up-128)*2097152+(Ip-128)*16384+rp%128+(rp-rp%128)*2097152,H+4;
                                                        end;
                                                    end;
                                                end;
                                                H,d=V*16843009,Ap+w;
                                                local up=d-w%4;
                                                for w=Ap,up-1,4 do
                                                    n(k,w,(C(K(k,w),H)));
                                                end;
                                                for H=up,d-1,1 do
                                                    z(k,H,(C(o(k,H),V)));
                                                end;
                                                Y[r]=183;
                                                u[r]=95;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=nil;
                                        end;
                                    else
                                        if W>=4 then
                                            if W~=5 then
                                                S=L[i];
                                                i-=1;
                                                r=C(Y[r],(U(u[r],127)))+1;
                                                break;elseif L[i]then
                                                i=i-1;
                                            else
                                                r=C(Y[r],(U(C(u[r],14),127)));
                                            end;
                                        else
                                            h=L[i];
                                            i=i-1;
                                        end;
                                    end;
                                end;
                            else
                                if W<18 then
                                    if W<15 then
                                        if W<13 then
                                            J,m=C(Y[r],(U(u[r],127))),L[i];
                                            i-=1;
                                            f,s=i-J,L[i];
                                            x=s.n;
                                            t=J-1+x;
                                            s.n=t;
                                            Q(s,1,x,J,s);
                                            Q(L,f+1,i-1,1,s);
                                            L[f]=O(L[f](y(s,1,s.n)));
                                            i=f;
                                        else
                                            if W~=14 then
                                                M=L[i];
                                                i=i-1;
                                            else
                                                i+=1;
                                                L[i]=F;
                                            end;
                                        end;
                                    else
                                        if W>=16 then
                                            if W~=17 then
                                                J=L[i];
                                                r,i=J,i-1;
                                            else
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(N,(U(P(N,29),7))),536870911))),Y[r+2];
                                                for H=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=95;
                                                r=r+2;
                                            end;
                                        else
                                            J,m=C(N,U(P(N,14),262143),(U(P(N,28),15))),Y[r];
                                            f=m<16384 and 7 or(m<2097152 and 14 or 21);
                                            s,x=U(m,c(1,f)-1),P(m,f);
                                            Y[r]=C(s,96,(U(J,127)));
                                            u[r]=C(x,111,(U(P(J,7),127)));
                                            r=r-1;
                                        end;
                                    end;
                                else
                                    if W<21 then
                                        if W>=19 then
                                            if W==20 then
                                                i+=1;
                                                L[i]=D[r];
                                                r+=1;
                                                J=L[i-Y[r]];
                                                i+=1;
                                                L[i]=J;
                                            else
                                                J=C(Y[r],(U(C(S,u[r]),127)));
                                                m=i-J+1;
                                                Q(L,m,i,B+1,L);
                                                i=B+J;
                                            end;
                                        else
                                            J=C(Y[r],(U(C(h,(U(P(h,29),7))),536870911)));
                                            local H,V,k=P(J,8),U(J,255),F[4];
                                            local d=C(k[H],102499434);
                                            k[H]=d;
                                            H,k=F[7],d+1;
                                            d=o(H,k);
                                            local w,Ap;
                                            if d<128 then
                                                w,Ap=d,k+1;
                                            else
                                                local up=o(H,k+1);
                                                if up<128 then
                                                    w,Ap=(d-128)*128+up,k+2;
                                                else
                                                    local Ip=o(H,k+2);
                                                    if Ip<128 then
                                                        w,Ap=(d-128)*16384+(up-128)+Ip*128,k+3;
                                                    else
                                                        local rp=o(H,k+3);
                                                        w,Ap=(d-128)*128+(up-128)*2097152+(Ip-128)*16384+rp%128+(rp-rp%128)*2097152,k+4;
                                                    end;
                                                end;
                                            end;
                                            k,d=V*16843009,Ap+w;
                                            local up=d-w%4;
                                            for w=Ap,up-1,4 do
                                                n(H,w,(C(K(H,w),k)));
                                            end;
                                            for k=up,d-1,1 do
                                                z(H,k,(C(o(H,k),V)));
                                            end;
                                            Y[r]=252;
                                            u[r]=95;
                                        end;
                                    else
                                        if W<22 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=C(L[i],J);
                                        else
                                            if W==23 then
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(M,(U(P(M,29),7))),536870911))),Y[r+2];
                                                for W=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=95;
                                                r=r+2;
                                            else
                                                J=i-C(Y[r],(U(u[r],127)));
                                                m=L[J];
                                                L[J]=L[i];
                                                L[i]=m;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    r=r+1;
                end;
            else
                h,N,M,i,r,S=R,T,a,B,G,I;
            end;
            if S==176 then
                while true do
                    local I=u[r];
                    if I<46 then
                        if I>=23 then
                            if I<34 then
                                if I<28 then
                                    if I>=25 then
                                        if I>=26 then
                                            if I==27 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]~=J;
                                            else
                                                r=if L[i]then C(Y[r],62)else r;
                                            end;
                                        else
                                            J=i-C(Y[r],(U(C(r,54),127)));
                                            m=L[J];
                                            L[J]=L[i];
                                            L[i]=m;
                                        end;
                                    else
                                        if I~=24 then
                                            J=C(Y[r],(U(r,127)));
                                            m=i-J+1;
                                            Q(L,m,i,B+1,L);
                                            i=B+J;
                                        else
                                            J=L[i];
                                            i-=1;
                                            local G,W=U(L[i],4294967295),U(J,4294967295);
                                            local H,V,a,R=U(G,65535),P(G,16),U(W,65535),P(W,16);
                                            W=U(H*a+c(U(H*R+V*a,65535),16),4294967295);
                                            V=nil;
                                            repeat
                                                R=W%4294967296;
                                                if R~=R then
                                                    V=0;
                                                    break;
                                                end;
                                                V=R-R%1;
                                            until true;
                                            L[i]=V;
                                        end;
                                    end;
                                else
                                    if I<31 then
                                        if I>=29 then
                                            if I~=30 then
                                                if v then
                                                    for G in g,v,nil do
                                                        local W=v[G];
                                                        if W then
                                                            W[6]=W;
                                                            W[4]=L[G];
                                                            W[5]=4;
                                                            v[G]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if X then
                                                    for G,W in g,X,nil do
                                                        local H=W[4];
                                                        if X then
                                                            W=X[G];
                                                            if W then
                                                                local V,a=G+H,b(H);
                                                                Q(L,G,V-1,1,a);
                                                                W[6]=a;
                                                                W[5]=1;
                                                                X[G]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                J=C(Y[r],(U(C(S,u[r]),127)));
                                                if J==0 then
                                                    return;
                                                end;
                                                return y(L,i-J+1,i);
                                            else
                                                J,m=C(Y[r],(U(C(u[r],S,r),127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                L[f]=O(L[f](y(L,f+1,i)));
                                            end;
                                            i=f;
                                        else
                                            i+=1;
                                            L[i]=L[C(Y[r],(U(C(66,u[r]),127)))];
                                        end;
                                    else
                                        if I>=32 then
                                            if I~=33 then
                                                J,m=C(Y[r],(U(C(20,S),127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                                Q(s,1,m,f,L);
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]>J;
                                            end;
                                        else
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(h,(U(P(h,29),7))),536870911))),Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=22;
                                            r=r+2;
                                        end;
                                    end;
                                end;
                            else
                                if I<40 then
                                    if I<37 then
                                        local G=r;
                                        if I<35 then
                                            J,m=C(Y[G],(U(S,127))),L[i];
                                            i-=1;
                                            f=L[i-m];
                                            Q(L,i-m+1,i,J+1,f);
                                            i=i-m;
                                        else
                                            if I==36 then
                                                i+=1;
                                                L[i]=Y[G];
                                            else
                                                S=L[i];
                                                i-=1;
                                                r=C(Y[G],(U(C(u[G],43),127)))+1;
                                                break;
                                            end;
                                        end;
                                        r=G;
                                    else
                                        if I>=38 then
                                            if I~=39 then
                                                J,m,f,s,x=L[i-4],L[i-3],L[i-2],L[i-1],L[i];
                                                local G,W=J();
                                                if G then
                                                    L[i-2]=f;
                                                    if x~=0 then
                                                        for H=1,s,1 do
                                                            L[x+H-1]=W[H];
                                                        end;
                                                    else
                                                        Q(W,1,s,i+1,L);
                                                        i+=s;
                                                    end;
                                                    r=C(Y[r],(U(u[r],127)));
                                                else
                                                    i=i-5;
                                                end;
                                                t,l=G,W;
                                            else
                                                for G=1,C(Y[r],(U(C(u[r],r,S),127))),1 do
                                                    L[i+G]=nil;
                                                end;
                                                i=i+C(Y[r],(U(C(u[r],r,S),127)));
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=C(L[i],J);
                                        end;
                                    end;
                                else
                                    if I>=43 then
                                        if I<44 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]-J;
                                        else
                                            if I==45 then
                                                J,m,f,s,x=L[i],L[i-1],L[i-2],L[i-3],q(E);
                                                x(A,s,f,m);
                                                local G=x;
                                                x=i-3;
                                                L[x]=G;
                                                f,m=nil,nil;
                                                L[x+1]=f;
                                                L[x+2]=m;
                                                L[x+3]=J;
                                                L[x+4]=C(Y[r],(U(C(u[r],102,S),127)));
                                                i,s=x+4,G;
                                            else
                                                J,m,f=Y[r]+1,Y[r+1],Y[r+2];
                                                for G=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=22;
                                                r=r+2;
                                            end;
                                        end;
                                    else
                                        if I>=41 then
                                            if I~=42 then
                                                i+=1;
                                                L[i]=p[C(Y[r],(U(S,127)))];
                                            else
                                                L[C(Y[r],(U(C(11,r),127)))]=L[i];
                                                i-=1;
                                            end;
                                        else
                                            i-=1;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I>=11 then
                                if I<17 then
                                    if I<14 then
                                        if I<12 then
                                            h=L[i];
                                            i=i-1;
                                        else
                                            if I==13 then
                                                local G,W=L[i];
                                                repeat
                                                    local H=G%4294967296;
                                                    if H~=H then
                                                        W=0;
                                                        break;
                                                    end;
                                                    W=H-H%1;
                                                until true;
                                                L[i]=W;
                                            else
                                                J=C(Y[r],(U(C(h,(U(P(h,29),7))),536870911)));
                                                local G,W,H=P(J,8),U(J,255),F[4];
                                                local V=C(H[G],102499434);
                                                H[G]=V;
                                                H,G=F[7],V+1;
                                                V=o(H,G);
                                                local a,R;
                                                if V<128 then
                                                    a,R=V,G+1;
                                                else
                                                    local T=o(H,G+1);
                                                    if T<128 then
                                                        a,R=(V-128)*128+T,G+2;
                                                    else
                                                        local k=o(H,G+2);
                                                        if k<128 then
                                                            a,R=(V-128)*16384+(T-128)+k*128,G+3;
                                                        else
                                                            local d=o(H,G+3);
                                                            a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,G+4;
                                                        end;
                                                    end;
                                                end;
                                                V,G=W*16843009,R+a;
                                                local T=G-a%4;
                                                for a=R,T-1,4 do
                                                    n(H,a,(C(K(H,a),V)));
                                                end;
                                                for V=T,G-1,1 do
                                                    z(H,V,(C(o(H,V),W)));
                                                end;
                                                Y[r]=162;
                                                u[r]=22;
                                            end;
                                        end;
                                    else
                                        if I>=15 then
                                            if I==16 then
                                                i+=1;
                                                L[i]=A[C(Y[r],(U(C(r,u[r]),127)))];
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<=J;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]%J;
                                        end;
                                    end;
                                else
                                    if I<20 then
                                        if I>=18 then
                                            if I~=19 then
                                                i+=1;
                                                L[i]=Y;
                                            else
                                                if L[i]then
                                                    i=i-1;
                                                else
                                                    r=C(Y[r],(U(C(77,S),127)));
                                                end;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]+J;
                                        end;
                                    else
                                        if I>=21 then
                                            if I~=22 then
                                                i+=1;
                                                L[i]=h;
                                            else
                                            end;
                                        else
                                            J,m=p[C(Y[r],(U(r,127)))],L[i];
                                            i-=1;
                                            J[6][J[5]]=m;
                                        end;
                                    end;
                                end;
                            else
                                if I>=5 then
                                    if I<8 then
                                        if I<6 then
                                            J=C(Y[r],(U(C(M,(U(P(M,29),7))),536870911)));
                                            local G,W,H=P(J,8),U(J,255),F[4];
                                            local V=C(H[G],102499434);
                                            H[G]=V;
                                            H,G=F[7],V+1;
                                            V=o(H,G);
                                            local a,R;
                                            if V<128 then
                                                a,R=V,G+1;
                                            else
                                                local T=o(H,G+1);
                                                if T<128 then
                                                    a,R=(V-128)*128+T,G+2;
                                                else
                                                    local k=o(H,G+2);
                                                    if k<128 then
                                                        a,R=(V-128)*16384+(T-128)+k*128,G+3;
                                                    else
                                                        local d=o(H,G+3);
                                                        a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,G+4;
                                                    end;
                                                end;
                                            end;
                                            V,G=W*16843009,R+a;
                                            local T=G-a%4;
                                            for a=R,T-1,4 do
                                                n(H,a,(C(K(H,a),V)));
                                            end;
                                            for V=T,G-1,1 do
                                                z(H,V,(C(o(H,V),W)));
                                            end;
                                            Y[r]=187;
                                            u[r]=22;
                                        else
                                            if I~=7 then
                                                L[i]=#L[i];
                                            else
                                                J=C(Y[r],(U(C(N,(U(P(N,29),7))),536870911)));
                                                local G,W,H=P(J,8),U(J,255),F[4];
                                                local V=C(H[G],102499434);
                                                H[G]=V;
                                                G,H=F[7],V+1;
                                                V=o(G,H);
                                                local a,R;
                                                if V<128 then
                                                    a,R=V,H+1;
                                                else
                                                    local T=o(G,H+1);
                                                    if T<128 then
                                                        a,R=(V-128)*128+T,H+2;
                                                    else
                                                        local k=o(G,H+2);
                                                        if k<128 then
                                                            a,R=(V-128)*16384+(T-128)+k*128,H+3;
                                                        else
                                                            local d=o(G,H+3);
                                                            a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,H+4;
                                                        end;
                                                    end;
                                                end;
                                                H,V=W*16843009,R+a;
                                                local T=V-a%4;
                                                for a=R,T-1,4 do
                                                    n(G,a,(C(K(G,a),H)));
                                                end;
                                                for H=T,V-1,1 do
                                                    z(G,H,(C(o(G,H),W)));
                                                end;
                                                Y[r]=75;
                                                u[r]=22;
                                            end;
                                        end;
                                    else
                                        if I<9 then
                                            N=L[i];
                                            i=i-1;
                                        else
                                            if I~=10 then
                                                r,i=if L[i]then C(Y[r],(U(C(113,S),127)))else r,i-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]/J;
                                            end;
                                        end;
                                    end;
                                else
                                    if I<2 then
                                        if I~=1 then
                                            J=Y[r];
                                            local G,W,H=P(J,8),U(J,255),F[4];
                                            local V=C(H[G],102499434);
                                            H[G]=V;
                                            H,G=F[7],V+1;
                                            V=o(H,G);
                                            local a,R;
                                            if V<128 then
                                                a,R=V,G+1;
                                            else
                                                local T=o(H,G+1);
                                                if T<128 then
                                                    a,R=(V-128)*128+T,G+2;
                                                else
                                                    local k=o(H,G+2);
                                                    if k<128 then
                                                        a,R=(V-128)*16384+(T-128)+k*128,G+3;
                                                    else
                                                        local d=o(H,G+3);
                                                        a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,G+4;
                                                    end;
                                                end;
                                            end;
                                            G,V=W*16843009,R+a;
                                            local T=V-a%4;
                                            for a=R,T-1,4 do
                                                n(H,a,(C(K(H,a),G)));
                                            end;
                                            for G=T,V-1,1 do
                                                z(H,G,(C(o(H,G),W)));
                                            end;
                                            Y[r]=55;
                                            u[r]=22;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=e(L[i],J);
                                        end;
                                    else
                                        if I>=3 then
                                            if I==4 then
                                                J=L[i];
                                                r,i=J,i-1;
                                            else
                                                if L[i]then
                                                 else
                                                    i-=1;
                                                    r=C(Y[r],(U(C(S,u[r],95),127)));
                                                end;
                                            end;
                                        else
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(N,(U(P(N,29),7))),536870911))),Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=22;
                                            r=r+2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if I<69 then
                            if I>=57 then
                                if I<63 then
                                    if I>=60 then
                                        if I<61 then
                                            i+=1;
                                            L[i]=M;
                                        else
                                            if I~=62 then
                                                J=L[i];
                                                r,i=J,i-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]*J;
                                            end;
                                        end;
                                    else
                                        if I<58 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i][J];
                                        else
                                            if I~=59 then
                                                M=L[i];
                                                i=i-1;
                                            else
                                                i+=1;
                                                L[i]=Z[D[r]];
                                            end;
                                        end;
                                    end;
                                else
                                    if I>=66 then
                                        if I>=67 then
                                            if I==68 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]^J;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]//J;
                                            end;
                                        else
                                            r,i=if L[i]then r else C(Y[r],(U(C(u[r],S,34),127))),i-1;
                                        end;
                                    else
                                        if I<64 then
                                            i+=1;
                                            L[i]=D[r];
                                        else
                                            if I==65 then
                                                i+=1;
                                                L[i]=F;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]>=J;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if I<51 then
                                    if I<48 then
                                        if I==47 then
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(M,(U(P(M,29),7))),536870911))),Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=22;
                                            r=r+2;
                                        else
                                            r=if L[i]then r else C(Y[r],127);
                                        end;
                                    else
                                        if I<49 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]==J;
                                        else
                                            if I==50 then
                                                J,m,f=L[i],L[i-1],L[i-2];
                                                i-=2;
                                                f[m]=J;
                                            else
                                                local G,W=L[i];
                                                local H=D[r];
                                                local V=H[-2];
                                                if V then
                                                    local a=#V/3;
                                                    if a>0 then
                                                        W={};
                                                        local R,T=v,X;
                                                        for k=1,a,1 do
                                                            local a=(k-1)*3;
                                                            local d,w=V[a+3],V[a+2];
                                                            if d==2 then
                                                                R=R or{};
                                                                local Ap=R[w];
                                                                if Ap then
                                                                 else
                                                                    Ap={[6]=L,[5]=w};
                                                                    R[w]=Ap;
                                                                end;
                                                                W[k]=Ap;
                                                            else
                                                                if d==3 then
                                                                    W[k]=L[w];
                                                                else
                                                                    if d==1 then
                                                                        W[k]=p[w];
                                                                    else
                                                                        if d==0 then
                                                                            T=T or{};
                                                                            local d=T[w];
                                                                            if d then
                                                                             else
                                                                                d={[5]=w,[6]=L,[4]=V[a+1]};
                                                                                T[w]=d;
                                                                            end;
                                                                            W[k]=d;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        v,X=R,T;
                                                    else
                                                    end;
                                                else
                                                end;
                                                V=H[-1];
                                                H[V]=W;
                                                local W=G(y(H,1,H[0]));
                                                H[V]=nil;
                                                L[i]=W;
                                            end;
                                        end;
                                    end;
                                else
                                    if I<54 then
                                        if I>=52 then
                                            if I==53 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]..J;
                                            else
                                                i+=1;
                                                L[i]=nil;
                                                r+=1;
                                                L[Y[r]]=L[i];
                                                i-=1;
                                                r+=1;
                                                i+=1;
                                                L[i]=nil;
                                                r+=1;
                                                L[Y[r]]=L[i];
                                                i=i-1;
                                            end;
                                        else
                                            J,m=C(Y[r],(U(C(S,u[r]),127))),L[i];
                                            i-=1;
                                            f,s=i-J,L[i];
                                            x=s.n;
                                            t=J-1+x;
                                            s.n=t;
                                            Q(s,1,x,J,s);
                                            Q(L,f+1,i-1,1,s);
                                            l,i=O(L[f](y(s,1,s.n))),f+m-1;
                                            Q(l,1,m,f,L);
                                        end;
                                    else
                                        if I>=55 then
                                            if I==56 then
                                                L[i-C(Y[r],(U(C(u[r],r),127)))]=L[i];
                                                i=i-1;
                                            else
                                                J=i-1;
                                                m=L[J];
                                                L[J]=L[i];
                                                L[i]=m;
                                            end;
                                        else
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I<81 then
                                if I>=75 then
                                    if I>=78 then
                                        if I<79 then
                                            i+=1;
                                            L[i]={};
                                        else
                                            if I~=80 then
                                                J,i=L[i],B+1;
                                                L[B+1]=J;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=U(L[i],J);
                                            end;
                                        end;
                                    else
                                        if I>=76 then
                                            if I==77 then
                                                J,m=Y[r],C(h,U(P(h,14),262143),(U(P(h,28),15)));
                                                f=J<16384 and 7 or(J<2097152 and 14 or 21);
                                                s,x=P(J,f),U(J,c(1,f)-1);
                                                Y[r]=C(x,126,(U(m,127)));
                                                u[r]=C(s,81,(U(P(m,7),127)));
                                                r=r-1;
                                            else
                                                if L[i]then
                                                    i-=1;
                                                    r=C(Y[r],(U(C(31,S,u[r]),127)));
                                                else
                                                end;
                                            end;
                                        else
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            J=L[i-Y[r]];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                else
                                    if I>=72 then
                                        if I>=73 then
                                            if I==74 then
                                                i+=1;
                                                L[i]=C(Y[r],42);
                                            else
                                                i+=1;
                                                L[i]=L;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<J;
                                        end;
                                    else
                                        if I>=70 then
                                            if I==71 then
                                                r=C(Y[r],10);
                                            else
                                                J,m,f=i-1,i-2,L[i];
                                                s,x=L[J],L[m];
                                                L[i]=s;
                                                L[J]=x;
                                                L[m]=f;
                                            end;
                                        else
                                            L[i]=_(L[i]);
                                        end;
                                    end;
                                end;
                            else
                                if I>=87 then
                                    if I<90 then
                                        if I<88 then
                                            J,m,f=L[i],L[i-1],L[i-2];
                                            i-=3;
                                            f[m]=J;
                                        else
                                            if I==89 then
                                                i+=1;
                                                L[i]=u;
                                            else
                                                J,m,f=i-1,i-2,L[i];
                                                s,x=L[J],L[m];
                                                L[i]=x;
                                                L[J]=f;
                                                L[m]=s;
                                            end;
                                        end;
                                    else
                                        if I>=91 then
                                            if I~=92 then
                                                J,m=Y[r],C(h,U(P(h,14),262143),(U(P(h,28),15)));
                                                f=J<2097152 and 7 or 14;
                                                s,x=P(J,f),U(J,c(1,f)-1);
                                                Y[r]=C(x,117,(U(m,127)));
                                                u[r]=C(s,85,(U(P(m,7),127)));
                                                r=r-1;
                                            else
                                                L[i]=not L[i];
                                            end;
                                        else
                                            i+=1;
                                            L[i]=nil;
                                        end;
                                    end;
                                else
                                    if I>=84 then
                                        if I<85 then
                                            J=L[i-C(Y[r],(U(C(u[r],S,r),127)))];
                                            i+=1;
                                            L[i]=J;
                                        else
                                            if I==86 then
                                                i=i-C(Y[r],(U(C(112,r,u[r]),127)));
                                            else
                                                J,m=L[i],L[i-1];
                                                L[i-1]=m[J];
                                                L[i]=m;
                                            end;
                                        end;
                                    else
                                        if I<82 then
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                        else
                                            if I==83 then
                                                J=p[C(Y[r],(U(C(S,68,u[r]),127)))];
                                                i+=1;
                                                L[i]=J[6][J[5]];
                                            else
                                                i+=1;
                                                L[i]=N;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    r=r+1;
                end;
            else
            end;
            if S==35 then
                while true do
                    local I=Y[r];
                    if I<43 then
                        if I<21 then
                            if I>=10 then
                                if I>=15 then
                                    if I>=18 then
                                        if I>=19 then
                                            if I==20 then
                                                J,m=C(u[r],(U(Y[r],127))),L[i];
                                                i-=1;
                                                f,s=i-J,L[i];
                                                x=s.n;
                                                t=J-1+x;
                                                s.n=t;
                                                Q(s,1,x,J,s);
                                                Q(L,f+1,i-1,1,s);
                                                l,i=O(L[f](y(s,1,s.n))),f+m-1;
                                                Q(l,1,m,f,L);
                                            else
                                                local G,W=L[i];
                                                repeat
                                                    local H=G%4294967296;
                                                    if H~=H then
                                                        W=0;
                                                        break;
                                                    end;
                                                    W=H-H%1;
                                                until true;
                                                L[i]=W;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=C(L[i],J);
                                        end;
                                    else
                                        if I<16 then
                                            J,m,f=L[i],L[i-1],L[i-2];
                                            i-=2;
                                            f[m]=J;
                                        else
                                            if I~=17 then
                                                J,m,f=u[r]+1,C(u[r+1],(U(C(N,(U(P(N,29),7))),536870911))),u[r+2];
                                                for G=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    u[J]=C(u[J],(U(P(m,0),127)));
                                                    Y[J]=C(Y[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                Y[r]=35;
                                                r=r+2;
                                            else
                                                J=C(u[r],(U(C(N,(U(P(N,29),7))),536870911)));
                                                local G,W,H=P(J,8),U(J,255),F[4];
                                                local V=C(H[G],102499434);
                                                H[G]=V;
                                                G,H=F[7],V+1;
                                                V=o(G,H);
                                                local a,R;
                                                if V<128 then
                                                    a,R=V,H+1;
                                                else
                                                    local T=o(G,H+1);
                                                    if T<128 then
                                                        a,R=(V-128)*128+T,H+2;
                                                    else
                                                        local k=o(G,H+2);
                                                        if k<128 then
                                                            a,R=(V-128)*16384+(T-128)+k*128,H+3;
                                                        else
                                                            local d=o(G,H+3);
                                                            a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,H+4;
                                                        end;
                                                    end;
                                                end;
                                                H,V=W*16843009,R+a;
                                                local T=V-a%4;
                                                for a=R,T-1,4 do
                                                    n(G,a,(C(K(G,a),H)));
                                                end;
                                                for H=T,V-1,1 do
                                                    z(G,H,(C(o(G,H),W)));
                                                end;
                                                u[r]=59;
                                                Y[r]=35;
                                            end;
                                        end;
                                    end;
                                else
                                    if I>=12 then
                                        if I<13 then
                                            J,m,f=L[i],L[i-1],L[i-2];
                                            i-=3;
                                            f[m]=J;
                                        else
                                            if I~=14 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]==J;
                                            else
                                                J,m,f=u[r]+1,C(u[r+1],(U(C(M,(U(P(M,29),7))),536870911))),u[r+2];
                                                for G=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    u[J]=C(u[J],(U(P(m,0),127)));
                                                    Y[J]=C(Y[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                Y[r]=35;
                                                r=r+2;
                                            end;
                                        end;
                                    else
                                        if I==11 then
                                            i+=1;
                                            L[i]=u;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=e(L[i],J);
                                        end;
                                    end;
                                end;
                            else
                                if I>=5 then
                                    if I>=7 then
                                        if I>=8 then
                                            if I==9 then
                                                J=L[i];
                                                i-=1;
                                                for G=C(u[r],(U(C(Y[r],122),127))),C(u[r],(U(C(Y[r],122),127)))+J-1,1 do
                                                    L[G]=nil;
                                                end;
                                            else
                                                if L[i]then
                                                    i-=1;
                                                    r=C(u[r],(U(C(26,S),127)));
                                                else
                                                end;
                                            end;
                                        else
                                            J,m=C(u[r],(U(r,127))),L[i];
                                            i-=1;
                                            f=L[i-m];
                                            Q(L,i-m+1,i,J+1,f);
                                            i=i-m;
                                        end;
                                    else
                                        if I~=6 then
                                            J,m=u[r],C(h,U(P(h,14),262143),(U(P(h,28),15)));
                                            f=J<16384 and 7 or(J<2097152 and 14 or 21);
                                            s,x=P(J,f),U(J,c(1,f)-1);
                                            Y[r]=C(s,122,(U(P(m,7),127)));
                                            u[r]=C(x,98,(U(m,127)));
                                            r=r-1;
                                        else
                                            r,i=if L[i]then C(u[r],(U(C(Y[r],78),127)))else r,i-1;
                                        end;
                                    end;
                                else
                                    if I<2 then
                                        if I~=1 then
                                            L[i-1]=L[C(u[r],(U(C(60,S,r),127)))+L[i]];
                                            i-=1;
                                        else
                                            L[i-C(u[r],(U(C(S,r,96),127)))]=L[i];
                                            i-=1;
                                        end;
                                    else
                                        if I<3 then
                                            local G;
                                            local W,H=L[i],j[r];
                                            local V=H[-2];
                                            if V then
                                                local a=#V/3;
                                                if a>0 then
                                                    G={};
                                                    local R,T=v,X;
                                                    for k=1,a,1 do
                                                        local a=(k-1)*3;
                                                        local d,w=V[a+3],V[a+2];
                                                        if d==2 then
                                                            R=R or{};
                                                            local Ap=R[w];
                                                            if Ap then
                                                             else
                                                                Ap={[6]=L,[5]=w};
                                                                R[w]=Ap;
                                                            end;
                                                            G[k]=Ap;
                                                        else
                                                            if d==3 then
                                                                G[k]=L[w];
                                                            else
                                                                if d==1 then
                                                                    G[k]=p[w];
                                                                else
                                                                    if d==0 then
                                                                        T=T or{};
                                                                        local d=T[w];
                                                                        if d then
                                                                         else
                                                                            d={[5]=w,[6]=L,[4]=V[a+1]};
                                                                            T[w]=d;
                                                                        end;
                                                                        G[k]=d;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    v,X=R,T;
                                                else
                                                end;
                                            else
                                            end;
                                            V=H[-1];
                                            H[V]=G;
                                            local G=W(y(H,1,H[0]));
                                            H[V]=nil;
                                            L[i]=G;
                                        else
                                            if I==4 then
                                                S=L[i];
                                                i-=1;
                                                r=C(u[r],(U(C(Y[r],23),127)))+1;
                                                break;
                                            else
                                                r=if L[i]then r else C(u[r],(U(C(12,S),127)));
                                                i-=1;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I>=32 then
                                if I>=37 then
                                    if I<40 then
                                        if I<38 then
                                            J,i=L[i],B+1;
                                            L[B+1]=J;
                                        else
                                            if I~=39 then
                                                i-=1;
                                            else
                                                i+=1;
                                                L[i]=M;
                                            end;
                                        end;
                                    else
                                        if I<41 then
                                            J=u[r];
                                            local G,W,H=P(J,8),U(J,255),F[4];
                                            local V=C(H[G],102499434);
                                            H[G]=V;
                                            H,G=F[7],V+1;
                                            V=o(H,G);
                                            local a,R;
                                            if V<128 then
                                                a,R=V,G+1;
                                            else
                                                local T=o(H,G+1);
                                                if T<128 then
                                                    a,R=(V-128)*128+T,G+2;
                                                else
                                                    local k=o(H,G+2);
                                                    if k<128 then
                                                        a,R=(V-128)*16384+(T-128)+k*128,G+3;
                                                    else
                                                        local d=o(H,G+3);
                                                        a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,G+4;
                                                    end;
                                                end;
                                            end;
                                            V,G=W*16843009,R+a;
                                            local T=G-a%4;
                                            for a=R,T-1,4 do
                                                n(H,a,(C(K(H,a),V)));
                                            end;
                                            for V=T,G-1,1 do
                                                z(H,V,(C(o(H,V),W)));
                                            end;
                                            u[r]=66;
                                            Y[r]=35;
                                        else
                                            if I~=42 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<J;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]..J;
                                            end;
                                        end;
                                    end;
                                else
                                    if I>=34 then
                                        local G,W=J,m;
                                        if I<35 then
                                            i+=1;
                                            L[i]=A[C(u[r],(U(C(S,47),127)))];
                                        else
                                            if not(I~=36)then
                                                if v then
                                                    for H in g,v,nil do
                                                        local V=v[H];
                                                        if V then
                                                            V[6]=V;
                                                            V[4]=L[H];
                                                            V[5]=4;
                                                            v[H]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if X then
                                                    for H,V in g,X,nil do
                                                        local a=V[4];
                                                        if X then
                                                            V=X[H];
                                                            if V then
                                                                local R=b(a);
                                                                Q(L,H,H+a-1,1,R);
                                                                V[6]=R;
                                                                V[5]=1;
                                                                X[H]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                J=C(u[r],(U(S,127)));
                                                if J==0 then
                                                    return;
                                                end;
                                                return y(L,i-J+1,i);
                                            end;
                                        end;
                                        J,m=G,W;
                                    else
                                        if I~=33 then
                                            J=i-1;
                                            m=L[J];
                                            L[J]=L[i];
                                            L[i]=m;
                                        else
                                            i+=1;
                                            L[i]=nil;
                                        end;
                                    end;
                                end;
                            else
                                if I<26 then
                                    if I>=23 then
                                        if I>=24 then
                                            if I==25 then
                                                J=L[i-C(u[r],(U(Y[r],127)))];
                                                i+=1;
                                                L[i]=J;
                                            else
                                                i+=1;
                                                L[i]=Y;
                                            end;
                                        else
                                            L[i]=not L[i];
                                        end;
                                    else
                                        if I~=22 then
                                            J=C(u[r],(U(C(S,24,r),127)));
                                            m=i-J+1;
                                            Q(L,m,i,B+1,L);
                                            i=B+J;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=U(L[i],J);
                                        end;
                                    end;
                                else
                                    if I>=29 then
                                        if I>=30 then
                                            if I~=31 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]+J;
                                            else
                                                J,m=C(u[r],(U(r,127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                                Q(s,1,m,f,L);
                                            end;
                                        else
                                            J,m,f=u[r]+1,u[r+1],u[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                u[J]=C(u[J],(U(P(m,0),127)));
                                                Y[J]=C(Y[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            Y[r]=35;
                                            r=r+2;
                                        end;
                                    else
                                        if I<27 then
                                            L[C(u[r],(U(C(70,r,S),127)))]=L[i];
                                            i=i-1;
                                        else
                                            if I~=28 then
                                                J=p[C(u[r],(U(C(S,r),127)))];
                                                i+=1;
                                                L[i]=J[6][J[5]];
                                            else
                                                J,m,f=u[r]+1,C(u[r+1],(U(C(h,(U(P(h,29),7))),536870911))),u[r+2];
                                                for G=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    u[J]=C(u[J],(U(P(m,0),127)));
                                                    Y[J]=C(Y[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                Y[r]=35;
                                                r=r+2;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if I>=65 then
                            if I>=76 then
                                if I<81 then
                                    if I<78 then
                                        if I==77 then
                                            i+=1;
                                            L[i]=p[C(u[r],(U(S,127)))];
                                        else
                                            i+=1;
                                            L[i]=L[C(u[r],(U(Y[r],127)))];
                                        end;
                                    else
                                        if I<79 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]>=J;
                                        else
                                            if I==80 then
                                                i+=1;
                                                L[i]=j[r];
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]//J;
                                            end;
                                        end;
                                    end;
                                else
                                    if I>=84 then
                                        if I>=85 then
                                            if I~=86 then
                                                J,m=C(u[r],(U(Y[r],127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                L[f]=O(L[f](y(L,f+1,i)));
                                                i=f;
                                            else
                                                h=L[i];
                                                i=i-1;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=F;
                                        end;
                                    else
                                        if I<82 then
                                            i+=1;
                                            L[i]=u[r];
                                        else
                                            if I==83 then
                                                J=L[i];
                                                i-=1;
                                                local G,W=U(L[i],4294967295),U(J,4294967295);
                                                local H,V,a,R=U(G,65535),P(G,16),U(W,65535),P(W,16);
                                                W=U(H*a+c(U(H*R+V*a,65535),16),4294967295);
                                                G=nil;
                                                repeat
                                                    H=W%4294967296;
                                                    if H~=H then
                                                        G=0;
                                                        break;
                                                    end;
                                                    G=H-H%1;
                                                until true;
                                                L[i]=G;
                                            else
                                                M=L[i];
                                                i=i-1;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if I<70 then
                                    if I>=67 then
                                        if I>=68 then
                                            if I==69 then
                                                r=C(u[r],(U(S,127)));
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]/J;
                                            end;
                                        else
                                            N=L[i];
                                            i=i-1;
                                        end;
                                    else
                                        if I~=66 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]-J;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i][J];
                                        end;
                                    end;
                                else
                                    if I>=73 then
                                        if I>=74 then
                                            if I==75 then
                                                L[i]=_(L[i]);
                                            else
                                                J,m=C(h,U(P(h,14),262143),(U(P(h,28),15))),u[r];
                                                f=m<2097152 and 7 or 14;
                                                s,x=P(m,f),U(m,c(1,f)-1);
                                                Y[r]=C(s,75,(U(P(J,7),127)));
                                                u[r]=C(x,50,(U(J,127)));
                                                r=r-1;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]*J;
                                        end;
                                    else
                                        if I>=71 then
                                            if I==72 then
                                                J,m=L[i],L[i-1];
                                                L[i-1]=m[J];
                                                L[i]=m;
                                            else
                                                J,m,f,s,x=L[i-4],L[i-3],L[i-2],L[i-1],L[i];
                                                local G,W=J();
                                                if G then
                                                    L[i-2]=f;
                                                    if x~=0 then
                                                        for H=1,s,1 do
                                                            L[x+H-1]=W[H];
                                                        end;
                                                    else
                                                        Q(W,1,s,i+1,L);
                                                        i+=s;
                                                    end;
                                                    r=C(u[r],(U(Y[r],127)));
                                                else
                                                    i=i-5;
                                                end;
                                                t,l=G,W;
                                            end;
                                        else
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I>=54 then
                                if I<59 then
                                    if I<56 then
                                        if I~=55 then
                                            i-=C(u[r],(U(r,127)));
                                        else
                                            L[C(u[r],(U(C(S,r),127)))+L[i-1]]=L[i];
                                            i-=2;
                                        end;
                                    else
                                        if I<57 then
                                            if L[i]then
                                                i=i-1;
                                            else
                                                r=C(u[r],(U(C(123,S),127)));
                                            end;
                                        else
                                            if I~=58 then
                                                J=C(u[r],(U(C(h,(U(P(h,29),7))),536870911)));
                                                local G,W,H=P(J,8),U(J,255),F[4];
                                                local V=C(H[G],102499434);
                                                H[G]=V;
                                                G,H=F[7],V+1;
                                                V=o(G,H);
                                                local a,R;
                                                if V<128 then
                                                    a,R=V,H+1;
                                                else
                                                    local T=o(G,H+1);
                                                    if T<128 then
                                                        a,R=(V-128)*128+T,H+2;
                                                    else
                                                        local k=o(G,H+2);
                                                        if k<128 then
                                                            a,R=(V-128)*16384+(T-128)+k*128,H+3;
                                                        else
                                                            local d=o(G,H+3);
                                                            a,R=(V-128)*128+(T-128)*2097152+(k-128)*16384+d%128+(d-d%128)*2097152,H+4;
                                                        end;
                                                    end;
                                                end;
                                                H,V=W*16843009,R+a;
                                                local T=V-a%4;
                                                for a=R,T-1,4 do
                                                    n(G,a,(C(K(G,a),H)));
                                                end;
                                                for H=T,V-1,1 do
                                                    z(G,H,(C(o(G,H),W)));
                                                end;
                                                u[r]=110;
                                                Y[r]=35;
                                            else
                                                J=i-C(u[r],(U(Y[r],127)));
                                                m=L[J];
                                                L[J]=L[i];
                                                L[i]=m;
                                            end;
                                        end;
                                    end;
                                else
                                    if I<62 then
                                        if I>=60 then
                                            if I==61 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]%J;
                                            else
                                                J,m,f,s,x=L[i],L[i-1],L[i-2],L[i-3],q(E);
                                                x(A,s,f,m);
                                                m,f=nil,nil;
                                                local G=x;
                                                x=i-3;
                                                L[x]=G;
                                                L[x+1]=f;
                                                L[x+2]=m;
                                                L[x+3]=J;
                                                L[x+4]=C(u[r],98);
                                                i,s=x+4,G;
                                            end;
                                        else
                                            J,m=p[C(u[r],(U(S,127)))],L[i];
                                            i-=1;
                                            J[6][J[5]]=m;
                                        end;
                                    else
                                        if I>=63 then
                                            if I~=64 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]~=J;
                                            else
                                                i+=1;
                                                L[i]=h;
                                            end;
                                        else
                                            J=L[i-u[r]];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            J=L[i-u[r]];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                end;
                            else
                                if I<48 then
                                    if I>=45 then
                                        if I>=46 then
                                            if I~=47 then
                                                if L[i]then
                                                 else
                                                    i-=1;
                                                    r=C(u[r],(U(C(Y[r],S),127)));
                                                end;
                                            else
                                                i+=1;
                                                L[i]={};
                                            end;
                                        else
                                            L[i]=#L[i];
                                        end;
                                    else
                                        if I~=44 then
                                            i+=1;
                                            L[i]=Z[j[r]];
                                        else
                                            r=if L[i]then C(u[r],(U(C(88,S,Y[r]),127)))else r;
                                        end;
                                    end;
                                else
                                    if I>=51 then
                                        if I>=52 then
                                            if I~=53 then
                                                i+=1;
                                                L[i]=N;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<=J;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=C(u[r],(U(C(S,125,Y[r]),127)));
                                        end;
                                    else
                                        if I>=49 then
                                            if I~=50 then
                                                J=L[i];
                                                r,i=J,i-1;
                                            else
                                                J=L[i];
                                                r,i=J,i-1;
                                            end;
                                        else
                                            for I=1,C(u[r],(U(C(82,Y[r],r),127))),1 do
                                                L[i+I]=nil;
                                            end;
                                            i=i+C(u[r],(U(C(82,Y[r],r),127)));
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    r=r+1;
                end;
            else
            end;
            if S==247 then
                while true do
                    local I=u[r];
                    if I<42 then
                        if I>=21 then
                            if I>=31 then
                                if I<36 then
                                    if I<33 then
                                        if I==32 then
                                            J=C(Y[r],(U(C(h,(U(P(h,29),7))),536870911)));
                                            local G,j,W=P(J,8),U(J,255),F[4];
                                            local H=C(W[G],102499434);
                                            W[G]=H;
                                            G,W=F[7],H+1;
                                            H=o(G,W);
                                            local V,a;
                                            if H<128 then
                                                V,a=H,W+1;
                                            else
                                                local R=o(G,W+1);
                                                if R<128 then
                                                    V,a=(H-128)*128+R,W+2;
                                                else
                                                    local T=o(G,W+2);
                                                    if T<128 then
                                                        V,a=(H-128)*16384+(R-128)+T*128,W+3;
                                                    else
                                                        local q=o(G,W+3);
                                                        V,a=(H-128)*128+(R-128)*2097152+(T-128)*16384+q%128+(q-q%128)*2097152,W+4;
                                                    end;
                                                end;
                                            end;
                                            H,W=j*16843009,a+V;
                                            local R=W-V%4;
                                            for V=a,R-1,4 do
                                                n(G,V,(C(K(G,V),H)));
                                            end;
                                            for H=R,W-1,1 do
                                                z(G,H,(C(o(G,H),j)));
                                            end;
                                            Y[r]=121;
                                            u[r]=43;
                                        else
                                            J,m=C(M,U(P(M,14),262143),(U(P(M,28),15))),Y[r];
                                            f=m<16384 and 7 or(m<2097152 and 14 or 21);
                                            s,x=P(m,f),U(m,c(1,f)-1);
                                            u[r]=C(s,113,(U(P(J,7),127)));
                                            Y[r]=C(x,118,(U(J,127)));
                                            r=r-1;
                                        end;
                                    else
                                        if I>=34 then
                                            if I~=35 then
                                                J,m=C(Y[r],70),L[i];
                                                i-=1;
                                                f=i-J;
                                                L[f]=O(L[f](y(L,f+1,i)));
                                                i=f;
                                            else
                                                if L[i]then
                                                 else
                                                    i-=1;
                                                    r=C(Y[r],(U(S,127)));
                                                end;
                                            end;
                                        else
                                            J=L[i-C(Y[r],(U(C(87,u[r],r),127)))];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    end;
                                else
                                    if I>=39 then
                                        if I>=40 then
                                            if I~=41 then
                                                for G=1,C(Y[r],(U(C(S,u[r]),127))),1 do
                                                    L[i+G]=nil;
                                                end;
                                                i+=C(Y[r],(U(C(S,u[r]),127)));
                                            else
                                                i-=C(Y[r],(U(r,127)));
                                            end;
                                        else
                                            i+=1;
                                            L[i]={};
                                        end;
                                    else
                                        if I>=37 then
                                            if I==38 then
                                                L[C(Y[r],58)]=L[i];
                                                i=i-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]+J;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]//J;
                                        end;
                                    end;
                                end;
                            else
                                if I<26 then
                                    if I>=23 then
                                        if I>=24 then
                                            if I==25 then
                                                J,m=C(Y[r],(U(C(S,u[r]),127))),L[i];
                                                i-=1;
                                                f=L[i-m];
                                                Q(L,i-m+1,i,J+1,f);
                                                i=i-m;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]~=J;
                                            end;
                                        else
                                            J,m=p[C(Y[r],(U(C(r,S),127)))],L[i];
                                            i-=1;
                                            J[6][J[5]]=m;
                                        end;
                                    else
                                        if I==22 then
                                            i+=1;
                                            L[i]=M;
                                        else
                                            J,m=Y[r],C(M,U(P(M,14),262143),(U(P(M,28),15)));
                                            f=J<2097152 and 7 or 14;
                                            s,x=U(J,c(1,f)-1),P(J,f);
                                            Y[r]=C(s,120,(U(m,127)));
                                            u[r]=C(x,108,(U(P(m,7),127)));
                                            r=r-1;
                                        end;
                                    end;
                                else
                                    if I<28 then
                                        local G=m;
                                        if I==27 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<=J;
                                        else
                                            if v then
                                                for j in g,v,nil do
                                                    local W=v[j];
                                                    if W then
                                                        W[6]=W;
                                                        W[4]=L[j];
                                                        W[5]=4;
                                                        v[j]=nil;
                                                    end;
                                                end;
                                            end;
                                            if X then
                                                for j,W in g,X,nil do
                                                    local H=W[4];
                                                    if X then
                                                        W=X[j];
                                                        if W then
                                                            local V=b(H);
                                                            Q(L,j,j+H-1,1,V);
                                                            W[6]=V;
                                                            W[5]=1;
                                                            X[j]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            J=C(Y[r],(U(C(u[r],S),127)));
                                            if J==0 then
                                                return;
                                            end;
                                            return y(L,i-J+1,i);
                                        end;
                                        m=G;
                                    else
                                        if I<29 then
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(M,(U(P(M,29),7))),536870911))),Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=43;
                                            r=r+2;
                                        else
                                            if I~=30 then
                                                r,i=if L[i]then r else C(Y[r],(U(C(28,u[r],S),127))),i-1;
                                            else
                                                L[i]=_(L[i]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I>=10 then
                                if I<15 then
                                    if I<12 then
                                        if I~=11 then
                                            J=i-C(Y[r],(U(C(S,r,u[r]),127)));
                                            m=L[J];
                                            L[J]=L[i];
                                            L[i]=m;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]-J;
                                        end;
                                    else
                                        if I<13 then
                                            i+=1;
                                            L[i]=L[C(Y[r],(U(S,127)))];
                                        else
                                            if I==14 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=P(L[i],J);
                                            else
                                                L[i-C(Y[r],97)]=L[i];
                                                i=i-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if I>=18 then
                                        if I>=19 then
                                            if I~=20 then
                                                r,i=if L[i]then C(Y[r],(U(C(7,u[r],S),127)))else r,i-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]>=J;
                                            end;
                                        else
                                            J=C(Y[r],(U(C(u[r],S,r),127)));
                                            m=i-J+1;
                                            Q(L,m,i,B+1,L);
                                            i=B+J;
                                        end;
                                    else
                                        if I<16 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]>J;
                                        else
                                            if I==17 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=e(L[i],J);
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=c(L[i],J);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if I>=5 then
                                    if I<7 then
                                        if I==6 then
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                        else
                                            if L[i]then
                                                i=i-1;
                                            else
                                                r=C(Y[r],(U(C(S,127),127)));
                                            end;
                                        end;
                                    else
                                        if I>=8 then
                                            if I==9 then
                                                i+=1;
                                                L[i]=Y;
                                            else
                                                local G;
                                                local j,W=L[i],D[r];
                                                local H=W[-2];
                                                if H then
                                                    local V=#H/3;
                                                    if V>0 then
                                                        G={};
                                                        local a,R=v,X;
                                                        for T=1,V,1 do
                                                            local V=(T-1)*3;
                                                            local _,q=H[V+3],H[V+2];
                                                            if _==2 then
                                                                a=a or{};
                                                                local E=a[q];
                                                                if E then
                                                                 else
                                                                    E={[6]=L,[5]=q};
                                                                    a[q]=E;
                                                                end;
                                                                G[T]=E;
                                                            else
                                                                if _==3 then
                                                                    G[T]=L[q];
                                                                else
                                                                    if _==1 then
                                                                        G[T]=p[q];
                                                                    else
                                                                        if _==0 then
                                                                            R=R or{};
                                                                            local _=R[q];
                                                                            if _ then
                                                                             else
                                                                                _={[5]=q,[6]=L,[4]=H[V+1]};
                                                                                R[q]=_;
                                                                            end;
                                                                            G[T]=_;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        v,X=a,R;
                                                    else
                                                    end;
                                                else
                                                end;
                                                H=W[-1];
                                                W[H]=G;
                                                local G=j(y(W,1,W[0]));
                                                W[H]=nil;
                                                L[i]=G;
                                            end;
                                        else
                                            J,m,f=Y[r]+1,Y[r+1],Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=43;
                                            r=r+2;
                                        end;
                                    end;
                                else
                                    if I>=2 then
                                        if I<3 then
                                            h,i=L[i],i-1;
                                        else
                                            if I==4 then
                                                i+=1;
                                                L[i]=Y[r];
                                            else
                                                M,i=L[i],i-1;
                                            end;
                                        end;
                                    else
                                        if I~=1 then
                                            L[i]=#L[i];
                                        else
                                            i+=1;
                                            L[i]=Z[D[r]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if I>=63 then
                            if I<73 then
                                if I>=68 then
                                    if I<70 then
                                        if I==69 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]*J;
                                        else
                                            i=i-1;
                                        end;
                                    else
                                        if I>=71 then
                                            if I~=72 then
                                                J=C(Y[r],(U(C(M,(U(P(M,29),7))),536870911)));
                                                local G,j,W=P(J,8),U(J,255),F[4];
                                                local H=C(W[G],102499434);
                                                W[G]=H;
                                                G,W=F[7],H+1;
                                                H=o(G,W);
                                                local V,a;
                                                if H<128 then
                                                    V,a=H,W+1;
                                                else
                                                    local R=o(G,W+1);
                                                    if R<128 then
                                                        V,a=(H-128)*128+R,W+2;
                                                    else
                                                        local T=o(G,W+2);
                                                        if T<128 then
                                                            V,a=(H-128)*16384+(R-128)+T*128,W+3;
                                                        else
                                                            local _=o(G,W+3);
                                                            V,a=(H-128)*128+(R-128)*2097152+(T-128)*16384+_%128+(_-_%128)*2097152,W+4;
                                                        end;
                                                    end;
                                                end;
                                                H,W=j*16843009,a+V;
                                                local R=W-V%4;
                                                for V=a,R-1,4 do
                                                    n(G,V,(C(K(G,V),H)));
                                                end;
                                                for H=R,W-1,1 do
                                                    z(G,H,(C(o(G,H),j)));
                                                end;
                                                Y[r]=130;
                                                u[r]=43;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<J;
                                            end;
                                        else
                                            J=C(Y[r],(U(C(N,(U(P(N,29),7))),536870911)));
                                            local G,j,W=P(J,8),U(J,255),F[4];
                                            local H=C(W[G],102499434);
                                            W[G]=H;
                                            W,G=F[7],H+1;
                                            H=o(W,G);
                                            local V,a;
                                            if H<128 then
                                                V,a=H,G+1;
                                            else
                                                local R=o(W,G+1);
                                                if R<128 then
                                                    V,a=(H-128)*128+R,G+2;
                                                else
                                                    local T=o(W,G+2);
                                                    if T<128 then
                                                        V,a=(H-128)*16384+(R-128)+T*128,G+3;
                                                    else
                                                        local _=o(W,G+3);
                                                        V,a=(H-128)*128+(R-128)*2097152+(T-128)*16384+_%128+(_-_%128)*2097152,G+4;
                                                    end;
                                                end;
                                            end;
                                            H,G=j*16843009,a+V;
                                            local R=G-V%4;
                                            for V=a,R-1,4 do
                                                n(W,V,(C(K(W,V),H)));
                                            end;
                                            for H=R,G-1,1 do
                                                z(W,H,(C(o(W,H),j)));
                                            end;
                                            Y[r]=89;
                                            u[r]=43;
                                        end;
                                    end;
                                else
                                    if I<65 then
                                        if I~=64 then
                                            J=L[i];
                                            r,i=J,i-1;
                                        else
                                            i+=1;
                                            L[i]=nil;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i-=1;
                                            r+=1;
                                            i+=1;
                                            L[i]=nil;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i=i-1;
                                        end;
                                    else
                                        if I>=66 then
                                            if I~=67 then
                                                J=Y[r];
                                                local G,j,W=P(J,8),U(J,255),F[4];
                                                local H=C(W[G],102499434);
                                                W[G]=H;
                                                G,W=F[7],H+1;
                                                H=o(G,W);
                                                local V,a;
                                                if H<128 then
                                                    V,a=H,W+1;
                                                else
                                                    local R=o(G,W+1);
                                                    if R<128 then
                                                        V,a=(H-128)*128+R,W+2;
                                                    else
                                                        local T=o(G,W+2);
                                                        if T<128 then
                                                            V,a=(H-128)*16384+(R-128)+T*128,W+3;
                                                        else
                                                            local _=o(G,W+3);
                                                            V,a=(H-128)*128+(R-128)*2097152+(T-128)*16384+_%128+(_-_%128)*2097152,W+4;
                                                        end;
                                                    end;
                                                end;
                                                W,H=j*16843009,a+V;
                                                local R=H-V%4;
                                                for V=a,R-1,4 do
                                                    n(G,V,(C(K(G,V),W)));
                                                end;
                                                for W=R,H-1,1 do
                                                    z(G,W,(C(o(G,W),j)));
                                                end;
                                                Y[r]=170;
                                                u[r]=43;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]..J;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]==J;
                                        end;
                                    end;
                                end;
                            else
                                if I<78 then
                                    if I<75 then
                                        if I~=74 then
                                            i+=1;
                                            L[i]=u;
                                        else
                                            J=p[C(Y[r],(U(r,127)))];
                                            i+=1;
                                            L[i]=J[6][J[5]];
                                        end;
                                    else
                                        if I<76 then
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(h,(U(P(h,29),7))),536870911))),Y[r+2];
                                            for G=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=43;
                                            r=r+2;
                                        else
                                            if I==77 then
                                                r=C(Y[r],(U(C(u[r],64,S),127)));
                                            else
                                                J,m,f=L[i],L[i-1],L[i-2];
                                                i-=3;
                                                f[m]=J;
                                            end;
                                        end;
                                    end;
                                else
                                    if I<81 then
                                        if I<79 then
                                            i+=1;
                                            L[i]=N;
                                        else
                                            if I==80 then
                                                N=L[i];
                                                i=i-1;
                                            else
                                                J=L[i];
                                                i-=1;
                                                local G,j=U(L[i],4294967295),U(J,4294967295);
                                                local W,H,V,a=U(G,65535),P(G,16),U(j,65535),P(j,16);
                                                G=U(W*V+c(U(W*a+H*V,65535),16),4294967295);
                                                H=nil;
                                                repeat
                                                    a=G%4294967296;
                                                    if a~=a then
                                                        H=0;
                                                        break;
                                                    end;
                                                    H=a-a%1;
                                                until true;
                                                L[i]=H;
                                            end;
                                        end;
                                    else
                                        if I>=82 then
                                            if I~=83 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i][J];
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=C(L[i],J);
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=U(L[i],J);
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if I>=52 then
                                if I<57 then
                                    if I>=54 then
                                        if I>=55 then
                                            if I==56 then
                                                J,m=C(Y[r],(U(C(82,r),127))),L[i];
                                                i-=1;
                                                f,s=i-J,L[i];
                                                x=s.n;
                                                t=J-1+x;
                                                s.n=t;
                                                Q(s,1,x,J,s);
                                                Q(L,f+1,i-1,1,s);
                                                l,i=O(L[f](y(s,1,s.n))),f+m-1;
                                                Q(l,1,m,f,L);
                                            else
                                                i+=1;
                                                L[i]=F;
                                            end;
                                        else
                                            local G,j=L[i];
                                            repeat
                                                local l=G%4294967296;
                                                if l~=l then
                                                    j=0;
                                                    break;
                                                end;
                                                j=l-l%1;
                                            until true;
                                            L[i]=j;
                                        end;
                                    else
                                        if I~=53 then
                                            i+=1;
                                            L[i]=D[r];
                                        else
                                            J=L[i];
                                            r,i=J,i-1;
                                        end;
                                    end;
                                else
                                    if I>=60 then
                                        if I<61 then
                                            J,i=L[i],B+1;
                                            L[B+1]=J;
                                        else
                                            if I~=62 then
                                                J,m=L[i],L[i-1];
                                                L[i-1]=m[J];
                                                L[i]=m;
                                            else
                                                i+=1;
                                                L[i]=h;
                                            end;
                                        end;
                                    else
                                        if I>=58 then
                                            if I~=59 then
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(N,(U(P(N,29),7))),536870911))),Y[r+2];
                                                for G=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=43;
                                                r=r+2;
                                            else
                                                J,m=C(Y[r],(U(C(103,u[r],S),127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                                Q(s,1,m,f,L);
                                            end;
                                        else
                                            i+=1;
                                            L[i]=C(Y[r],(U(C(S,r),127)));
                                        end;
                                    end;
                                end;
                            else
                                if I<47 then
                                    if I>=44 then
                                        if I<45 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]/J;
                                        else
                                            if I==46 then
                                                i+=1;
                                                L[i]=nil;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]%J;
                                            end;
                                        end;
                                    else
                                        if I==43 then
                                         else
                                            if L[i]then
                                                i-=1;
                                                r=C(Y[r],(U(C(114,S,u[r]),127)));
                                            else
                                            end;
                                        end;
                                    end;
                                else
                                    local G=r;
                                    if I<49 then
                                        if I==48 then
                                            i+=1;
                                            L[i]=p[C(Y[G],(U(C(u[G],95,G),127)))];
                                        else
                                            i+=1;
                                            L[i]=A[C(Y[G],(U(C(G,u[G],53),127)))];
                                        end;
                                    else
                                        local A=i;
                                        if I<50 then
                                            L[A]=not L[A];
                                        else
                                            if I==51 then
                                                S,i=L[A],A-1;
                                                r=C(Y[G],(U(C(109,u[G]),127)))+1;
                                                break;
                                            else
                                                J=A-1;
                                                m=L[J];
                                                L[J]=L[A];
                                                L[A]=m;
                                            end;
                                        end;
                                        i=A;
                                    end;
                                    r=G;
                                end;
                            end;
                        end;
                    end;
                    r=r+1;
                end;
            else
            end;
            if S==195 then
                while true do
                    local A=u[r];
                    if A<40 then
                        if A<20 then
                            if A<10 then
                                if A<5 then
                                    if A<2 then
                                        if A~=1 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=e(L[i],J);
                                        else
                                            i=i-C(Y[r],(U(C(113,S),127)));
                                        end;
                                    else
                                        if A<3 then
                                            J=Y[r];
                                            local I,G,j=P(J,8),U(J,255),F[4];
                                            local l=C(j[I],102499434);
                                            j[I]=l;
                                            I,j=F[7],l+1;
                                            l=o(I,j);
                                            local t,W;
                                            if l<128 then
                                                t,W=l,j+1;
                                            else
                                                local H=o(I,j+1);
                                                if H<128 then
                                                    t,W=(l-128)*128+H,j+2;
                                                else
                                                    local V=o(I,j+2);
                                                    if V<128 then
                                                        t,W=(l-128)*16384+(H-128)+V*128,j+3;
                                                    else
                                                        local a=o(I,j+3);
                                                        t,W=(l-128)*128+(H-128)*2097152+(V-128)*16384+a%128+(a-a%128)*2097152,j+4;
                                                    end;
                                                end;
                                            end;
                                            j,l=G*16843009,W+t;
                                            local H=l-t%4;
                                            for t=W,H-1,4 do
                                                n(I,t,(C(K(I,t),j)));
                                            end;
                                            for j=H,l-1,1 do
                                                z(I,j,(C(o(I,j),G)));
                                            end;
                                            Y[r]=229;
                                            u[r]=37;
                                        else
                                            if A~=4 then
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(M,(U(P(M,29),7))),536870911))),Y[r+2];
                                                for I=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=37;
                                                r=r+2;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]%J;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<7 then
                                        if A~=6 then
                                            i+=1;
                                            L[i]=L[C(Y[r],(U(C(r,u[r],51),127)))];
                                        else
                                            N=L[i];
                                            i=i-1;
                                        end;
                                    else
                                        if A>=8 then
                                            if A~=9 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]-J;
                                            else
                                                J=L[i-C(Y[r],(U(C(r,u[r],105),127)))];
                                                i+=1;
                                                L[i]=J;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=C(Y[r],(U(C(r,u[r],S),127)));
                                        end;
                                    end;
                                end;
                            else
                                if A<15 then
                                    if A>=12 then
                                        if A<13 then
                                            i+=1;
                                            L[i]=Z[D[r]];
                                        else
                                            if A~=14 then
                                                r,i=if L[i]then r else C(Y[r],(U(C(S,32),127))),i-1;
                                            else
                                                i+=1;
                                                L[i]={};
                                            end;
                                        end;
                                    else
                                        if A~=11 then
                                            J,m=C(Y[r],(U(C(5,r,S),127))),L[i];
                                            i-=1;
                                            f=i-J;
                                            L[f]=O(L[f](y(L,f+1,i)));
                                            i=f;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]==J;
                                        end;
                                    end;
                                else
                                    if A<17 then
                                        if A==16 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=c(L[i],J);
                                        else
                                            r=C(Y[r],(U(C(S,u[r],66),127)));
                                        end;
                                    else
                                        if A>=18 then
                                            if A==19 then
                                                if L[i]then
                                                    i=i-1;
                                                else
                                                    r=C(Y[r],(U(C(S,125,u[r]),127)));
                                                end;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]*J;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=M;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A<30 then
                                if A<25 then
                                    if A<22 then
                                        if A==21 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<J;
                                        else
                                            if L[i]then
                                             else
                                                i-=1;
                                                r=C(Y[r],(U(C(S,u[r],30),127)));
                                            end;
                                        end;
                                    else
                                        if A<23 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]+J;
                                        else
                                            if A==24 then
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]//J;
                                            else
                                                J,m,f=i-1,i-2,L[i];
                                                s,x=L[J],L[m];
                                                L[i]=s;
                                                L[J]=x;
                                                L[m]=f;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=27 then
                                        if A>=28 then
                                            if A==29 then
                                                if v then
                                                    for I in g,v,nil do
                                                        local G=v[I];
                                                        if G then
                                                            G[6]=G;
                                                            G[4]=L[I];
                                                            G[5]=4;
                                                            v[I]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if X then
                                                    for I,G in g,X,nil do
                                                        local j=G[4];
                                                        if X then
                                                            G=X[I];
                                                            if G then
                                                                local l,t=I+j-1,b(j);
                                                                Q(L,I,l,1,t);
                                                                G[6]=t;
                                                                G[5]=1;
                                                                X[I]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                J=C(Y[r],(U(C(r,112,u[r]),127)));
                                                if J==0 then
                                                    return;
                                                end;
                                                return y(L,i-J+1,i);
                                            else
                                                J=i-1;
                                                m=L[J];
                                                L[J]=L[i];
                                                L[i]=m;
                                            end;
                                        else
                                            M=L[i];
                                            i=i-1;
                                        end;
                                    else
                                        if A~=26 then
                                            i+=1;
                                            L[i]=h;
                                        else
                                            i+=1;
                                            L[i]=Y[r];
                                        end;
                                    end;
                                end;
                            else
                                if A>=35 then
                                    if A>=37 then
                                        if A>=38 then
                                            if A~=39 then
                                                J,m=C(Y[r],(U(C(S,r),127))),L[i];
                                                i-=1;
                                                f=i-J;
                                                s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                                Q(s,1,m,f,L);
                                            else
                                                J,m,f=Y[r]+1,Y[r+1],Y[r+2];
                                                for I=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=37;
                                                r=r+2;
                                            end;
                                        else
                                        end;
                                    else
                                        if A==36 then
                                            if L[i]then
                                                i-=1;
                                                r=C(Y[r],(U(C(15,S),127)));
                                            else
                                            end;
                                        else
                                            i+=1;
                                            L[i]=D[r];
                                        end;
                                    end;
                                else
                                    if A>=32 then
                                        if A>=33 then
                                            if A~=34 then
                                                i=i-1;
                                            else
                                                i+=1;
                                                L[i]=D[r];
                                                r+=1;
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<=J;
                                            end;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]~=J;
                                        end;
                                    else
                                        if A==31 then
                                            L[i]=-L[i];
                                        else
                                            r,i=if L[i]then C(Y[r],(U(C(S,u[r],38),127)))else r,i-1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if A>=60 then
                            if A<70 then
                                local I=r;
                                if A>=65 then
                                    if A<67 then
                                        if A~=66 then
                                            S=L[i];
                                            i-=1;
                                            r=C(Y[I],74)+1;
                                            break;
                                        else
                                            h=L[i];
                                            i-=1;
                                        end;
                                    else
                                        if A<68 then
                                            J,m,f=L[i],L[i-1],L[i-2];
                                            i-=3;
                                            f[m]=J;
                                        else
                                            if A~=69 then
                                                J,i=L[i],B+1;
                                                L[B+1]=J;
                                            else
                                                i+=1;
                                                L[i]=u;
                                            end;
                                        end;
                                    end;
                                else
                                    if A<62 then
                                        if A~=61 then
                                            J,m=p[C(Y[I],(U(C(S,u[I]),127)))],L[i];
                                            i-=1;
                                            J[6][J[5]]=m;
                                        else
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                        end;
                                    else
                                        if A>=63 then
                                            if A~=64 then
                                                J=i-C(Y[I],122);
                                                m=L[J];
                                                L[J]=L[i];
                                                L[i]=m;
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]>=J;
                                            end;
                                        else
                                            J,m=L[i],L[i-1];
                                            L[i-1]=m[J];
                                            L[i]=m;
                                        end;
                                    end;
                                end;
                                r=I;
                            else
                                if A>=75 then
                                    if A>=78 then
                                        if A>=79 then
                                            if A~=80 then
                                                for I=1,C(Y[r],(U(C(u[r],r,28),127))),1 do
                                                    L[i+I]=nil;
                                                end;
                                                i+=C(Y[r],(U(C(u[r],r,28),127)));
                                            else
                                                if v then
                                                    local I=C(Y[r],2);
                                                    local G=v[I];
                                                    if G then
                                                        G[6]=G;
                                                        G[4]=L[I];
                                                        G[5]=4;
                                                        v[I]=nil;
                                                    end;
                                                end;
                                            end;
                                        else
                                            J=L[i];
                                            i+=1;
                                            L[i]=J;
                                            r+=1;
                                            i+=1;
                                            L[i]=D[r];
                                            r+=1;
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]<=J;
                                        end;
                                    else
                                        if A<76 then
                                            i+=1;
                                            L[i]=nil;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i-=1;
                                            r+=1;
                                            i+=1;
                                            L[i]=nil;
                                            r+=1;
                                            L[Y[r]]=L[i];
                                            i=i-1;
                                        else
                                            if A~=77 then
                                                J=C(Y[r],(U(C(r,120,S),127)));
                                                m=i-J+1;
                                                Q(L,m,i,B+1,L);
                                                i=B+J;
                                            else
                                                i+=1;
                                                L[i]=nil;
                                            end;
                                        end;
                                    end;
                                else
                                    if A>=72 then
                                        if A<73 then
                                            if v then
                                                for I in g,v,nil do
                                                    local G=v[I];
                                                    if G then
                                                        G[6]=G;
                                                        G[4]=L[I];
                                                        G[5]=4;
                                                        v[I]=nil;
                                                    end;
                                                end;
                                            end;
                                            if X then
                                                for I,G in g,X,nil do
                                                    local j=G[4];
                                                    if X then
                                                        G=X[I];
                                                        if G then
                                                            local B,l=I+j,b(j);
                                                            Q(L,I,B-1,1,l);
                                                            G[6]=l;
                                                            G[5]=1;
                                                            X[I]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            J=C(Y[r],(U(u[r],127)));
                                            f,s=i-J+1,L[i];
                                            x=s.n;
                                            s.n=J+x-1;
                                            Q(s,1,x,J,s);
                                            Q(L,f,i-1,1,s);
                                            return y(s,1,s.n);elseif A==74 then
                                            J,m=C(h,U(P(h,14),262143),(U(P(h,28),15))),Y[r];
                                            f=m<2097152 and 7 or 14;
                                            s,x=U(m,c(1,f)-1),P(m,f);
                                            u[r]=C(x,2,(U(P(J,7),127)));
                                            Y[r]=C(s,121,(U(J,127)));
                                            r=r-1;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=C(L[i],J);
                                        end;
                                    else
                                        if A~=71 then
                                            local I,G=L[i];
                                            repeat
                                                local j=I%4294967296;
                                                if j~=j then
                                                    G=0;
                                                    break;
                                                end;
                                                G=j-j%1;
                                            until true;
                                            L[i]=G;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i]>J;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if A>=50 then
                                if A>=55 then
                                    if A<57 then
                                        if A==56 then
                                            L[i-C(Y[r],(U(r,127)))]=L[i];
                                            i-=1;
                                        else
                                            i+=1;
                                            L[i]=p[C(Y[r],(U(C(r,u[r]),127)))];
                                        end;
                                    else
                                        if A>=58 then
                                            if A~=59 then
                                                i+=1;
                                                L[i]=N;
                                            else
                                                J=p[C(Y[r],(U(u[r],127)))];
                                                i+=1;
                                                L[i]=J[6][J[5]];
                                            end;
                                        else
                                            J,m=C(h,U(P(h,14),262143),(U(P(h,28),15))),Y[r];
                                            f=m<16384 and 7 or(m<2097152 and 14 or 21);
                                            s,x=P(m,f),U(m,c(1,f)-1);
                                            Y[r]=C(x,88,(U(J,127)));
                                            u[r]=C(s,20,(U(P(J,7),127)));
                                            r=r-1;
                                        end;
                                    end;
                                else
                                    if A<52 then
                                        if A==51 then
                                            J=L[i];
                                            i-=1;
                                            L[i]=P(L[i],J);
                                        else
                                            J=L[i];
                                            i-=1;
                                            local I,G=U(L[i],4294967295),U(J,4294967295);
                                            local j,B,l,t=U(I,65535),P(I,16),U(G,65535),P(G,16);
                                            I=U(j*l+c(U(j*t+B*l,65535),16),4294967295);
                                            t=nil;
                                            repeat
                                                B=I%4294967296;
                                                if B~=B then
                                                    t=0;
                                                    break;
                                                end;
                                                t=B-B%1;
                                            until true;
                                            L[i]=t;
                                        end;
                                    else
                                        if A<53 then
                                            J=L[i];
                                            r,i=J,i-1;
                                        else
                                            if A~=54 then
                                                L[i]=#L[i];
                                            else
                                                J=L[i];
                                                i-=1;
                                                L[i]=L[i]<=J;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if A>=45 then
                                    if A>=47 then
                                        if A>=48 then
                                            if A==49 then
                                                J,m=C(Y[r],(U(C(109,S,u[r]),127))),L[i];
                                                i-=1;
                                                f=L[i-m];
                                                Q(L,i-m+1,i,J+1,f);
                                                i=i-m;
                                            else
                                                J,m,f=Y[r]+1,C(Y[r+1],(U(C(N,(U(P(N,29),7))),536870911))),Y[r+2];
                                                for I=1,f,1 do
                                                    m=U(C(m,(c(m,13))),536870911);
                                                    m=C(m,(P(m,13)));
                                                    m=U(C(m,(c(m,14))),536870911);
                                                    Y[J]=C(Y[J],(U(P(m,0),127)));
                                                    u[J]=C(u[J],(U(P(m,7),127)));
                                                    J=J+1;
                                                end;
                                                u[r]=37;
                                                r=r+2;
                                            end;
                                        else
                                            i+=1;
                                            L[i]=F;
                                        end;
                                    else
                                        if A==46 then
                                            J,m,f=Y[r]+1,C(Y[r+1],(U(C(h,(U(P(h,29),7))),536870911))),Y[r+2];
                                            for I=1,f,1 do
                                                m=U(C(m,(c(m,13))),536870911);
                                                m=C(m,(P(m,13)));
                                                m=U(C(m,(c(m,14))),536870911);
                                                Y[J]=C(Y[J],(U(P(m,0),127)));
                                                u[J]=C(u[J],(U(P(m,7),127)));
                                                J=J+1;
                                            end;
                                            u[r]=37;
                                            r=r+2;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=U(L[i],J);
                                        end;
                                    end;
                                else
                                    if A<42 then
                                        if A~=41 then
                                            local I;
                                            local G,j=L[i],D[r];
                                            local B=j[-2];
                                            if B then
                                                local l=#B/3;
                                                if l>0 then
                                                    I={};
                                                    local t,W=v,X;
                                                    for H=1,l,1 do
                                                        local l=(H-1)*3;
                                                        local V,a=B[l+3],B[l+2];
                                                        if V==2 then
                                                            t=t or{};
                                                            local R=t[a];
                                                            if R then
                                                             else
                                                                R={[6]=L,[5]=a};
                                                                t[a]=R;
                                                            end;
                                                            I[H]=R;
                                                        else
                                                            if V==3 then
                                                                I[H]=L[a];
                                                            else
                                                                if V==1 then
                                                                    I[H]=p[a];
                                                                else
                                                                    if V==0 then
                                                                        W=W or{};
                                                                        local V=W[a];
                                                                        if V then
                                                                         else
                                                                            V={[5]=a,[6]=L,[4]=B[l+1]};
                                                                            W[a]=V;
                                                                        end;
                                                                        I[H]=V;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    v,X=t,W;
                                                else
                                                end;
                                            else
                                            end;
                                            B=j[-1];
                                            j[B]=I;
                                            local I=G(y(j,1,j[0]));
                                            j[B]=nil;
                                            L[i]=I;
                                        else
                                            J=L[i];
                                            i-=1;
                                            L[i]=L[i][J];
                                        end;
                                    else
                                        if A>=43 then
                                            if A~=44 then
                                                L[i]=not L[i];
                                            else
                                                i+=1;
                                                L[i]=Y;
                                            end;
                                        else
                                            L[C(Y[r],(U(C(u[r],r,16),127)))]=L[i];
                                            i-=1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    r=r+1;
                end;
            else
            end;
            if S==30 then
                while true do
                    local A=u[r];
                    if A<16 then
                        if A>=8 then
                            local I=m;
                            if A<12 then
                                if A>=10 then
                                    if A==11 then
                                        i+=1;
                                        L[i]=p[C(Y[r],(U(C(S,u[r],r),127)))];
                                    else
                                        J=L[i-C(Y[r],75)];
                                        i+=1;
                                        L[i]=J;
                                    end;
                                else
                                    if A==9 then
                                        i+=1;
                                        L[i]=nil;
                                        r+=1;
                                        L[Y[r]]=L[i];
                                        i-=1;
                                        r+=1;
                                        i+=1;
                                        L[i]=nil;
                                        r+=1;
                                        L[Y[r]]=L[i];
                                        i=i-1;
                                    else
                                        i+=1;
                                        L[i]=Y[r];
                                    end;
                                end;
                            else
                                if A>=14 then
                                    if A~=15 then
                                        if v then
                                            for G in g,v,nil do
                                                local j=v[G];
                                                if j then
                                                    j[6]=j;
                                                    j[4]=L[G];
                                                    j[5]=4;
                                                    v[G]=nil;
                                                end;
                                            end;
                                        end;
                                        if X then
                                            for G,j in g,X,nil do
                                                local B=j[4];
                                                if X then
                                                    j=X[G];
                                                    if j then
                                                        local l=b(B);
                                                        Q(L,G,G+B-1,1,l);
                                                        j[6]=l;
                                                        j[5]=1;
                                                        X[G]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        J=C(Y[r],(U(C(24,u[r]),127)));
                                        if J==0 then
                                            return;
                                        end;
                                        return y(L,i-J+1,i);
                                    else
                                        J=L[i];
                                        i-=1;
                                    end;
                                    r=J;
                                else
                                    if A~=13 then
                                        L[C(Y[r],(U(C(87,r),127)))]=L[i];
                                        i=i-1;
                                    else
                                        J=L[i];
                                        i-=1;
                                        L[i]=L[i]-J;
                                    end;
                                end;
                            end;
                            m=I;
                        else
                            if A>=4 then
                                if A>=6 then
                                    if A==7 then
                                        J,m,f=Y[r]+1,Y[r+1],Y[r+2];
                                        for I=1,f,1 do
                                            m=U(C(m,(c(m,13))),536870911);
                                            m=C(m,(P(m,13)));
                                            m=U(C(m,(c(m,14))),536870911);
                                            Y[J]=C(Y[J],(U(P(m,0),127)));
                                            u[J]=C(u[J],(U(P(m,7),127)));
                                            J=J+1;
                                        end;
                                        u[r]=2;
                                        r=r+2;
                                    else
                                        i+=1;
                                        L[i]=M;
                                    end;
                                else
                                    if A==5 then
                                        i+=1;
                                        L[i]=Y;
                                    else
                                        i+=1;
                                        L[i]=u;
                                    end;
                                end;
                            else
                                if A>=2 then
                                    i=if A~=3 then i else i-C(Y[r],(U(C(r,45),127)));
                                else
                                    if A~=1 then
                                        r=C(Y[r],41);
                                    else
                                        i+=1;
                                        L[i]=D[r];
                                    end;
                                end;
                            end;
                        end;
                    else
                        if A<24 then
                            if A<20 then
                                if A<18 then
                                    if A==17 then
                                        local I,G=L[i];
                                        repeat
                                            local j=I%4294967296;
                                            if j~=j then
                                                G=0;
                                                break;
                                            end;
                                            G=j-j%1;
                                        until true;
                                        L[i]=G;
                                    else
                                        J,m=C(N,U(P(N,14),262143),(U(P(N,28),15))),Y[r];
                                        f=m<16384 and 7 or(m<2097152 and 14 or 21);
                                        s,x=U(m,c(1,f)-1),P(m,f);
                                        Y[r]=C(s,71,(U(J,127)));
                                        u[r]=C(x,35,(U(P(J,7),127)));
                                        r=r-1;
                                    end;
                                else
                                    if A~=19 then
                                        i+=1;
                                        L[i]=L[C(Y[r],(U(C(94,S),127)))];
                                    else
                                        local I,G=L[i];
                                        local j=D[r];
                                        local B=j[-2];
                                        if B then
                                            local D=#B/3;
                                            if D>0 then
                                                G={};
                                                local l,t=v,X;
                                                for N=1,D,1 do
                                                    local D=(N-1)*3;
                                                    local M,W=B[D+3],B[D+2];
                                                    if M==2 then
                                                        l=l or{};
                                                        local H=l[W];
                                                        if H then
                                                         else
                                                            H={[6]=L,[5]=W};
                                                            l[W]=H;
                                                        end;
                                                        G[N]=H;
                                                    else
                                                        if M==3 then
                                                            G[N]=L[W];
                                                        else
                                                            if M==1 then
                                                                G[N]=p[W];
                                                            else
                                                                if M==0 then
                                                                    t=t or{};
                                                                    local M=t[W];
                                                                    if M then
                                                                     else
                                                                        M={[5]=W,[6]=L,[4]=B[D+1]};
                                                                        t[W]=M;
                                                                    end;
                                                                    G[N]=M;
                                                                else
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                v,X=l,t;
                                            else
                                            end;
                                        else
                                        end;
                                        B=j[-1];
                                        j[B]=G;
                                        local G=I(y(j,1,j[0]));
                                        j[B]=nil;
                                        L[i]=G;
                                    end;
                                end;
                            else
                                if A<22 then
                                    if A==21 then
                                        J=L[i];
                                        i-=1;
                                        L[i]=C(L[i],J);
                                    else
                                        for I=1,C(Y[r],(U(C(102,r,S),127))),1 do
                                            L[i+I]=nil;
                                        end;
                                        i=i+C(Y[r],(U(C(102,r,S),127)));
                                    end;
                                else
                                    if A==23 then
                                        i+=1;
                                        L[i]=h;
                                    else
                                        J=L[i];
                                        i-=1;
                                        L[i]=L[i]+J;
                                    end;
                                end;
                            end;
                        else
                            local I=x;
                            if A>=28 then
                                if A<30 then
                                    if A~=29 then
                                        J,m=p[C(Y[r],(U(S,127)))],L[i];
                                        i-=1;
                                        J[6][J[5]]=m;
                                    else
                                        J=i-1;
                                        m=L[J];
                                        L[J]=L[i];
                                        L[i]=m;
                                    end;
                                else
                                    if A~=31 then
                                        i+=1;
                                        L[i]=C(Y[r],(U(u[r],127)));
                                    else
                                        J,m=C(Y[r],(U(C(S,r,u[r]),127))),L[i];
                                        i-=1;
                                        f=i-J;
                                        s,i=O(L[f](y(L,f+1,i))),f+m-1;
                                        Q(s,1,m,f,L);
                                    end;
                                end;
                            else
                                local G,j,B=J,f,s;
                                if A>=26 then
                                    if A~=27 then
                                        i+=1;
                                        L[i]=F;
                                    else
                                        i-=1;
                                    end;
                                else
                                    if A~=25 then
                                        if v then
                                            for A in g,v,nil do
                                                local F=v[A];
                                                if F then
                                                    F[6]=F;
                                                    F[4]=L[A];
                                                    F[5]=4;
                                                    v[A]=nil;
                                                end;
                                            end;
                                        end;
                                        if X then
                                            for A,F in g,X,nil do
                                                local D=F[4];
                                                if X then
                                                    F=X[A];
                                                    if F then
                                                        local v,l=A+D-1,b(D);
                                                        Q(L,A,v,1,l);
                                                        F[6]=l;
                                                        F[5]=1;
                                                        X[A]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        J=C(Y[r],(U(C(117,u[r],S),127)));
                                        f,s=i-J+1,L[i];
                                        x=s.n;
                                        s.n=J+x-1;
                                        Q(s,1,x,J,s);
                                        Q(L,f,i-1,1,s);
                                        return y(s,1,s.n);
                                    else
                                        i+=1;
                                        L[i]=nil;
                                    end;
                                end;
                                J,f,s=G,j,B;
                            end;
                            x=I;
                        end;
                    end;
                    r=r+1;
                end;
            end;
        end;
    end;
end,l=function(A,u,I,r,Y,G,j,B,F)
    if j<=18 then
        local j=A[41](G,u+1);
        return 128>j and 92 or 86,r,j,B;
    else
        local u=A[41](G,r+3);
        local A,G,j,D,v=(B-128)*128,(I-128)*2097152,(F-128)*16384,u%128,u%128;
        local I=2097152*(u-v);
        u=D+(G+A)+(I+j);
        return 13,r+4,Y,u;
    end;
end,ot=function(A,u,I,r,Y,G,j,B)
    if u<=101 then
        local F=(r-128)*16384+(Y-128+G*128);
        return 207,3+I,j,B,F;elseif u<=102 then
        local u=128*(j-128)+B;
        return 103,I+2,u,B,r;
    else
        local u,Y,G=A[109](j,3),A[98](j,2),3821;
        if 0==u then
            return 35,I,u,Y,r;
        else
            return 177,I,u,Y,G;
        end;
    end;
end,PU=function(A,u,I,r,Y,G,j,B,F)
    if I<=23 then
        if I<=22 then
            return 23,1+Y,F,B,r;
        else
            local D=A[41](j,Y);
            return 128>D and 10 or 8,Y,D,B,r;
        end;elseif I<=24 then
        local D,v,l,f=A[41](j,3+Y),(r-128)*128,2097152*(u-128),(G-128)*16384;
        local A=D%128+(2097152*(D-D%128)+f)+(l+v);
        return 21,4+Y,F,B,A;elseif I<=25 then
        return 21,Y+1,F,B,r;
    else
        local A,I=16384*(B-128),r-128;
        local G=A+128*u+I;
        return 2,3+Y,F,G,r;
    end;
end,A=function(A,u,I,r,Y,G,j,B,F,D,v)
    if j<=143 then
        if j<=142 then
            local l=A[41](B,v);
            if l>=128 then
                return 36,B,D,u,I,G,r,l;
            else
                return 95,l,D,u,I,G,r,F;
            end;
        else
            local l=A[41](B,1+v);
            return l<128 and 170 or 234,B,D,u,I,G,l,F;
        end;elseif j<=144 then
        local A,j=(D-128)*16384,u-128;
        return 242,B,128*v+A+j,3+I,I,G,r,F;
    else
        local A=Y+(G-128)*128;
        return 198,B,D,u,2+I,A,r,F;
    end;
end,[90]=bit32.lrotate,[92]=function(A,u,u,u,u)
    return function(u,u,I)
        local I=u[1];
        local r=u[2];
        return function(u,Y,G)
            local j,B=22;
            local F,D,v,l,f,X,s,J,x,t,m,L=u,Y,G;
            while true do
                u=nil;
                if j<=14 then
                    if j<=6 then
                        if j<=2 then
                            if j<=0 then
                                j,v=9,v+1;elseif j<=1 then
                                Y=A[41](x,v);
                                j,s=Y<128 and 0 or 18,Y;
                            else
                                local Y,i=X-1,1+0;
                                G=m-i;
                                local S={Y+0,nil,G,i,B};
                                j,B=14,S;
                            end;elseif j<=4 then
                            if j<=3 then
                                local Y=A[41](x,v+3);
                                j,s,v=9,(s-128)*128+(J-128)*2097152+(t-128)*16384+Y%128+(Y-Y%128)*2097152,v+4;
                            else
                                local Y,G,i=B[4],B[2],B[3];
                                local S,N=Y+G,G<=0;
                                G,Y=S>=i,S<=i;
                                i=N and G or not N and Y;
                                B[4]=S;
                                if i then
                                    j,L=17,S;
                                else
                                    j=12;
                                end;
                            end;elseif j<=5 then
                            u=(s*D+J)%256;
                            A[54](x,X,(A[126](A[41](l,f+X),v,u)));
                            j,D=14,u;
                        else
                            local Y=A[41](l,f+3);
                            j,X,f=23,(X-128)*128+(s-128)*2097152+(J-128)*16384+Y%128+(Y-Y%128)*2097152,f+4;
                        end;elseif j<=10 then
                        if j<=8 then
                            if j<=7 then
                                j,X,v=1,(X-128)*16384+(s-128)+J*128,v+3;
                            else
                                j,s,v=9,(s-128)*16384+(J-128)+t*128,v+3;
                            end;elseif j<=9 then
                            local Y,G=A[41](x,v),v+1;
                            A[28](l,f+X,Y,s);
                            j=25;
                        else
                            j,X,f=23,(X-128)*128+s,f+2;
                        end;elseif j<=12 then
                        if j<=11 then
                            j,s,v=9,(s-128)*128+J,v+2;
                        else
                            local Y=B[5];
                            j,B=2,Y;
                        end;elseif j<=13 then
                        j,v=1,v+1;
                    else
                        local Y,G,i=B[3],B[4],B[1];
                        local S,N=Y+G,G<=0;
                        Y,G=S>=i,S<=i;
                        i=N and Y or not N and G;
                        B[3]=S;
                        if i then
                            j,X=5,S;
                        else
                            j=21;
                        end;
                    end;elseif j<=22 then
                    if j<=18 then
                        if j<=16 then
                            if j<=15 then
                                local Y=A[41](l,f+1);
                                j,s=Y<128 and 10 or 27,Y;
                            else
                                local Y=A[41](x,v+2);
                                j,t=Y<128 and 8 or 3,Y;
                            end;elseif j<=17 then
                            local Y,G,i=A[36],A[25](l,f+L),I[6][I[5]][D];
                            Y(x,L,(A[126](G,i,t)));
                            u=r[6][r[5]][D];
                            j,D=4,u;
                        else
                            local I=A[41](x,v+1);
                            j,J=I<128 and 11 or 16,I;
                        end;elseif j<=20 then
                        if j<=19 then
                            j,f=23,f+1;
                        else
                            j,X,f=23,(X-128)*16384+(s-128)+J*128,f+3;
                        end;elseif j<=21 then
                        local I=B[5];
                        F[5]=A[45](F);
                        local r,Y,G=A:jU(F,x);
                        local L=A[41](x,G);
                        j,B,F,D,v,X=L<128 and 13 or 28,I,r,Y,G,L;
                    else
                        local I,r=F[4][D],F[7];
                        local Y=I+1;
                        I=A[41](r,Y);
                        j,l,f,X=I<128 and 19 or 15,r,Y,I;
                    end;elseif j<=26 then
                    if j<=24 then
                        if j<=23 then
                            local I,r=97,51;
                            u=(v+D)%256;
                            local Y,G,L=A[31](X),v*16843009,X-X%4;
                            local i,S=L-1,4+0;
                            local N=0-S;
                            local h={nil,S,i+0,N,B};
                            j,B,D,s,J,x,t,m=4,h,u,I,r,Y,G,L;
                        else
                            j,X,v=1,(X-128)*128+s,v+2;
                        end;elseif j<=25 then
                        return F,D;
                    else
                        j,v=1,v+4;
                    end;elseif j<=28 then
                    if j<=27 then
                        local u=A[41](l,f+2);
                        j,J=u<128 and 20 or 6,u;
                    else
                        local u=A[41](x,v+1);
                        j,s=u<128 and 24 or 29,u;
                    end;elseif j<=29 then
                    local u=A[41](x,v+2);
                    j,J=u<128 and 7 or 30,u;
                else
                    local u=A[41](x,v+3);
                    j,X=26,(X-128)*128+(s-128)*2097152+(J-128)*16384+u%128+(u-u%128)*2097152;
                end;
            end;
        end;
    end;
end,[30]=getfenv,Dq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if F<=224 then
        if F<=223 then
            local f,X,s=D[4],D[5],D[2];
            local J,x=f+X,X<=0;
            f,X=J>=s,J<=s;
            s=x and f or not x and X;
            D[4]=J;
            if s then
                return 57,D,r,j,B,J,G,Y;
            else
                return 135,D,r,j,B,v,G,Y;
            end;
        else
            local f,X=A[25](I,r),4+r;
            local s,J,x,t=A[25](I,X),X+4,j-j%1,1+0;
            X=x-t;
            return 223,{nil,f+0,D,X,t},f,s,J,v,G,Y;
        end;elseif F<=225 then
        local I=G-87018;
        local F,f,X=A[85](I),A[85](I),1+0;
        local A=1-X;
        return 162,{D,I+0,A,X,nil},r,j,B,v,F,f;
    else
        G[u]=l;
        return 3,D,r,j,B,v,G,Y;
    end;
end,Ot=function(A,u,I,r,Y,G,j,B,F,D,v)
    if I<=179 then
        if I<=178 then
            local l,f,X,s=A[41](Y,D+3),(j-128)*128,2097152*(B-128),(v-128)*16384;
            local A=l%128+(s+(X+(l-l%128)*2097152+f));
            return 103,r,F,G,4+D,A;
        else
            local A=(F-128)*128+u;
            return 85,2+r,A,G,D,j;
        end;elseif I<=180 then
        local A,I=(G-128)*128+D,u+2;
        return 145,r,F,A,D,j;
    else
        local A,I=16384*(r-128),F-128;
        return 72,128*u+A+I,3,G,D,j;
    end;
end,[89]=buffer.readf32,Nt=function(A,u,I,r,Y,G,j,B,F)
    if Y<=148 then
        G[-1]=B;
        G[-2]=I;
        return 57,F,r,j;elseif Y<=149 then
        local Y,D=(I-128)*16384,G-128;
        local G=B*128+Y+D;
        return 47,3+F,G,j;
    else
        local Y=A[41](u,1+r);
        return 128>Y and 75 or 186,F,I,Y;
    end;
end,pq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if F<=27 then
        local f,X,s,J=A[88],(v+144)%256,A[31](B),B-B%4;
        local A,B=J-1,4+0;
        local x=0-B;
        return 118,{nil,B,A+0,x,G},X,144,f,93,181,s,2425393296,J;elseif F<=28 then
        return 220>=I and 97 or 154,G,v,r,I,l,j,Y,u,D;
    else
        return 171,G[5],v,r,I,l,j,Y,u,D;
    end;
end,at=function(A,u,I,r,Y,G,j,B)
    if G<=213 then
        if G<=212 then
            local F=1+u;
            local D=A[41](B,F);
            return 128>D and 8 or 183,F,I,D;
        else
            local F=A[41](Y,2);
            return F>=128 and 42 or 181,u,F,r;
        end;elseif G<=214 then
        return 192,u,A:sU(j,I,35),r;
    else
        local A=128*(r-128)+B;
        return 170,u,2+I,A;
    end;
end,kq=function(A,u,I,r,Y,G,j,B,F)
    if Y<=220 then
        if Y<=219 then
            local D=A[41](u,j+1);
            return 128>D and 166 or 151,G,F,j,I,D;
        else
            local D=A[41](u,2+F);
            return 128<=D and 207 or 156,G,F,j,D,B;
        end;elseif Y<=221 then
        return 142,G,F,j+1,I,B;
    else
        return 242,F+128*(G-128),r+2,j,I,B;
    end;
end,[20]=Rect.new,bt=function(A,u,I,r,Y,G,j,B,F)
    if Y<=206 then
        if Y<=205 then
            local D=A[41](B,3+G);
            local v,l,f,X=(u-128)*128,2097152*(r-128),(I-128)*16384,D%128;
            local s=2097152*(D-D%128)+(l+f)+(v+X);
            return 27,4+G,s,j,r,F;
        else
            local D=16384*(r-128)+(I-128+B*128);
            return 170,G,u,3+j,D,F;
        end;elseif Y<=207 then
        return 177,G,u,j,r,1+F;
    else
        local Y=A[41](B,G+3);
        local A,B,D,v,l=(u-128)*128,2097152*(r-128),16384*(I-128),Y%128,Y%128;
        local u=(Y-l)*2097152;
        l=B+(v+A)+D+u;
        return 11,4+G,l,j,r,F;
    end;
end,Z=function(A,u,I,r,Y,G,j,B,F,D,v)
    if D<=82 then
        if D<=81 then
            local l,f=16384*(I-128),v-128;
            return 21,128*j+(f+l),3+u,u,G,Y;
        else
            return 131,I,v,u+1,G,Y;
        end;elseif D<=83 then
        local j,D,l=16384*(Y-128),F-128,128*r;
        local r=D+j+l;
        return 71,I,v,u+3,G,r;
    else
        local r=A[41](B,u);
        return r>=128 and 102 or 103,I,v,u,r,Y;
    end;
end,rq=function(A,u,I,r,Y,G,j,B)
    if j<=179 then
        if j<=178 then
            return 67,B,I+1,r,G;
        else
            local F=A[41](Y,I);
            return 128>F and 40 or 158,B,I,r,F;
        end;elseif j<=180 then
        return 5,B,I,1+r,G;
    else
        local j=A[41](Y,r+3);
        local A,Y,F,D=128*(B-128),(I-128)*2097152,16384*(u-128),j%128;
        return 21,2097152*(j-j%128)+D+(Y+A)+F,r+4,r,G;
    end;
end,[96]=coroutine.status,dt=function(A,u,I,r,Y,G,j,B,F,D,v,...)
    if B<=14 then
        if B<=13 then
            local l=Y+(r-128)*128;
            return 23,D,F,G+2,I,l,j,u;
        else
            local Y=16384*(j-128);
            local l=v-128+(Y+128*u);
            return 21,D,F,G+3,I,r,l,u;
        end;elseif B<=15 then
        local Y=A[41](F,G);
        return 128>Y and 25 or 27,D,F,G,I,r,Y,u;elseif B<=16 then
        local Y=D[1];
        A.K=...;
        local B,v=A.K,A[55];
        local l=A[41](B,v);
        return 128>l and 22 or 3,Y,B,v,{},l,j,u;
    else
        local u=A[41](F,G+2);
        return 128>u and 14 or 24,D,F,G,I,r,j,u;
    end;
end,mq=function(A,u,I,r,Y,G,j,B,F,D)
    if G<=13 then
        if G<=12 then
            local v=A[41](j,Y+1);
            return v>=128 and 4 or 0,I,r,D,Y,F,v,B;
        else
            local v=I[3];
            r[5]=A:kU(r);
            local l,f,X=A:jU(r,j);
            local s=A[41](j,X);
            return 128>s and 3 or 12,v,l,f,X,s,u,B;
        end;elseif G<=14 then
        return 15,I,r,D,Y,F,u,(A[41](j,Y+2));
    else
        return 128>B and 20 or 5,I,r,D,Y,F,u,B;
    end;
end,f=function(A,u,I,r,Y,G,j,B,F,D)
    if F<=45 then
        if F<=44 then
            return 168,D[3],Y,u,r;
        else
            local v=16384*(u-128);
            local l=I-128+(v+G*128);
            return 79,D,Y+3,l,r;
        end;elseif F<=46 then
        local I,G,F=D[2],D[5],D[4];
        local v,l=I+G,G<=0;
        G,I=v>=F,v<=F;
        F=l and G or not l and I;
        D[2]=v;
        if F then
            return 149,D,Y,u,v;
        else
            return 0,D,Y,u,r;
        end;
    else
        local I=A[41](B,j);
        return 128>I and 38 or 188,D,I,u,r;
    end;
end,[78]=table.clear,[37]=table.concat,[105]=Color3.new,[28]=buffer.fill,j=function(A,...)
    return(...)();
end,[75]=getmetatable,lt=function(A,A,u,I,r,Y)
    if r<=111 then
        return A>40 and 104 or 67,I;elseif r<=112 then
        return 68,I[1];
    else
        local A,r=Y-1,1+0;
        return 74,{nil,u-r,I,A+0,r};
    end;
end,I=function(A,u,I,r,Y,G,j,B,F,D)
    if j<=53 then
        if j<=52 then
            local v=A[41](B,1+Y);
            return v<128 and 153 or 42,u,v,Y,D;
        else
            local A=I+128*(D-128);
            return 33,u,r,2+Y,A;
        end;elseif j<=54 then
        local A=Y+128*(r-128);
        return 47,u+2,A,Y,D;
    else
        local A,I=16384*(Y-128),F-128;
        local Y=128*G+A+I;
        return 90,u,3+r,Y,D;
    end;
end,[56]=string.format,[55]=(0),[6]=table.pack,[36]=buffer.writeu32,[61]=function(A,u,u,I,r,Y,G,j,B,B,F,D,v,l,f,X)
    local X,s,J,x,t,m,L,i,S,N,h,M,W,H=A[85],A[109],A[98],A[79],A[108],A[126],A.WU,A[6],A[59],A[48],A[41],A[36],A[25],A[54];
    return function(V,p)
        local a,R,T,b,e,C,U,P,o,n,K,z,Q,c=X,s,J,x,t,m,L,i,S,N,h,M,W,H;
        return function(...)
            local X,s,J,x,t,m,L,i,S,N,h,M,W,H;
            local O=a(f);
            local f,a;
            if v==217 then
                f,a=D,p;
                while true do
                    local y=u[f];
                    if y>=27 then
                        if y<40 then
                            if y>=33 then
                                if y>=36 then
                                    if y<38 then
                                        if y==37 then
                                            local g,_=O[u[f+1]];
                                            repeat
                                                local Z=g%4294967296;
                                                if Z~=Z then
                                                    _=0;
                                                    break;
                                                end;
                                                _=Z-Z%1;
                                            until true;
                                            O[3]=_;
                                            O[7]=O[u[f+4]]+j[f+3];
                                            g,_=I[f+3],O[7];
                                            local Z,q=R(g,4294967295),R(_,4294967295);
                                            local E,k,d,w=R(Z,65535),T(Z,16),R(q,65535),T(q,16);
                                            g=R(E*d+b(R(E*w+k*d,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                w=g%4294967296;
                                                if w~=w then
                                                    E=0;
                                                    break;
                                                end;
                                                E=w-w%1;
                                            until true;
                                            O[6]=E;
                                            O[4]=I[f]+O[6];
                                            O[8]=e(j[f+1],O[7]);
                                            k,Z=I[f+2],f+3;
                                            _,E=O[u[Z]],R(k,4294967295);
                                            g,Z,d=R(_,4294967295),R(E,65535),T(E,16);
                                            _,q=R(g,65535),T(g,16);
                                            w=R(Z*_+b(R(Z*q+d*_,65535),16),4294967295);
                                            g=nil;
                                            repeat
                                                _=w%4294967296;
                                                if _~=_ then
                                                    g=0;
                                                    break;
                                                end;
                                                g=_-_%1;
                                            until true;
                                            O[6]=g;
                                            O[u[f+2]]=C(j[f+2],O[7]);
                                            q,d=I[f+4],O[7];
                                            E,Z=R(q,4294967295),R(d,4294967295);
                                            d,_,g,w=R(E,65535),T(E,16),R(Z,65535),T(Z,16);
                                            Z=R(d*g+b(R(d*w+_*g,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                g=Z%4294967296;
                                                if g~=g then
                                                    w=0;
                                                    break;
                                                end;
                                                w=g-g%1;
                                            until true;
                                            O[7]=w;
                                            O[6]=O[F[f]]+O[l[f+2]];
                                            O[4]=O[4]+O[l[f+4]];
                                            q,_=O[F[f+4]];
                                            repeat
                                                d=q%4294967296;
                                                if d~=d then
                                                    _=0;
                                                    break;
                                                end;
                                                _=d-d%1;
                                            until true;
                                            O[4]=_;
                                            O[8]=O[2]+495193968;
                                            O[9]=G[f];
                                            a=O[9];
                                            E,q=I[f+1],O[8];
                                            k,_=R(E,4294967295),R(q,4294967295);
                                            Z,q,E,d=R(k,65535),T(k,16),R(_,65535),T(_,16);
                                            k=R(Z*E+b(R(Z*d+q*E,65535),16),4294967295);
                                            g=nil;
                                            repeat
                                                d=k%4294967296;
                                                if d~=d then
                                                    g=0;
                                                    break;
                                                end;
                                                g=d-d%1;
                                            until true;
                                            O[7]=g;
                                            f=l[f+3]-4+4;
                                        else
                                            f=if O[l[f]]then B[f]else F[f];
                                        end;
                                    else
                                        if y~=39 then
                                            return;
                                        else
                                            f=l[f];
                                        end;
                                    end;
                                else
                                    if y<34 then
                                        t=10;
                                        O[6]=O[12];
                                        O[8]=U[I[f+1]][G[f+2]];
                                        O[u[f+3]]=U[G[f+3]][I[f+2]];
                                        O[12]=13;
                                        O[10]=O[2];
                                        x,J=O[t],O[11];
                                        x,O[t]=2,x(J,O[12]);
                                        O[2]=U[I[f+3]][j[f+1]];
                                        O[5]=O[u[f+2]];
                                        O[5]=P(O[5](o(O,6,7)));
                                        O[3],O[4]=O[u[f+1]],O[l[f+1]];
                                        t,J=B[f],F[f+2];
                                        M,i=t+J-1,t+x;
                                        W=O[i];
                                        L=W.n;
                                        h=x+L-1;
                                        W.n=h;
                                        n(W,1,L,x,W);
                                        n(O,t+1,i-1,1,W);
                                        x=P(O[t](o(W,1,W.n)));
                                        n(x,1,J,t,O);
                                        O[11]=O[3];
                                        N+=X;
                                        t=if X<=0 then N>=m else N<=m;
                                        if t then
                                            O[9]=N;
                                            f=F[f+3]-3;
                                        else
                                            f=l[f]-3;
                                        end;
                                        f=f+3;
                                    else
                                        if y~=35 then
                                            O[2]=O[2]+O[3];
                                            O[u[f+3]]=G[f+2]+O[u[f+1]];
                                            local g,_,Z=u[f+2],O[4];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[g]=Z;
                                            O[3]=C(O[3],I[f+2]);
                                            g,Z=O[6];
                                            repeat
                                                _=g%4294967296;
                                                if _~=_ then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=_-_%1;
                                            until true;
                                            O[4]=Z;
                                            O[4]=C(O[4],j[f+1]);
                                            _,Z=O[B[f]];
                                            repeat
                                                g=_%4294967296;
                                                if g~=g then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=g-g%1;
                                            until true;
                                            O[6]=Z;
                                            O[6]=C(O[6],G[f+3]);
                                            O[4]=O[l[f+1]]+O[6];
                                            O[3]=O[3]+O[4];
                                            O[B[f+1]]=O[2]+O[B[f+3]];
                                            f=F[f]-3+3;
                                        else
                                            f=F[f];
                                        end;
                                    end;
                                end;
                            else
                                if y<30 then
                                    if y>=28 then
                                        local g=J;
                                        if y~=29 then
                                            O[2]=U[G[f+1]][j[f+1]];
                                            O[u[f+1]]=I[f+1];
                                            O[B[f]]=O[2];
                                            t=F[f];
                                            O[t],O[t+1]=O[3],O[6];
                                            return O[7](o(O,8,10));
                                        else
                                            local _,Z,q=F[f],C(l[f],(R(C(a,(R(T(a,29),7))),536870911))),Y[4];
                                            local E=C(q[_],102499434);
                                            q[_]=E;
                                            _,q=Y[7],E+1;
                                            E=K(_,q);
                                            local k,d;
                                            if E<128 then
                                                k,d=E,q+1;
                                            else
                                                local w=K(_,q+1);
                                                if w<128 then
                                                    k,d=(E-128)*128+w,q+2;
                                                else
                                                    local Ap=K(_,q+2);
                                                    if Ap<128 then
                                                        k,d=(E-128)*16384+(w-128)+Ap*128,q+3;
                                                    else
                                                        local up=K(_,q+3);
                                                        k,d=(E-128)*128+(w-128)*2097152+(Ap-128)*16384+up%128+(up-up%128)*2097152,q+4;
                                                    end;
                                                end;
                                            end;
                                            E,q=Z*16843009,d+k;
                                            local w=q-k%4;
                                            for k=d,w-1,4 do
                                                z(_,k,(C(Q(_,k),E)));
                                            end;
                                            for E=w,q-1,1 do
                                                c(_,E,(C(K(_,E),Z)));
                                            end;
                                            F[f]=65;
                                            l[f]=242;
                                            B[f]=242;
                                            u[f]=52;
                                        end;
                                        J=g;
                                    else
                                        t,x,J,M=l[f],F[f],C(a,R(T(a,14),262143),(R(T(a,28),15))),B[f];
                                        i=M<16384 and 7 or(M<2097152 and 14 or 21);
                                        W,L=R(M,b(1,i)-1),T(M,i);
                                        u[f]=C(L,90,(R(T(J,21),127)));
                                        F[f]=C(x,48,(R(J,127)));
                                        B[f]=C(W,50,(R(T(J,14),127)));
                                        l[f]=C(t,6,(R(T(J,7),127)));
                                        f=f-1;
                                    end;
                                else
                                    if y<31 then
                                        O[6]=G[f]+O[7];
                                        O[9]=e(I[f+1],O[8]);
                                        local g,_=j[f+3],O[9];
                                        local Z,q=R(g,4294967295),R(_,4294967295);
                                        local E,k,d,w=R(Z,65535),T(Z,16),R(q,65535),T(q,16);
                                        Z=R(E*d+b(R(E*w+k*d,65535),16),4294967295);
                                        w=nil;
                                        repeat
                                            _=Z%4294967296;
                                            if _~=_ then
                                                w=0;
                                                break;
                                            end;
                                            w=_-_%1;
                                        until true;
                                        O[7]=w;
                                        O[8]=C(I[f+3],O[u[f+3]]);
                                        E,d,g=u[f+2],I[f+2],f+1;
                                        Z,q=O[u[g]],R(d,4294967295);
                                        g,d,k=R(Z,4294967295),R(q,65535),T(q,16);
                                        w,Z=R(g,65535),T(g,16);
                                        _=R(d*w+b(R(d*Z+k*w,65535),16),4294967295);
                                        Z=nil;
                                        repeat
                                            g=_%4294967296;
                                            if g~=g then
                                                Z=0;
                                                break;
                                            end;
                                            Z=g-g%1;
                                        until true;
                                        O[E]=Z;
                                        O[F[f]]=O[7]+O[8];
                                        O[6]=O[6]+O[7];
                                        Z,q,d=F[f+2],O[6];
                                        repeat
                                            _=q%4294967296;
                                            if _~=_ then
                                                d=0;
                                                break;
                                            end;
                                            d=_-_%1;
                                        until true;
                                        O[Z]=d;
                                        O[2]=O[2]+G[f+1];
                                        d,Z=G[f+2],O[2];
                                        q,w=R(d,4294967295),R(Z,4294967295);
                                        d,_,Z,E=R(q,65535),T(q,16),R(w,65535),T(w,16);
                                        k=R(d*Z+b(R(d*E+_*Z,65535),16),4294967295);
                                        g=nil;
                                        repeat
                                            q=k%4294967296;
                                            if q~=q then
                                                g=0;
                                                break;
                                            end;
                                            g=q-q%1;
                                        until true;
                                        O[8]=g;
                                        O[7]=I[f]+O[8];
                                        O[F[f+1]]=e(107771631,O[2]);
                                        f=l[f+3]-3+3;
                                    else
                                        if y==32 then
                                            x=O[34];
                                            O[3]=x;
                                            O[2]=x[G[f+1]];
                                            O[7],O[8]=O[u[f+1]],O[u[f+2]];
                                            t=l[f];
                                            O[t]=O[t](O[t+1],O[t+2]);
                                            O[5]=C(O[1],I[f]);
                                            O[8]=V[B[f+1]];
                                            O[4]=5;
                                            O[2],t,O[3]=O[8],2,O[6];
                                            O[t]=O[t](O[3],O[4],O[5]);
                                            O[14]=C(O[1],G[f+2]);
                                            O[3]=V[B[f+2]];
                                            O[12],O[13]=O[3],O[2];
                                            O[15]=O[7];
                                            t=12;
                                            x,J,M,i=O[t],O[13],O[14],O[15];
                                            O[t]=x(J,M,i);
                                            f=F[f+2]-2+2;
                                        else
                                            local g,_,Z=u[f+2],O[2];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[g]=Z;
                                            O[u[f+1]]=O[2]+G[f+3];
                                            Z,g=O[6],R(224221976,4294967295);
                                            local q,E,k=R(Z,4294967295),R(g,65535),T(g,16);
                                            _,g=R(q,65535),T(q,16);
                                            Z=R(E*_+b(R(E*g+k*_,65535),16),4294967295);
                                            _=nil;
                                            repeat
                                                k=Z%4294967296;
                                                if k~=k then
                                                    _=0;
                                                    break;
                                                end;
                                                _=k-k%1;
                                            until true;
                                            O[4]=_;
                                            O[u[f+3]]=G[f+1]+O[B[f+2]];
                                            O[7]=e(G[f+2],O[6]);
                                            Z,k=I[f+3],O[7];
                                            g,_=R(Z,4294967295),R(k,4294967295);
                                            E,q,k,Z=R(g,65535),T(g,16),R(_,65535),T(_,16);
                                            _=R(E*k+b(R(E*Z+q*k,65535),16),4294967295);
                                            Z=nil;
                                            repeat
                                                g=_%4294967296;
                                                if g~=g then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=g-g%1;
                                            until true;
                                            O[4]=Z;
                                            O[6]=C(j[f+1],O[6]);
                                            g,_=O[6],R(224221977,4294967295);
                                            k,q,Z=R(g,4294967295),R(_,65535),T(_,16);
                                            E,g=R(k,65535),T(k,16);
                                            _=R(q*E+b(R(q*g+Z*E,65535),16),4294967295);
                                            g=nil;
                                            repeat
                                                q=_%4294967296;
                                                if q~=q then
                                                    g=0;
                                                    break;
                                                end;
                                                g=q-q%1;
                                            until true;
                                            O[6]=g;
                                            O[B[f+1]]=O[l[f]]+O[6];
                                            O[3]=O[F[f+2]]+O[4];
                                            f=f+3;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if y<47 then
                                if y<43 then
                                    if y<41 then
                                        O[2]=I[f+1];
                                        a=O[2];
                                        O[u[f+2]]=#O[u[f+1]];
                                        O[l[f+2]]=l[f+1];
                                        O[4]=1;
                                        O[F[f+1]]=j[f+2];
                                        f=B[f+2]-2+2;
                                    else
                                        if y~=42 then
                                            N+=X;
                                            t=if X<=0 then N>=m else N<=m;
                                            if t then
                                                O[F[f]]=N;
                                                f=l[f];
                                            else
                                                f=B[f];
                                            end;
                                        else
                                            f=if O[l[f]]~=O[B[f]]then F[f]else f;
                                        end;
                                    end;
                                else
                                    if y>=45 then
                                        if y~=46 then
                                            O[u[f+3]]=O[5]+O[6];
                                            O[4]=O[4]+O[5];
                                            local g,_=O[4];
                                            repeat
                                                local Z=g%4294967296;
                                                if Z~=Z then
                                                    _=0;
                                                    break;
                                                end;
                                                _=Z-Z%1;
                                            until true;
                                            O[4]=_;
                                            O[7]=O[2]+I[f];
                                            _,g=I[f+1],O[7];
                                            local Z,q=R(_,4294967295),R(g,4294967295);
                                            local E,k,d,w=R(Z,65535),T(Z,16),R(q,65535),T(q,16);
                                            Z=R(E*d+b(R(E*w+k*d,65535),16),4294967295);
                                            g=nil;
                                            repeat
                                                w=Z%4294967296;
                                                if w~=w then
                                                    g=0;
                                                    break;
                                                end;
                                                g=w-w%1;
                                            until true;
                                            O[6]=g;
                                            O[8]=I[f+2];
                                            a=O[u[f+2]];
                                            O[5]=u[f+1]+O[6];
                                            O[8]=e(G[f+3],O[F[f+3]]);
                                            _,q,d=F[f+1],j[f],O[8];
                                            E,w=R(q,4294967295),R(d,4294967295);
                                            k,Z,q,d=R(E,65535),T(E,16),R(w,65535),T(w,16);
                                            g=R(k*q+b(R(k*d+Z*q,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                d=g%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            O[_]=E;
                                            O[7]=R(j[f+2],O[7]);
                                            E,q=G[f+2],O[7];
                                            w,k=R(E,4294967295),R(q,4294967295);
                                            E,q,g,d=R(w,65535),T(w,16),R(k,65535),T(k,16);
                                            k=R(E*g+b(R(E*d+q*g,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                Z=k%4294967296;
                                                if Z~=Z then
                                                    E=0;
                                                    break;
                                                end;
                                                E=Z-Z%1;
                                            until true;
                                            O[7]=E;
                                            f=B[f+3]-3+3;
                                        else
                                            x,t=(C(l[f],(R(C(a,(R(T(a,29),7))),536870911)))),F[f]+1;
                                            for g=1,B[f],1 do
                                                x=R(C(x,(b(x,13))),536870911);
                                                x=C(x,(T(x,13)));
                                                x=R(C(x,(b(x,14))),536870911);
                                                F[t]=C(F[t],(R(T(x,0),127)));
                                                l[t]=C(l[t],(R(T(x,7),127)));
                                                B[t]=C(B[t],(R(T(x,14),127)));
                                                u[t]=C(u[t],(R(T(x,21),127)));
                                                t=t+1;
                                            end;
                                            u[f]=52;
                                        end;
                                    else
                                        if y==44 then
                                            O[u[f+2]]=C(O[5],G[f]);
                                            O[u[f+5]]=O[4]+O[5];
                                            O[3]=O[3]+O[4];
                                            O[2]=O[2]+O[u[f+1]];
                                            local g,_=O[u[f+4]];
                                            repeat
                                                local Z=g%4294967296;
                                                if Z~=Z then
                                                    _=0;
                                                    break;
                                                end;
                                                _=Z-Z%1;
                                            until true;
                                            O[2]=_;
                                            O[5]=O[u[f+3]]+G[f+1];
                                            _,g=I[f+3],f+4;
                                            local Z,q=O[F[g]],R(_,4294967295);
                                            local E,k,d=R(Z,4294967295),R(q,65535),T(q,16);
                                            q,g=R(E,65535),T(E,16);
                                            Z=R(k*q+b(R(k*g+d*q,65535),16),4294967295);
                                            k=nil;
                                            repeat
                                                d=Z%4294967296;
                                                if d~=d then
                                                    k=0;
                                                    break;
                                                end;
                                                k=d-d%1;
                                            until true;
                                            O[4]=k;
                                            O[F[f+2]]=j[f+3]+O[F[f]];
                                            O[6]=e(I[f+1],O[B[f+2]]);
                                            k,_,Z=F[f+5],G[f+4],O[6];
                                            E,g=R(_,4294967295),R(Z,4294967295);
                                            q,_,Z,d=R(E,65535),T(E,16),R(g,65535),T(g,16);
                                            E=R(q*Z+b(R(q*d+_*Z,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                Z=E%4294967296;
                                                if Z~=Z then
                                                    d=0;
                                                    break;
                                                end;
                                                d=Z-Z%1;
                                            until true;
                                            O[k]=d;
                                            t=V[l[f+3]];
                                            O[8]=t[6][t[5]];
                                            O[8]=O[1]+O[8];
                                            g,d=O[8];
                                            repeat
                                                E=g%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            O[1]=d;
                                            O[5]=R(G[f+5],O[l[f+2]]);
                                            Z,E=I[f+4],f+5;
                                            d,_=O[B[E]],R(Z,4294967295);
                                            q,E,Z=R(d,4294967295),R(_,65535),T(_,16);
                                            g,k=R(q,65535),T(q,16);
                                            d=R(E*g+b(R(E*k+Z*g,65535),16),4294967295);
                                            k=nil;
                                            repeat
                                                Z=d%4294967296;
                                                if Z~=Z then
                                                    k=0;
                                                    break;
                                                end;
                                                k=Z-Z%1;
                                            until true;
                                            O[5]=k;
                                            O[4]=O[4]+O[5];
                                            f=F[f+1]-5+5;
                                        else
                                            t=V[F[f]];
                                            O[6]=t[6][t[5]];
                                            O[6]=C(O[6],I[f]);
                                            t=V[l[f+1]];
                                            t[6][t[5]]=O[6];
                                            f=(if O[2]~=0 then B[f+1]-1 else f)+1;
                                        end;
                                    end;
                                end;
                            else
                                if y<50 then
                                    if y>=48 then
                                        if y==49 then
                                            f=l[f];
                                        else
                                            N,m,X,H,S=S[7],S[6],S[9],S[8],S[5];
                                            O[3]=#O[34];
                                            t=V[l[f+1]];
                                            t,O[2]=2,t[6][t[5]];
                                            O[u[f+1]]=O[1]+O[B[f]];
                                            local g,_=O[2];
                                            repeat
                                                local Z=g%4294967296;
                                                if Z~=Z then
                                                    _=0;
                                                    break;
                                                end;
                                                _=Z-Z%1;
                                            until true;
                                            O[1]=_;
                                            O[2]=1;
                                            O[4]=B[f+1];
                                            S,X,m={[6]=m,[5]=S,[7]=N,[8]=H,[9]=X},O[4]+0,O[3]+0;
                                            N=O[t]-X;
                                            f=l[f]-1+1;
                                        end;
                                    else
                                        O[2]=U[I[f]][j[f+1]];
                                        O[2]=O[2]();
                                        O[4]=V[F[f]];
                                        O[u[f+1]]=O[2]-O[4];
                                        f=(if 45<=O[l[f+1]]then f else B[f+1]-1)+1;
                                    end;
                                else
                                    if y>=52 then
                                        if y~=53 then
                                         else
                                            J=u[f+1];
                                            J=1;
                                            O[9]=P(O[9](o(O,10,12)));
                                            O[F[f+1]]=V[F[f]];
                                            O[8]=180187264;
                                            O[6],O[7]=O[2],O[11];
                                            t,x=l[f],B[f];
                                            M,i=t+J-1,t+x;
                                            W=O[i];
                                            L=W.n;
                                            h=x+L-1;
                                            W.n=h;
                                            n(W,1,L,x,W);
                                            n(O,t+1,i-1,1,W);
                                            x=P(O[t](o(W,1,W.n)));
                                            n(x,1,J,t,O);
                                            f=l[f+1]-1+1;
                                        end;
                                    else
                                        if y~=51 then
                                            f=if O[F[f]]~=l[f]then B[f]else f;
                                        else
                                            O[3]=O[3]+O[u[f+2]];
                                            local g,_=O[3];
                                            repeat
                                                local Z=g%4294967296;
                                                if Z~=Z then
                                                    _=0;
                                                    break;
                                                end;
                                                _=Z-Z%1;
                                            until true;
                                            O[3]=_;
                                            O[4]=G[f+2];
                                            a=O[4];
                                            O[u[f+3]]=O[2]+I[f];
                                            local Z,q,E=u[f+1],j[f+2],O[6];
                                            g,_=R(q,4294967295),R(E,4294967295);
                                            local k,d,w,Ap=R(g,65535),T(g,16),R(_,65535),T(_,16);
                                            E=R(k*w+b(R(k*Ap+d*w,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                Ap=E%4294967296;
                                                if Ap~=Ap then
                                                    q=0;
                                                    break;
                                                end;
                                                q=Ap-Ap%1;
                                            until true;
                                            O[Z]=q;
                                            O[4]=G[f]+O[5];
                                            O[l[f+3]]=e(j[f+3],O[6]);
                                            d,w=j[f],O[7];
                                            E,Z=R(d,4294967295),R(w,4294967295);
                                            k,w,q,d=R(E,65535),T(E,16),R(Z,65535),T(Z,16);
                                            E=R(k*q+b(R(k*d+w*q,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                w=E%4294967296;
                                                if w~=w then
                                                    d=0;
                                                    break;
                                                end;
                                                d=w-w%1;
                                            until true;
                                            O[5]=d;
                                            O[6]=C(I[f+2],O[6]);
                                            E,Ap=G[f+1],O[6];
                                            w,q=R(E,4294967295),R(Ap,4294967295);
                                            d,_,Z,E=R(w,65535),T(w,16),R(q,65535),T(q,16);
                                            k=R(d*Z+b(R(d*E+_*Z,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                Ap=k%4294967296;
                                                if Ap~=Ap then
                                                    E=0;
                                                    break;
                                                end;
                                                E=Ap-Ap%1;
                                            until true;
                                            O[6]=E;
                                            f=B[f+3]-3+3;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if y<13 then
                            if y<6 then
                                if y<3 then
                                    if y<1 then
                                        O[2]=V[B[f+1]][j[f]];
                                        f=(if O[u[f+1]]~=G[f]then l[f+1]-1 else f)+1;
                                    else
                                        if y==2 then
                                            f=B[f];
                                        else
                                            O[u[f+2]]=O[u[f+1]]+O[7];
                                            O[5]=O[5]+O[6];
                                            local g,_,Z=l[f],O[5];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[g]=Z;
                                            O[2]=O[2]+I[f+2];
                                            Z,_=O[2],R(484990742,4294967295);
                                            local q,E,k=R(Z,4294967295),R(_,65535),T(_,16);
                                            g,_=R(q,65535),T(q,16);
                                            Z=R(E*g+b(R(E*_+k*g,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                E=Z%4294967296;
                                                if E~=E then
                                                    q=0;
                                                    break;
                                                end;
                                                q=E-E%1;
                                            until true;
                                            O[7]=q;
                                            O[6]=I[f+1]+O[7];
                                            O[F[f+1]]=e(G[f+1],O[2]);
                                            _,g=j[f],O[8];
                                            Z,E=R(_,4294967295),R(g,4294967295);
                                            g,k,q,_=R(Z,65535),T(Z,16),R(E,65535),T(E,16);
                                            E=R(g*q+b(R(g*_+k*q,65535),16),4294967295);
                                            k=nil;
                                            repeat
                                                g=E%4294967296;
                                                if g~=g then
                                                    k=0;
                                                    break;
                                                end;
                                                k=g-g%1;
                                            until true;
                                            O[7]=k;
                                            O[2]=R(j[f+2],O[2]);
                                            g,q=G[f+2],O[B[f]];
                                            k,_=R(g,4294967295),R(q,4294967295);
                                            Z,g,E,q=R(k,65535),T(k,16),R(_,65535),T(_,16);
                                            k=R(Z*E+b(R(Z*q+g*E,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                g=k%4294967296;
                                                if g~=g then
                                                    E=0;
                                                    break;
                                                end;
                                                E=g-g%1;
                                            until true;
                                            O[2]=E;
                                            O[2]=O[7]+O[2];
                                            O[2]=O[6]+O[2];
                                            E,_=O[2];
                                            repeat
                                                k=E%4294967296;
                                                if k~=k then
                                                    _=0;
                                                    break;
                                                end;
                                                _=k-k%1;
                                            until true;
                                            O[2]=_;
                                            f+=2;
                                        end;
                                    end;
                                else
                                    if y<4 then
                                        O[B[f]]=a;
                                    else
                                        if y==5 then
                                            t=V[l[f+2]];
                                            O[2]=t[6][t[5]];
                                            O[u[f+2]]=O[2]+u[f+1];
                                            t=V[F[f]];
                                            t[6][t[5]]=O[l[f+1]];
                                            t=V[l[f]];
                                            O[2]=t[6][t[5]];
                                            O[B[f]]=O[2]%2609;
                                            t=V[F[f+2]];
                                            O[6]=t[6][t[5]];
                                            O[6]=O[6]+158936113;
                                            f=(if O[6]~=B[f+1]then B[f+2]-2 else f)+2;
                                        else
                                            local g,_=j[f+3],O[9];
                                            local Z,q=R(g,4294967295),R(_,4294967295);
                                            local E,k,d,w=R(Z,65535),T(Z,16),R(q,65535),T(q,16);
                                            Z=R(E*d+b(R(E*w+k*d,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                _=Z%4294967296;
                                                if _~=_ then
                                                    E=0;
                                                    break;
                                                end;
                                                E=_-_%1;
                                            until true;
                                            O[8]=E;
                                            O[2]=C(107771631,O[2]);
                                            d,E=I[f+3],f+1;
                                            k,Z=O[u[E]],R(d,4294967295);
                                            w,_,q=R(k,4294967295),R(Z,65535),T(Z,16);
                                            k,E=R(w,65535),T(w,16);
                                            d=R(_*k+b(R(_*E+q*k,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                g=d%4294967296;
                                                if g~=g then
                                                    E=0;
                                                    break;
                                                end;
                                                E=g-g%1;
                                            until true;
                                            O[2]=E;
                                            O[2]=O[8]+O[u[f+3]];
                                            O[2]=O[7]+O[2];
                                            _,Z,d=u[f+2],O[2];
                                            repeat
                                                E=Z%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            O[_]=d;
                                            O[F[f+2]]=O[6]*67108864;
                                            O[2]=O[6]+O[2];
                                            O[2]=O[F[f+1]]/I[f];
                                            O[l[f+1]]=F[f]+O[2];
                                            O[4]=O[4]-l[f+2];
                                            O[B[f+2]]=2^O[B[f+1]];
                                            f=l[f+3]-3+3;
                                        end;
                                    end;
                                end;
                            else
                                if y<9 then
                                    if y<7 then
                                        i,N,m,J,X,H,S=5,S[7],S[6],1,S[9],S[8],S[5];
                                        O[8]=U[j[f]][I[f]];
                                        O[2]=U[j[f+1]][I[f+2]];
                                        O[7]=16;
                                        O[5]=O[2];
                                        t=u[f+1];
                                        M,x=t+u[f+2],2;
                                        O[t]=P(O[t](o(O,t+1,M)));
                                        M,O[3],t,O[4]=3,O[8],3,O[6];
                                        W=O[i];
                                        L=W.n;
                                        h=x+L-1;
                                        W.n=h;
                                        n(W,1,L,x,W);
                                        n(O,4,4,1,W);
                                        x=P(O[t](o(W,1,W.n)));
                                        n(x,1,J,t,O);
                                        O[l[f+1]]=C(O[1],G[f]);
                                        O[2]=V[l[f+2]];
                                        O[F[f+2]]=16;
                                        O[9]=O[2];
                                        f=B[f+1]-2+2;
                                    else
                                        if y==8 then
                                            x,t=l[f],B[f]+1;
                                            for g=1,F[f],1 do
                                                x=R(C(x,(b(x,13))),536870911);
                                                x=C(x,(T(x,13)));
                                                x=R(C(x,(b(x,14))),536870911);
                                                F[t]=C(F[t],(R(T(x,0),127)));
                                                l[t]=C(l[t],(R(T(x,7),127)));
                                                B[t]=C(B[t],(R(T(x,14),127)));
                                                u[t]=C(u[t],(R(T(x,21),127)));
                                                t=t+1;
                                            end;
                                            u[f]=52;
                                        else
                                            O[2]=U[I[f]];
                                            O[2]=O[2](O[36]);
                                            f=if O[2]~=j[f]then l[f]else f;
                                        end;
                                    end;
                                else
                                    if y<11 then
                                        if y==10 then
                                            O[10]=U[G[f+1]][G[f+3]];
                                            O[u[f+4]]=U[j[f]][G[f]];
                                            O[4]=u[f+6];
                                            t=u[f+2];
                                            O[t],O[t+1]=O[u[f+1]],O[6];
                                            t=u[f+3];
                                            O[t]=O[t](O[t+1],O[t+2]);
                                            x=O[35];
                                            O[4]=x;
                                            O[3]=x[I[f]];
                                            O[7],O[8]=O[u[f+5]],O[4];
                                            t=F[f+6];
                                            M,x=t+2,2;
                                            O[t]=P(O[t](o(O,t+1,M)));
                                            O[3],t,O[4]=O[10],3,O[l[f+4]];
                                            O[5]=O[7];
                                            W=O[5];
                                            L=W.n;
                                            W.n=x+L-1;
                                            n(W,1,L,x,W);
                                            n(O,4,4,1,W);
                                            h=P(O[t](o(W,1,W.n)));
                                            n(h,1,1,t,O);
                                            O[6]=O[l[f+2]];
                                            O[F[f+5]]=a;
                                            O[B[f+3]]=C(O[F[f+4]],I[f+6]);
                                            O[7]=V[l[f+6]];
                                            O[4]=7;
                                            O[2],O[3]=O[B[f+2]],O[11];
                                            t=F[f+1];
                                            O[t]=O[t](O[t+1],O[t+2],O[t+3]);
                                            O[3]=a;
                                            O[5]=O[3]-j[f+3];
                                            O[7]=V[B[f+4]];
                                            O[3],O[4]=O[7],O[2];
                                            t=F[f+2];
                                            x,J,M,i=O[t],O[t+1],O[t+2],O[t+3];
                                            O[t]=x(J,M,i);
                                            O[11]=O[3];
                                            N+=X;
                                            t=if X<=0 then N>=m else N<=m;
                                            if t then
                                                O[9]=N;
                                                f=B[f+1]-6;
                                            else
                                                f=B[f+5]-6;
                                            end;
                                            f=f+6;
                                        else
                                            O[u[f+1]]=V[B[f]];
                                            O[2](G[f+1]);
                                            f=B[f+1]-1+1;
                                        end;
                                    else
                                        if y~=12 then
                                            t=V[F[f]];
                                            O[l[f]]=t[6][t[5]];
                                            O[4]=not O[2];
                                        else
                                            a=O[B[f]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local g;
                            if y>=20 then
                                if y>=23 then
                                    if y<25 then
                                        if y==24 then
                                            O[u[f+1]]=V[l[f]];
                                            O[2](j[f+1]);
                                            f=B[f]-1+1;
                                        else
                                            x,t=34,{...};
                                            n(t,1,3,x,O);
                                            O[1]=C(G[f],j[f+1]);
                                            O[2]=A[u[f+2]];
                                            O[3]=A[81];
                                            O[4]=A[124];
                                            O[u[f+1]]=A[43];
                                            O[6]=A[14];
                                            local _,Z=O[2];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[2]=Z;
                                            O[2]=C(O[F[f]],G[f+1]);
                                            local _,q,E=B[f+2],O[3];
                                            repeat
                                                Z=q%4294967296;
                                                if Z~=Z then
                                                    E=0;
                                                    break;
                                                end;
                                                E=Z-Z%1;
                                            until true;
                                            O[_]=E;
                                            O[B[f]]=C(O[B[f+1]],G[f+2]);
                                            f=F[f+2]-2+2;
                                        end;
                                    else
                                        if y~=26 then
                                            t=2;
                                            O[11]=j[f];
                                            g=S;
                                            S,X,m={[6]=m,[5]=g,[7]=N,[8]=H,[9]=X},O[4]+0,O[3]+0;
                                            N=O[t]-X;
                                            f=B[f];
                                        else
                                            t=V[l[f]];
                                            O[2]=t[6][t[5]];
                                            O[2]=O[2]+351662081;
                                            O[2]=O[2]==69672489;
                                            f=if O[2]then F[f]else B[f];
                                        end;
                                    end;
                                else
                                    if y<21 then
                                        f=B[f];
                                    else
                                        if y~=22 then
                                            t=V[l[f]];
                                            O[2]=t[6][t[5]];
                                            f=if O[2]<2726 then f else F[f];
                                        else
                                            O[2]=C(O[2],I[f+1]);
                                            local _,Z,q=u[f+1],O[3];
                                            repeat
                                                local E=Z%4294967296;
                                                if E~=E then
                                                    q=0;
                                                    break;
                                                end;
                                                q=E-E%1;
                                            until true;
                                            O[_]=q;
                                            O[3]=C(O[3],G[f]);
                                            f=F[f+1]-1+1;
                                        end;
                                    end;
                                end;
                            else
                                if y<16 then
                                    if y<14 then
                                        local _,Z,q=B[f],l[f],Y[4];
                                        local E=C(q[_],102499434);
                                        q[_]=E;
                                        q,_=Y[7],E+1;
                                        E=K(q,_);
                                        local k,d;
                                        if E<128 then
                                            k,d=E,_+1;
                                        else
                                            local w=K(q,_+1);
                                            if w<128 then
                                                k,d=(E-128)*128+w,_+2;
                                            else
                                                local Ap=K(q,_+2);
                                                if Ap<128 then
                                                    k,d=(E-128)*16384+(w-128)+Ap*128,_+3;
                                                else
                                                    local up=K(q,_+3);
                                                    k,d=(E-128)*128+(w-128)*2097152+(Ap-128)*16384+up%128+(up-up%128)*2097152,_+4;
                                                end;
                                            end;
                                        end;
                                        _,E=Z*16843009,d+k;
                                        local w=E-k%4;
                                        for k=d,w-1,4 do
                                            z(q,k,(C(Q(q,k),_)));
                                        end;
                                        for _=w,E-1,1 do
                                            c(q,_,(C(K(q,_),Z)));
                                        end;
                                        B[f]=50;
                                        l[f]=83;
                                        F[f]=161;
                                        u[f]=52;
                                    else
                                        if y~=15 then
                                            O[5]=U[I[f]];
                                            O[2]=A[58];
                                            O[3]=A[81];
                                            O[4]=A[124];
                                            O[6]=A[43];
                                            O[l[f]]=A[F[f]];
                                            local _,Z=O[2];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[2]=Z;
                                        else
                                            O[2]=O[2]+O[3];
                                            O[2]=G[f+1]+O[2];
                                            local _,Z=O[4];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[3]=Z;
                                            O[3]=C(O[u[f+1]],j[f+1]);
                                            _,Z=O[l[f]];
                                            repeat
                                                local q=_%4294967296;
                                                if q~=q then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=q-q%1;
                                            until true;
                                            O[4]=Z;
                                            O[4]=C(O[4],I[f+1]);
                                            Z,_=O[B[f]];
                                            repeat
                                                local q=Z%4294967296;
                                                if q~=q then
                                                    _=0;
                                                    break;
                                                end;
                                                _=q-q%1;
                                            until true;
                                            O[5]=_;
                                            O[F[f]]=a;
                                            O[6]=O[6]==147168656;
                                            f+=1;
                                        end;
                                    end;
                                else
                                    if y>=18 then
                                        if y~=19 then
                                            O[7],O[8]=u[f+1],l[f+1];
                                            t=7;
                                            O[B[f]]=1;
                                            g=S;
                                            S,X,m={[6]=m,[5]=g,[7]=N,[8]=H,[9]=X},O[9]+0,O[8]+0;
                                            N=O[t]-X;
                                            f=F[f]-1+1;
                                        else
                                            N,m,X,H,S=S[7],S[6],S[9],S[8],S[5];
                                            f=B[f];
                                        end;
                                    else
                                        if y~=17 then
                                            O[5]=O[u[f+1]]*67108864;
                                            O[2]=O[5]+O[2];
                                            O[2]=O[u[f+2]]/G[f];
                                            O[2]=l[f+2]+O[2];
                                            O[4]=O[F[f]]-B[f+1];
                                            O[4]=2^O[4];
                                            O[2]=O[F[f+2]]*O[4];
                                            O[3]=2*O[3];
                                            O[3]=1-O[F[f+1]];
                                            O[2]=O[3]*O[B[f]];
                                            f=l[f+1]-2+2;
                                        else
                                            O[u[f+2]]=O[u[f+1]]*O[4];
                                            O[3]=B[f]*O[3];
                                            O[3]=B[f+1]-O[3];
                                            O[F[f+2]]=O[3]*O[2];
                                            t=l[f+1];
                                            O[t],t,O[t+1]=O[F[f]],2,O[36];
                                            x,J,M=O[t],O[3],O[4];
                                            O[t]=x(J,M);
                                            O[3]=I[f+2];
                                            a=O[F[f+1]];
                                            f=(if O[2]then l[f+2]-2 else l[f]-2)+2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            else
                a,f=p,D;
            end;
            local I;
            if v==103 then
                I=v;
                while true do
                    local D=B[f];
                    if D<34 then
                        if D<17 then
                            if D<8 then
                                if D>=4 then
                                    if D>=6 then
                                        if D==7 then
                                            t=F[f];
                                            O[t],O[t+1]=O[u[f]],O[l[f]];
                                        else
                                            O[F[f]]=u[f]+O[l[f]];
                                        end;
                                    else
                                        if D==5 then
                                            O[F[f]]=O[u[f]](O[l[f]]);
                                        else
                                            x,t=(C(l[f],(R(C(a,(R(T(a,29),7))),536870911)))),u[f]+1;
                                            for p=1,F[f],1 do
                                                x=R(C(x,(b(x,13))),536870911);
                                                x=C(x,(T(x,13)));
                                                x=R(C(x,(b(x,14))),536870911);
                                                u[t]=C(u[t],(R(T(x,0),127)));
                                                l[t]=C(l[t],(R(T(x,7),127)));
                                                F[t]=C(F[t],(R(T(x,14),127)));
                                                B[t]=C(B[t],(R(T(x,21),127)));
                                                t=t+1;
                                            end;
                                            B[f]=23;
                                        end;
                                    end;
                                else
                                    if D<2 then
                                        if D==1 then
                                            local p,y,g=F[f],l[f],Y[4];
                                            local _=C(g[p],102499434);
                                            g[p]=_;
                                            g,p=Y[7],_+1;
                                            _=K(g,p);
                                            local Y,Z;
                                            if _<128 then
                                                Y,Z=_,p+1;
                                            else
                                                local q=K(g,p+1);
                                                if q<128 then
                                                    Y,Z=(_-128)*128+q,p+2;
                                                else
                                                    local E=K(g,p+2);
                                                    if E<128 then
                                                        Y,Z=(_-128)*16384+(q-128)+E*128,p+3;
                                                    else
                                                        local k=K(g,p+3);
                                                        Y,Z=(_-128)*128+(q-128)*2097152+(E-128)*16384+k%128+(k-k%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            _,p=y*16843009,Z+Y;
                                            local q=p-Y%4;
                                            for Y=Z,q-1,4 do
                                                z(g,Y,(C(Q(g,Y),_)));
                                            end;
                                            for Y=q,p-1,1 do
                                                c(g,Y,(C(K(g,Y),y)));
                                            end;
                                            F[f]=236;
                                            l[f]=80;
                                            u[f]=2;
                                            B[f]=23;
                                        else
                                            O[u[f]][O[F[f]]]=O[l[f]];
                                        end;elseif D~=3 then
                                        O[u[f]]=O[F[f]]*O[l[f]];
                                    else
                                        local Y,p,K=F[f],u[f],O[l[f]];
                                        local z,Q=R(p,4294967295),R(K,4294967295);
                                        local c,y,g,_=R(z,65535),T(z,16),R(Q,65535),T(Q,16);
                                        K=R(c*g+b(R(c*_+y*g,65535),16),4294967295);
                                        p=nil;
                                        repeat
                                            y=K%4294967296;
                                            if y~=y then
                                                p=0;
                                                break;
                                            end;
                                            p=y-y%1;
                                        until true;
                                        O[Y]=p;
                                    end;
                                end;
                            else
                                if D>=12 then
                                    if D<14 then
                                        if D==13 then
                                            O[F[f]]=O[l[f]]%u[f];
                                        else
                                            O[F[f]]=u[f]-O[l[f]];
                                        end;elseif D<15 then
                                        O[u[f]]=O[l[f]]-F[f];elseif D~=16 then
                                        O[l[f]]=C(r[f],O[F[f]]);
                                    else
                                        O[u[f]]=O[l[f]]+F[f];
                                    end;
                                else
                                    if D>=10 then
                                        if D~=11 then
                                            local Y,p,K=F[f],O[l[f]];
                                            repeat
                                                local z=p%4294967296;
                                                if z~=z then
                                                    K=0;
                                                    break;
                                                end;
                                                K=z-z%1;
                                            until true;
                                            O[Y]=K;
                                        else
                                            f=if O[F[f]]then l[f]else u[f];
                                        end;
                                    else
                                        if D~=9 then
                                            O[F[f]]=V[u[f]];
                                        else
                                            O[l[f]]=not O[u[f]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=25 then
                                if D<29 then
                                    if D>=27 then
                                        if D==28 then
                                            O[u[f]]=O[l[f]]//F[f];
                                        else
                                            O[l[f]]=O[F[f]]~=O[u[f]];
                                        end;elseif D==26 then
                                        O[F[f]]=e(l[f],O[u[f]]);
                                    else
                                        O[u[f]]=R(G[f],O[F[f]]);
                                    end;
                                else
                                    if D<31 then
                                        if D==30 then
                                            O[l[f]]=C(j[f],r[f]);
                                        else
                                            t,x,J=u[f],F[f],l[f];
                                            M,i=t+J-1,t+x;
                                            W=O[i];
                                            L=W.n;
                                            h=x+L-1;
                                            W.n=h;
                                            n(W,1,L,x,W);
                                            n(O,t+1,i-1,1,W);
                                            s=P(O[t](o(W,1,W.n)));
                                            n(s,1,J,t,O);
                                        end;
                                    else
                                        if D<32 then
                                            O[u[f]]=G[f]+O[F[f]];
                                        else
                                            if D~=33 then
                                                t,x,J,M=l[f],u[f],F[f],C(a,R(T(a,14),262143),(R(T(a,28),15)));
                                                i=J<2097152 and 7 or 14;
                                                W,L=R(J,b(1,i)-1),T(J,i);
                                                u[f]=C(x,44,(R(M,127)));
                                                F[f]=C(W,63,(R(T(M,14),127)));
                                                B[f]=C(L,105,(R(T(M,21),127)));
                                                l[f]=C(t,54,(R(T(M,7),127)));
                                                f=f-1;
                                            else
                                                O[l[f]]=C(O[F[f]],u[f]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D>=21 then
                                    if D<23 then
                                        if D==22 then
                                            O[F[f]]=O[l[f]]+r[f];
                                        else
                                            O[l[f]]=A[F[f]];
                                        end;
                                    else
                                        if D==24 then
                                            t,x,J=u[f],l[f],F[f];
                                            M,i,W=t+J-1,t+x,P(O[t](o(O,t+1,t+x)));
                                            n(W,1,J,t,O);
                                        else
                                        end;
                                    end;
                                else
                                    if D>=19 then
                                        if D==20 then
                                            O[u[f]]=C(O[F[f]],O[l[f]]);
                                        else
                                            f=if O[l[f]]~=j[f]then u[f]else f;
                                        end;
                                    else
                                        if D~=18 then
                                            O[F[f]]=a;
                                        else
                                            t,x,J=F[f],u[f],l[f];
                                            M=O[t];
                                            n(O,t+1,t+x,J+1,M);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if D<51 then
                            if D>=42 then
                                if D>=46 then
                                    if D<48 then
                                        if D~=47 then
                                            O[u[f]]=O[l[f]]%O[F[f]];
                                        else
                                            local A,Y,h=F[f],G[f],O[u[f]];
                                            local p,K=R(Y,4294967295),R(h,4294967295);
                                            local Y,z,Q,c=R(p,65535),T(p,16),R(K,65535),T(K,16);
                                            K=R(Y*Q+b(R(Y*c+z*Q,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                h=K%4294967296;
                                                if h~=h then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=h-h%1;
                                            until true;
                                            O[A]=Q;
                                        end;
                                    else
                                        if D<49 then
                                            t,x,J,M=l[f],u[f],C(a,R(T(a,14),262143),(R(T(a,28),15))),F[f];
                                            i=x<16384 and 7 or(x<2097152 and 14 or 21);
                                            W,L=R(x,b(1,i)-1),T(x,i);
                                            B[f]=C(L,62,(R(T(J,21),127)));
                                            l[f]=C(t,66,(R(T(J,7),127)));
                                            F[f]=C(M,13,(R(T(J,14),127)));
                                            u[f]=C(W,51,(R(J,127)));
                                            f=f-1;
                                        else
                                            if D~=50 then
                                                O[l[f]]=U[r[f]][j[f]];
                                            else
                                                O[u[f]]=O[l[f]]+O[F[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=44 then
                                        if D~=45 then
                                            x,t=l[f],F[f]+1;
                                            for A=1,u[f],1 do
                                                x=R(C(x,(b(x,13))),536870911);
                                                x=C(x,(T(x,13)));
                                                x=R(C(x,(b(x,14))),536870911);
                                                u[t]=C(u[t],(R(T(x,0),127)));
                                                l[t]=C(l[t],(R(T(x,7),127)));
                                                F[t]=C(F[t],(R(T(x,14),127)));
                                                B[t]=C(B[t],(R(T(x,21),127)));
                                                t=t+1;
                                            end;
                                            B[f]=23;
                                        else
                                            a=O[F[f]];
                                        end;
                                    else
                                        if D~=43 then
                                            O[l[f]]=O[F[f]]==u[f];
                                        else
                                            t=l[f];
                                            O[t],O[t+1]=r[f],j[f];
                                        end;
                                    end;
                                end;
                            else
                                if D>=38 then
                                    if D>=40 then
                                        if D~=41 then
                                            t,x,J=u[f],l[f],F[f];
                                            M=t+x;
                                            O[t]=P(O[t](o(O,t+1,M)));
                                        else
                                            t,x={...},F[f];
                                            n(t,1,l[f],x,O);
                                        end;
                                    else
                                        if D==39 then
                                            O[l[f]]=u[f]^O[F[f]];
                                        else
                                            O[l[f]]=C(O[u[f]],j[f]);
                                        end;
                                    end;
                                else
                                    if D<36 then
                                        if D~=35 then
                                            t=u[f];
                                            x,J,M=O[t],O[t+1],O[t+2];
                                            O[t]=x(J,M);
                                        else
                                            O[F[f]]=l[f];
                                        end;
                                    else
                                        if D~=37 then
                                            t,x=l[f],O[F[f]];
                                            O[t+1]=x;
                                            O[t]=x[r[f]];
                                        else
                                            f=F[f];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=59 then
                                if D<63 then
                                    if D<61 then
                                        if D~=60 then
                                            O[l[f]]=O[F[f]];
                                        else
                                            O[u[f]]=O[F[f]]*l[f];
                                        end;
                                    else
                                        if D~=62 then
                                            S,t={[6]=m,[5]=S,[7]=N,[8]=H,[9]=X},F[f];
                                            X,m=O[t+2]+0,O[t+1]+0;
                                            N=O[t]-X;
                                            f=l[f];
                                        else
                                            O[u[f]]=e(G[f],O[F[f]]);
                                        end;
                                    end;
                                else
                                    if D>=65 then
                                        if D<66 then
                                            N+=X;
                                            t=if X<=0 then N>=m else N<=m;
                                            if t then
                                                O[F[f]]=N;
                                                f=l[f];
                                            else
                                                f=u[f];
                                            end;
                                        else
                                            if D~=67 then
                                                O[l[f]]=O[F[f]]-r[f];
                                            else
                                                O[l[f]]=O[F[f]][O[u[f]]];
                                            end;
                                        end;
                                    else
                                        if D~=64 then
                                            t=V[F[f]];
                                            O[l[f]]=t[6][t[5]];
                                        else
                                            O[u[f]]=O[l[f]]/j[f];
                                        end;
                                    end;
                                end;
                            else
                                local A=f;
                                if D>=55 then
                                    if D>=57 then
                                        if D==58 then
                                            O[F[A]]=C(u[A],O[l[A]]);
                                        else
                                            O[F[A]]=U[G[A]];
                                        end;elseif D==56 then
                                        O[u[A]]=j[A];
                                    else
                                        I=l[A];
                                        f=F[A]+1;
                                        break;
                                    end;
                                else
                                    if D<53 then
                                        if D~=52 then
                                            O[u[A]]=#O[l[A]];
                                        else
                                            O[l[A]]=F[A]*O[u[A]];
                                        end;
                                    else
                                        if D~=54 then
                                            N,m,X,H=S[7],S[6],S[9],S[8];
                                            S=S[5];
                                        else
                                            O[F[A]]={};
                                        end;
                                    end;
                                end;
                                f=A;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            else
                I=v;
            end;
            if I==160 then
                while true do
                    s=u[f];
                    if s<6 then
                        if s<3 then
                            if s>=1 then
                                if s~=2 then
                                    x,t=B[f],F[f]+1;
                                    for A=1,l[f],1 do
                                        x=R(C(x,(b(x,13))),536870911);
                                        x=C(x,(T(x,13)));
                                        x=R(C(x,(b(x,14))),536870911);
                                        B[t]=C(B[t],(R(T(x,0),127)));
                                        F[t]=C(F[t],(R(T(x,7),127)));
                                        l[t]=C(l[t],(R(T(x,14),127)));
                                        u[t]=C(u[t],(R(T(x,21),127)));
                                        t=t+1;
                                    end;
                                    u[f]=9;
                                else
                                    f=l[f];
                                end;
                            else
                                O[2]=U[j[f]][G[f]];
                                return O[2](O[8]);
                            end;
                        else
                            if s>=4 then
                                if s==5 then
                                    f=l[f];
                                else
                                    N,m,X,H,S=S[7],S[6],S[9],S[8],S[5];
                                    f=F[f];
                                end;
                            else
                                N+=X;
                                t=if X<=0 then N>=m else N<=m;
                                if t then
                                    O[F[f]]=N;
                                    f=l[f];
                                else
                                    f=B[f];
                                end;
                            end;
                        end;
                    else
                        if s<9 then
                            if s>=7 then
                                if s==8 then
                                    t,x,J,M=l[f],B[f],F[f],C(a,R(T(a,14),262143),(R(T(a,28),15)));
                                    i=J<16384 and 7 or(J<2097152 and 14 or 21);
                                    W,L=T(J,i),R(J,b(1,i)-1);
                                    u[f]=C(W,97,(R(T(M,21),127)));
                                    l[f]=C(t,122,(R(T(M,14),127)));
                                    B[f]=C(x,119,(R(M,127)));
                                    F[f]=C(L,19,(R(T(M,7),127)));
                                    f=f-1;
                                else
                                    O[2]=V[l[f+1]];
                                    O[2](G[f]);
                                    t=V[B[f+1]];
                                    O[2]=t[6][t[5]];
                                    O[2]=O[2]==139960805;
                                    f=(if O[u[f+1]]then F[f+1]-1 else B[f]-1)+1;
                                end;
                            else
                                O[2]=V[B[f]];
                                O[2](j[f]);
                                f=l[f];
                            end;
                        else
                            if s>=10 then
                                if s~=11 then
                                    O[2]=l[f];
                                    t=2;
                                    O[3]=224;
                                    O[4]=1;
                                    S,X,m={[6]=m,[5]=S,[7]=N,[8]=H,[9]=X},O[4]+0,O[3]+0;
                                    N=O[t]-X;
                                    f=B[f];
                                else
                                    x,t=(C(F[f],(R(C(a,(R(T(a,29),7))),536870911)))),B[f]+1;
                                    for A=1,l[f],1 do
                                        x=R(C(x,(b(x,13))),536870911);
                                        x=C(x,(T(x,13)));
                                        x=R(C(x,(b(x,14))),536870911);
                                        B[t]=C(B[t],(R(T(x,0),127)));
                                        F[t]=C(F[t],(R(T(x,7),127)));
                                        l[t]=C(l[t],(R(T(x,14),127)));
                                        u[t]=C(u[t],(R(T(x,21),127)));
                                        t=t+1;
                                    end;
                                    u[f]=9;
                                end;
                            else
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            end;
        end;
    end;
end,[10]=buffer.writei32,[80]=function(A,A,A,A)
    return function(A,A,u)
        local u=A[1];
        local I=A[2];
        return function()
            local A=0;
            while true do
                if A<=0 then
                    u[6][u[5]]=u[6][u[5]]-u[6][u[5]]%2+1;
                    I[6][I[5]],A=(504595*I[6][I[5]]+134960127)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,Yq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f)
    if r<=16 then
        j(D,l,(Y(f,F,B)));
        local r,Y=A.oU[v],8;
        local j,F,D=A[36],A.TU,A[25](u,Y+I);
        j(F,Y,(A[126](A.qU[r],B,D)));
        D,F=A.oU[r],A.TU;
        j,Y,r=A[89](F,G),A[89](F,4),A[89](F,8);
        return 192,I,B,(A[3246](j,Y,r));
    else
        local I=B+1;
        local r,Y,Y=A[41](u,I),1+I,2+B;
        I=A[41](u,Y);
        return 128>I and 6 or 88,r,Y,I;
    end;
end,sq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if F<=236 then
        if F<=235 then
            local f=A[41](G,0);
            return 128>f and 244 or 189,nil,f,j,Y;
        else
            local f,X,s,J=A[41](G,j+3),(Y-128)*128,2097152*(B-128),16384*(l-128);
            local B=s+(f%128+(f-f%128)*2097152+(X+J));
            return 226,I,u,j+4,B;
        end;elseif F<=237 then
        local B=A[41](G,1+I);
        return B<128 and 54 or 58,I,u,B,Y;
    else
        v[r]=D;
        return 185,I,u,j,Y;
    end;
end,[12]=select,[46]=assert,tt=function(A,u,I,r,Y,G,j,B,F,D)
    if j<=199 then
        if j<=198 then
            local v=A[41](r,2+B);
            if 128>v then
                return 40,v,u,Y;
            else
                return 173,r,v,Y;
            end;
        else
            local A,B=16384*(u-128),G-128;
            local G=128*F+(A+B);
            return 103,r+3,G,Y;
        end;elseif j<=200 then
        local A,G,j=I[5],I[4],I[1];
        local B,F=A+G,G<=0;
        G,A=B>=j,B<=j;
        j=F and G or not F and A;
        I[5]=B;
        if j then
            return 159,r,u,B;
        else
            return 22,r,u,Y;
        end;
    else
        return 54>=D and 111 or 49,r,u,Y;
    end;
end,[70]=setmetatable,e=function(A,u,I,r,Y,G,j,B)
    if r<=41 then
        if r<=40 then
            return 240,B,j+1,Y,u,G;
        else
            local F=A[41](I,2+Y);
            return 128>F and 197 or 147,B,j,Y,u,F;
        end;elseif r<=42 then
        local r=A[41](I,Y+2);
        return r<128 and 81 or 181,B,j,Y,r,G;
    else
        local A=(Y-128)*128+u;
        return 239,2+B,j,A,u,G;
    end;
end,[17]=coroutine.running,[50]=string.sub,jt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if G<=78 then
        if G<=77 then
            return 130,1+f,r,B,F,X,l,j,D,I,Y,v;
        else
            local s,J,x=r+1,93,181;
            local t,m=0,(x+(220+B)%256*J)%256;
            return 164,s,220,J,F,x,t,m,A[54],A.TU,A[41](u,s+t),A[126];
        end;elseif G<=79 then
        local G=A[41](u,r);
        return 128>G and 194 or 69,f,r,B,G,X,l,j,D,I,Y,v;
    else
        return 170,f,r,B+1,F,X,l,j,D,I,Y,v;
    end;
end,[102]=UDim.new,yt=function(A,u,I,r,Y,G,j,B,F,D)
    if I<=165 then
        local v=A[41](D,2+j);
        if v<128 then
            return 211,r,j,B,v,G;
        else
            return 19,r,j,B,D,v;
        end;elseif I<=166 then
        local I=A[41](D,2+F);
        return 128>I and 82 or 153,r,j,I,D,G;
    else
        local A,I=r[1],Y(u);
        B[j]=I;
        return 192,A,I,B,D,G;
    end;
end,[69]=coroutine.create,WU=getfenv(),Qt=function(A,u,I,r,Y,G,j,B)
    if I<=182 then
        local F,D,v=j[5],j[4],j[1];
        local l,f=F+D,D<=0;
        F,D=l>=v,l<=v;
        v=f and F or not f and D;
        j[5]=l;
        if v then
            return 86,l,u;
        else
            return 172,G,u;
        end;elseif I<=183 then
        local I=A[41](Y,r+1);
        return I>=128 and 193 or 189,I,u;
    else
        local u=A[41](B,Y+1);
        return 128>u and 102 or 87,G,u;
    end;
end,z=function(A,u,I,r,Y,G,j,B,F,D,v)
    if B<=70 then
        if B<=69 then
            u[r]=v;
            return 9,D,Y,G,F;
        else
            local u,r,v=16384*(D-128),Y-128,I*128;
            return 203,v+(u+r),3,G,F;
        end;elseif B<=71 then
        local u=A[41](j,Y);
        return u>=128 and 258 or 180,D,Y,u,F;
    else
        local u=A[41](j,Y+1);
        return 128<=u and 148 or 199,D,Y,G,u;
    end;
end,g=function(A,u,I,r,Y,G,j)
    if u<=74 then
        if u<=73 then
            return 213,I,j+1,G,r;
        else
            local B=A[41](Y,j);
            return B<128 and 4 or 231,B,j,G,r;
        end;elseif u<=75 then
        local u=A[41](Y,j+2);
        return u>=128 and 243 or 250,I,j,u,r;
    else
        local u=A[41](Y,I+1);
        return 128>u and 115 or 23,I,j,G,u;
    end;
end,ct=function(A,u,I,r,Y,G,j,B,F)
    if B<=137 then
        if B<=135 then
            local D=A[41](G,u+1);
            if 128>D then
                return 180,r,Y,D,I,F;
            else
                return 165,r,Y,G,D,F;
            end;elseif B<=136 then
            local u=A.C;
            if Y>0 then
                return 107,r,Y,G,I,F;
            else
                return 148,r,u,G,I,F;
            end;
        else
            local u=(Y-128)*128+I;
            return 157,r+2,u,G,I,F;
        end;elseif B<=138 then
        return 139~=I and 46 or 14,r,Y,G,I,F;elseif B<=139 then
        local u,B=(I-1)*3,A[41](j,G);
        return B<128 and 92 or 184,r,Y,G,u,B;
    else
        return I<=217 and 53 or 28,r,Y,G,I,F;
    end;
end,G=function(A,u,I,r,Y,G,j,B,F,D,v)
    if B<=139 then
        if B<=138 then
            return 47,1+j,Y,D,r;
        else
            local l=A[41](F,3+Y);
            local f,X,s,J,x=128*(D-128),(u-128)*2097152,(G-128)*16384,l%128,l%128;
            local u=(l-x)*2097152;
            x=s+J+u+(X+f);
            return 68,j,Y+4,x,r;
        end;elseif B<=140 then
        return 68,j,1+Y,D,r;
    else
        local u=A[41](F,Y+3);
        local A,G,B,F=(r-128)*128,2097152*(I-128),(v-128)*16384,u%128;
        local I=G+2097152*(u-u%128)+(A+B+F);
        return 225,j,Y+4,D,I;
    end;
end,DU=function(A,u,I,r,Y)
    local G,j,B,F,D,v,l,f,X,s,J,x,t=A:wq();
    local m,L,i,S,N,h,M,W,H,V,p,a,R,T,b,e=j,B,I,u,r,Y,F,D,v,l,f,X,s,J,x,t;
    while G do
        if m<=107 then
            if m<=53 then
                if m<=26 then
                    if m<=12 then
                        if m<=5 then
                            m,L,i,S,N,M=A:Oq(W,L,N,S,H,i,p,M,m);elseif m<=8 then
                            m,i,S=A:Qq(i,m,M,S);
                        else
                            m,L,i,S,N,h,W,H,V,p,a,R=A:Hq(a,N,H,V,m,p,R,i,S,W,L,h);
                        end;elseif m<=19 then
                        if m<=15 then
                            m,i,S,h=A:uq(S,H,h,m,W,M,i);elseif m<=17 then
                            m,i,S,N=A:Yq(M,i,m,R,h,H,S,a,V,N,W,p);
                        else
                            m,S,h=A:tq(S,W,h,M,N,H,m);
                        end;elseif m<=22 then
                        m,L,N=A:hq(S,N,M,h,W,i,m,L);
                    else
                        m,i,S,N=A:bq(S,N,m,M,h,W,i);
                    end;elseif m<=39 then
                    if m<=32 then
                        if m<=29 then
                            m,L,N,h,W,H,V,p,a,R=A:pq(a,W,h,p,L,V,S,m,R,N,H);
                        else
                            m,S,N,M,a=A:aq(H,R,N,p,T,i,W,M,S,a,m);
                        end;elseif m<=35 then
                        m,L,i,S,N,h,a=A:Sq(p,m,L,W,M,N,i,S,a,h);
                    else
                        m,i,S,N,M=A:vq(a,V,W,m,L,S,H,p,N,i,M,h);
                    end;elseif m<=46 then
                    if m<=42 then
                        m,i,S,N,h=A:Gq(p,i,N,m,h,S,M,W);
                    else
                        m,L,i,S,N,h,W=A:Aq(p,N,M,i,V,W,L,m,S,H,h);
                    end;elseif m<=49 then
                    m,N,h=A:Lq(m,H,i,W,M,N,h,S);
                else
                    m,L,N,h=A:Bq(a,h,L,S,N,T,m,p,i,M,W);
                end;elseif m<=80 then
                if m<=66 then
                    if m<=59 then
                        if m<=56 then
                            m,N,e=A:dq(e,m,W,N,L);
                        else
                            m,h=A:xq(m,h,L,W);
                        end;elseif m<=62 then
                        m,i,S,N=A:Pt(N,i,m,S,W,h);
                    else
                        m,L,h,W=A:Ut(m,R,M,W,h,i,L,S);
                    end;elseif m<=73 then
                    if m<=69 then
                        m,L,M,W=A:Jt(m,b,S,L,M,W);
                    else
                        m,L,i,S,N,W=A:Kt(a,L,m,S,M,i,T,W,h,N,p);
                    end;elseif m<=76 then
                    m,i,S,h,M,a=A:rt(N,h,i,M,a,m,L,R,S);
                else
                    m,i,S,N,h,W,H,V,p,a,R,T=A:jt(M,a,S,R,m,V,N,h,p,T,H,i,W);
                end;elseif m<=93 then
                if m<=86 then
                    if m<=83 then
                        m,i,S,N=A:Et(h,S,i,m,M,N);
                    else
                        m,i,N=A:Wt(S,M,m,N,i,W);
                    end;elseif m<=89 then
                    m,N,h,a=A:Ct(M,N,S,i,a,p,h,m);
                else
                    m,i,S,N,M,W,H,V,p,a,R,T=A:Vt(N,W,i,h,V,p,m,R,a,M,T,S,H);
                end;elseif m<=100 then
                if m<=96 then
                    m,L,S,N,W,H,V,p,a,R=A:nt(M,W,m,N,H,h,a,p,V,S,L,i,R);
                else
                    m,i,S,h,M=A:qt(S,m,i,h,M);
                end;elseif m<=103 then
                m,M,H,V,a=A:ot(m,M,a,R,T,H,V);
            else
                m,L,S,N,h=A:kt(W,M,L,N,m,S,h);
            end;elseif m<=161 then
            if m<=134 then
                if m<=120 then
                    if m<=113 then
                        if m<=110 then
                            m,i,S,a=A:Dt(W,h,m,i,M,H,p,a,S,N,L);
                        else
                            m,L=A:lt(W,R,L,m,h);
                        end;elseif m<=116 then
                        m,L,i,S,M,W=A:Tt(i,M,h,W,S,N,m,L);elseif m<=118 then
                        m,T=A:st(m,T,L);
                    else
                        m,i,S,N,W,H,V,p,a,R=A:Xt(i,m,R,M,S,V,a,H,N,W,p);
                    end;elseif m<=127 then
                    if m<=123 then
                        m,L,S,N,W=A:_t(i,L,m,S,M,N,W,h);
                    else
                        m,L,S,W=A:Rt(S,N,i,W,M,L,m,p);
                    end;elseif m<=130 then
                    m,N=A:et(V,a,i,S,h,m,N,p,M,H);
                else
                    m,i,S,M,a=A:ft(W,M,m,H,S,L,i,a,p);
                end;elseif m<=147 then
                if m<=140 then
                    m,i,S,M,W,H=A:ct(N,W,i,S,M,p,m,H);elseif m<=143 then
                    m,i,S,W=A:It(S,R,M,W,T,i,e,m);
                else
                    m,L,S,N,M,H=A:Ft(m,W,L,S,N,H,i,M,h);
                end;elseif m<=154 then
                if m<=150 then
                    m,i,S,R=A:Nt(p,S,M,m,N,R,h,i);
                else
                    m,i,S,N,H=A:it(m,S,M,N,i,H,W,h);
                end;elseif m<=157 then
                m,L,i,h,M,W,H,V,p,a,R,T,b=A:mt(p,T,H,m,M,a,i,S,b,W,R,V,L,N,h);
            else
                m,i,N,W=A:zt(H,M,S,R,V,h,N,a,W,i,m,p,T);
            end;elseif m<=188 then
            if m<=174 then
                if m<=167 then
                    if m<=164 then
                        m,N,W,H=A:gt(N,V,m,R,a,M,i,S,p,W,H,h,T);
                    else
                        m,L,N,h,M,H=A:yt(R,m,L,V,H,N,h,i,M);
                    end;elseif m<=170 then
                    m,L,N,M=A:Zt(i,M,m,h,S,N,L);
                else
                    m,L,i,S,h=A:Mt(N,h,H,W,m,L,S,R,i,M);
                end;elseif m<=181 then
                if m<=177 then
                    m,S=A:wt(S,m,i,W,a,V,N,H,M,L);
                else
                    m,i,S,h,M,H=A:Ot(N,m,i,p,h,H,V,S,M,a);
                end;elseif m<=184 then
                m,W,V=A:Qt(V,m,S,M,W,L,p);
            else
                m,i,S,N,T=A:Ht(p,m,W,i,S,h,T,M,N);
            end;elseif m<=201 then
            if m<=194 then
                B,Y,v,u,l,t,I=A:ut(M,N,S,W,m,h,H,i);
                if B==2 then
                    m,i,S,N,h,H=Y,v,u,l,t,I;elseif B==1 then
                    return N;
                end;elseif m<=197 then
                m,i,S,h,W=A:Yt(W,L,i,S,M,h,m);
            else
                m,M,H,T=A:tt(H,L,M,T,V,m,S,a,W);
            end;elseif m<=208 then
            if m<=204 then
                m,L,N=A:ht(M,L,m,W,i,N);
            else
                m,i,S,N,h,a=A:bt(S,W,h,m,i,N,M,a);
            end;elseif m<=211 then
            m,L,N,h=A:pt(W,S,h,L,M,m,N,i);
        else
            m,S,N,h=A:at(S,N,h,p,m,i,M);
        end;
    end;
end,xt=function(A,u,I,r,Y,G,j,B,F)
    if I<=19 then
        if I<=18 then
            local D=A[41](Y,G+2);
            return D<128 and 33 or 32,G,B,D;
        else
            local D,v=A[41](Y,G),G+1;
            u[6]=0~=D;
            D=A[41](Y,v);
            return 128>D and 0 or 4,v,7,D;
        end;elseif I<=20 then
        local A,u,I=F[2],F[5],F[3];
        local Y,D=A+u,u<=0;
        u,A=Y>=I,Y<=I;
        I=D and u or not D and A;
        F[2]=Y;
        if I then
            return 15,G,B,Y;
        else
            return 36,G,B,r;
        end;
    else
        B[r]=j;
        return 20,G,B,r;
    end;
end,[58]=2.37331644E9,lU=function(A,u,I,r)
    local Y,G,j=1,I,r;
    while true do
        if Y<=0 then
            return 1,G;
        else
            r=G[-1][j];
            I=A:DU(u[2][r],u[1],r,G[-2]);
            G[j]=I;
            Y,G=0,I;
        end;
    end;
    return 0;
end,_q=function(A,u,I,r,Y,G,j,B,F)
    if r<=244 then
        if r<=243 then
            local D=A[41](I,B+3);
            local v,l,f,X,s=(G-128)*128,2097152*(Y-128),16384*(j-128),D%128,D%128;
            local Y=2097152*(D-s);
            D=X+f+(l+Y+v);
            return 33,u,B+4,F,D;
        else
            return 203,u,1,F,G;
        end;elseif r<=245 then
        local r=A[41](I,B+1);
        return 128<=r and 247 or 98,u,B,r,G;
    else
        return 225,u+3,B,F,G;
    end;
end,B=function(A,u,I,r,Y,G,j,B)
    if r<=151 then
        if r<=150 then
            local F=A[41](I,1+Y);
            return 128>F and 126 or 117,B,Y,u,F;
        else
            local F=A[41](I,Y+2);
            return F>=128 and 172 or 121,B,Y,u,F;
        end;elseif r<=152 then
        local r=A[41](I,1+Y);
        return r<128 and 257 or 34,B,Y,r,j;
    else
        return 21,(B-128)*128+Y,G+2,u,j;
    end;
end,[122]=coroutine.isyieldable,y=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if D<=78 then
        if D<=77 then
            local f=A[41](F,v+1);
            return 128<=f and 249 or 205,Y,j,v,B,I,f,r;
        else
            local f=A[41](F,1+j);
            return 128<=f and 211 or 193,Y,j,v,B,I,l,f;
        end;elseif D<=79 then
        local D,f,X=A[25](F,v),4+v,1+0;
        return 46,{Y,1-X,nil,D+0,X},j,f,1,{},l,r;
    else
        local D=A[41](F,v+3);
        local A,F,f,X,s=128*(j-128),(u-128)*2097152,16384*(G-128),D%128,(D-D%128)*2097152;
        return 12,Y,A+f+(X+s+F),v+4,B,I,l,r;
    end;
end,[111]=function(A,u,u,u)
    return function(u,u,u)
        local I=u[1];
        local r=u[2];
        local Y=u[3];
        return function()
            local u,G,j,B,F,D,v,l,f,X,s,J,x,t,m=11;
            while true do
                local L,i;
                if u<=5 then
                    if u<=2 then
                        if u<=0 then
                            L=A[109](F+1,255);
                            i=A[109](D+X[L],255);
                            X[L],X[i]=X[i],X[L];
                            local S=X[A[109](X[L]+X[i],255)];
                            A[54](s,j,(A[126](A[41](v,l+j),S)));
                            u,F,D=5,L,i;elseif u<=1 then
                            local S=A[109](m,255);
                            X[t],X[S]=X[S],X[t];
                            local N=A[108](j,F,D,B,(A[79](X[A[109](X[t]+X[S],255)],24)));
                            A[36](s,x,(A[126](A[25](v,l+x),N)));
                            u,j,B,F,D=4,t,S,t,S;
                        else
                            local S=A[109](D,255);
                            local N=A[109](B+X[S],255);
                            X[S],X[N]=X[N],X[S];
                            local h;
                            D,u,B,h=A[79](X[A[109](X[S]+X[N],255)],8),9,N,A[109](S+1,255);
                            t=h;
                        end;elseif u<=3 then
                        local S,N=f-1,1+0;
                        local h={G,N,J-N,nil,S+0};
                        u,G=5,h;elseif u<=4 then
                        local S,N,h=G[1],G[5],G[3];
                        local M,W=S+N,N<=0;
                        S,N=M>=h,M<=h;
                        h=W and S or not W and N;
                        G[1]=M;
                        if h then
                            u,x=10,M;
                        else
                            u=6;
                        end;
                    else
                        local x,S,N=G[3],G[2],G[5];
                        local h,M=x+S,S<=0;
                        S,x=h>=N,h<=N;
                        N=M and S or not M and x;
                        G[3]=h;
                        if N then
                            u,j=0,h;
                        else
                            u=8;
                        end;
                    end;elseif u<=8 then
                    if u<=6 then
                        local x=G[4];
                        u,G=3,x;elseif u<=7 then
                        return s;
                    else
                        local x=G[1];
                        u,G=7,x;
                    end;elseif u<=9 then
                    local x=A[109](B+X[t],255);
                    X[t],X[x]=X[x],X[t];
                    local S;
                    B,u,S=A[79](X[A[109](X[t]+X[x],255)],16),1,A[109](t+1,255);
                    t,m=S,x+X[S];elseif u<=10 then
                    local x,t=0,A[109](F+1,255);
                    local m=A[109](D+X[t],255);
                    X[t],X[m]=X[m],X[t];
                    u,j,B,F,D=2,x,m,A[79](X[A[109](X[t]+X[m],255)],0),t+1;
                else
                    local j,B=I[6][I[5]],r[6][r[5]];
                    local I,r,x,t=A[34](j)-B;
                    r,L,i,x,t=Y[6][Y[5]],0,0,A[31](I),I-I%4;
                    local A,Y=t-1,4+0;
                    local m,L=0-Y;
                    L,u={m,nil,A+0,G,Y},4;
                    G,F,D,v,l,f,X,s,J=L,0,0,j,B,I,r,x,t;
                end;
            end;
        end;
    end;
end,E=function(A,A,u)
    return A(u,nil,nil,3485155687,601092943);
end,qt=function(A,u,I,r,Y,G)
    if I<=98 then
        if I<=97 then
            local j=1+u;
            local B=A[41](G,j);
            return 128>B and 61 or 32,j,B,Y,G;
        else
            return 207,r,u,Y,G+1;
        end;elseif I<=99 then
        return u~=63 and 187 or 125,r,u,Y,G;
    else
        local I=A[41](G,r+1);
        return 128>I and 12 or 63,r,u,I,G;
    end;
end,R=function(A,u,I,r,Y,G,j,B,F)
    if r<=37 then
        if r<=36 then
            local D=A[41](B,F+1);
            if D>=128 then
                return 255,B,I,F,G,u,D;
            else
                return 196,D,I,F,G,u,j;
            end;
        else
            return 46,B,I,F,G,1+u,j;
        end;elseif r<=38 then
        return 239,B,I+1,F,G,u,j;
    else
        local A=(G-128)*16384;
        local r=u-128+(Y*128+A);
        return 240,B,I,F+3,r,u,j;
    end;
end,[121]=function(A,A,A,A)
    return function(A,A)
        local u=A[1];
        local I=A[2];
        local r=A[3];
        local Y=A[4];
        local G=A[5];
        return function()
            local A=0;
            while true do
                if A<=0 then
                    u[6][u[5]]=true;
                    local u=I[6][I[5]][nil];
                    r[6][r[5]](153123862,4);
                    Y[6][Y[5]]=50287054;
                    G[6][G[5]]();
                    A=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,d=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if f<=155 then
        if f<=154 then
            local s,J=16384*(v-128),l-128;
            local l=s+(D*128+J);
            return 69,j,3+F,r,u,B,Y,l;
        else
            local D=A[41](X,F+3);
            local A,l,X,s=128*(u-128),2097152*(B-128),16384*(Y-128),D%128;
            local J=X+(D-D%128)*2097152+(s+(l+A));
            return 179,j,F+4,r,J,B,Y,v;
        end;elseif f<=156 then
        local A,D,l=16384*(Y-128),I-128,128*G;
        local I=D+A+l;
        return 217,j+3,F,r,u,B,I,v;
    else
        local A=128*(B-128)+Y;
        return 79,j,F,r+2,u,A,Y,v;
    end;
end,rt=function(A,A,u,I,r,Y,G,j,B,F)
    if G<=74 then
        local D,v,l=j[2],j[5],j[4];
        local f,X=D+v,v<=0;
        v,D=f>=l,f<=l;
        l=X and v or not X and D;
        j[2]=f;
        if l then
            return 44,I,F,f,r,Y;
        else
            return 4,I,F,u,r,Y;
        end;elseif G<=75 then
        local G=(Y-128)*128+B;
        return 207,I,F,u,r+2,G;
    else
        local G,j=16384*(F-128),A-128;
        local A=u*128+G+j;
        return 85,I+3,A,u,r,Y;
    end;
end,[64]=table.insert,yq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if l<=25 then
        if l<=24 then
            local s,J,x,t=(f+F)%256,A[31](u),16843009*F,u-u%4;
            local m,L=t-1,4+0;
            local i=0-L;
            return 25,{I,L,m+0,nil,i},s,Y,93,181,J,x,t,v;
        else
            local s,J,x=I[5],I[2],I[3];
            local t,m=s+J,J<=0;
            s,J=t>=x,t<=x;
            x=m and s or not m and J;
            I[5]=t;
            if x then
                return 11,I,f,Y,G,j,D,X,B,t;
            else
                return 2,I,f,Y,G,j,D,X,B,v;
            end;
        end;elseif l<=26 then
        return 24,I,f,1+Y,G,j,D,X,B,v;
    else
        local l,s=A[41](D,F),1+F;
        A[28](r,u+Y,l,G);
        return 10,I,f,Y,G,j,D,X,B,v;
    end;
end,[2]=function(A,u,u)
    return function(u,u,u,u)
        local I=u[1];
        return function(u,r)
            local Y=u[13];
            for Y=1,r,2 do
                for r=1,32,4 do
                    Y=r-1;
                    local G,j=A:EU(I,Y),r+1-1;
                    local Y,B=A:EU(I,j),r+2-1;
                    local F,D=A:EU(I,B),r+3-1;
                    local r,B,v,l=A:EU(I,D),u[G],u[Y],u[F];
                    D=u[r];
                    B=(B+v)%4294967296;
                    j=A[126](D,B);
                    D=A[108](A[79](j,16),(A[98](j,16)))%4294967296;
                    l=(l+D)%4294967296;
                    j=A[126](v,l);
                    v=A[108](A[79](j,12),(A[98](j,20)))%4294967296;
                    B=A[109](B+v,4294967295);
                    j=A[126](D,B);
                    D=A[108](A[79](j,8),(A[98](j,24)))%4294967296;
                    l=(l+D)%4294967296;
                    j=A[126](v,l);
                    v=A[108](A[79](j,7),(A[98](j,25)))%4294967296;
                    u[G]=B;
                    u[Y]=v;
                    u[F]=l;
                    u[r]=D;
                end;
            end;
        end;
    end;
end,Gq=function(A,u,I,r,Y,G,j,B,F)
    if Y<=40 then
        local D=(G-128)*16384;
        local v,l=F-128+(D+128*B),3+j;
        return 121,I,j,r,v;elseif Y<=41 then
        local Y=G[r];
        if Y then
            return 192,I,j,Y,G;
        else
            return 196,I,j,r,G;
        end;
    else
        local Y=A[41](u,3);
        local A,u,B,F=128*(I-128),(j-128)*2097152,16384*(r-128),Y%128;
        local I,j=(Y-Y%128)*2097152+(F+A),B+u;
        return 72,I+j,4,r,G;
    end;
end,gq=function(A,u,I,r,Y,G,j,B,F,D)
    if D<=21 then
        if D<=20 then
            local v=(F-128)*16384;
            local l=I-128+(u*128+v);
            return 27,j,3+Y,B,l;
        else
            local u=A[41](r,Y);
            return u<128 and 16 or 6,j,Y,B,u;
        end;elseif D<=22 then
        local u,D=B-1,1+0;
        local v=G-D;
        return 1,{D,u+0,j,nil,v},Y,B,F;
    else
        local u,G,D,v=A[41](r,3+Y),(B-128)*128,2097152*(F-128),(I-128)*16384;
        local A=D+(G+(u%128+(u-u%128)*2097152))+v;
        return 21,j,4+Y,A,F;
    end;
end,JU=function(A,u,I,r,Y,G,j,B)
    if B<=29 then
        local F=A[41](u,2+G);
        return 128<=F and 34 or 28,j,F,r;elseif B<=30 then
        local B=A[41](u,G+2);
        return B>=128 and 11 or 26,j,Y,B;
    else
        local A,u,G=I[3],I[4],I[5];
        local B,F=A+u,u<=0;
        A,u=B>=G,B<=G;
        G=F and A or not F and u;
        I[3]=B;
        if G then
            return 7,B,Y,r;
        else
            return 16,j,Y,r;
        end;
    end;
end,c=function(A,u,I,r,Y,G,j,B,F)
    if I<=49 then
        if I<=48 then
            local D=(Y-128)*128+u;
            return 238,G+2,F,r,D;
        else
            local u=A[41](B,F+3);
            local A,B,D,v,l=(r-128)*128,2097152*(j-128),16384*(Y-128),u%128,u%128;
            local j=(u-l)*2097152;
            u=D+v+j+(B+A);
            return 198,G,4+F,u,Y;
        end;elseif I<=50 then
        return 69,1+G,F,r,Y;
    else
        return 225,1+G,F,r,Y;
    end;
end,_t=function(A,u,I,r,Y,G,j,B,F)
    if r<=121 then
        local D,v=A[85](j),1+0;
        return 56,{1-v,nil,v,I,j+0},D,j,B;elseif r<=122 then
        local r,D,v=1+Y,(j+59)%256,0;
        A[36](A.TU,0,(A[126](993737531,A[25](G,0+r),A.qU[D])));
        r=A.oU[D];
        return 192,I,Y,A[67](A.TU,F),B;
    else
        local r=A[41](G,1+u);
        return r>=128 and 152 or 137,I,Y,j,r;
    end;
end,zt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if l<=159 then
        if l<=158 then
            return 157,v+1,B,D;
        else
            A[36](f,X,(A[126](A[25](I,X+r),F,A.qU[B])));
            return 200,v,A.oU[B],D;
        end;elseif l<=160 then
        local l=A[41](I,r+2);
        return l>=128 and 106 or 60,v,B,l;
    else
        f(F,u,(X(G,r,Y)));
        local u=1;
        A[54](A.TU,u,(A[126]((G*B+D)%256,r,(A[41](I,u+v)))));
        return 192,v,A[116](A.TU,j),D;
    end;
end,it=function(A,u,I,r,Y,G,j,B,F)
    if u<=152 then
        if u<=151 then
            local D,v,l=1+I,(Y+224)%256,0;
            A[36](A.TU,0,(A[126](3772834016,A[25](r,0+D),A.qU[v])));
            D=A.oU[v];
            return 192,G,I,A[25](A.TU,F),j;
        else
            local D=A[41](r,G+2);
            return D>=128 and 110 or 45,G,I,Y,D;
        end;elseif u<=153 then
        local u=A[41](r,3+G);
        local A,r,D,v,l=128*(I-128),(Y-128)*2097152,16384*(F-128),u%128,u%128;
        local F=2097152*(u-l);
        u=v+D+F+(A+r);
        return 89,G+4,u,Y,j;
    else
        return B>=245 and 81 or 168,G,I,Y,j;
    end;
end,rU=function(A,u,I,r,Y,G,j,B)
    if u<=34 then
        local F=A[41](j,3+r);
        local A,j,D,v=128*(I-128),(G-128)*2097152,16384*(B-128),F%128;
        local l=j+(D+(A+(F-F%128)*2097152+v));
        return 6,Y,4+r,l,G;elseif u<=35 then
        local A=128*(G-128)+B;
        return 2,Y,r+2,I,A;
    else
        return 19,Y[4],r,I,G;
    end;
end,s=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if v<=25 then
        if v<=24 then
            return 88,G[2],u,F,Y,j;
        else
            local f=A[41](I,F);
            return 128>f and 118 or 163,G,u,F,f,j;
        end;elseif v<=26 then
        local v=A[41](I,u+3);
        local f,X,s,J=128*(F-128),(r-128)*2097152,16384*(l-128),v%128;
        local r=f+(2097152*(v-v%128)+X)+(s+J);
        return 90,G,u+4,r,Y,j;
    else
        local r=A[41](I,u+3);
        local A,I,v,l=(j-128)*128,2097152*(B-128),16384*(D-128),r%128;
        local j=(r-r%128)*2097152+(I+(A+(v+l)));
        return 142,G,u+4,F,Y,j;
    end;
end,vt=function(A,u,I,r,Y,G,j,B)
    if Y<=1 then
        if Y<=0 then
            return 2,2,B,r+1,G;
        else
            return 1;
        end;elseif Y<=2 then
        local Y=A[31](I);
        A[29](Y,0,B,r,I);
        local F=r+I;
        j[G]=Y;
        A[55]=F;
        return 2,1,A:sU(j,u,35)(A.W,nil,nil,2204298172,2431789231),r,G;
    else
        local u=A[41](B,r+1);
        return 2,u>=128 and 18 or 13,B,r,u;
    end;
end,ht=function(A,u,I,r,Y,G,j)
    if r<=202 then
        local B=A[41](u,G+1);
        return B>=128 and 13 or 174,I,B;elseif r<=203 then
        return 202<Y and 140 or 55,I,j;
    else
        return 148,I[2],j;
    end;
end,[79]=bit32.lshift,[43]=3.730929839E9,[22]=setfenv,Xq=function(A,u,I,r,Y,G,j,B,F,D)
    if D<=240 then
        if D<=239 then
            local v,l,f=A[85](r),A[85](r),1+0;
            return 200,{f,nil,G,1-f,r+0},j,v,l,Y,I;
        else
            local v=Y-87018;
            local l,f,X=A[85](v),A[85](v),1+0;
            return 185,{1-X,nil,X,v+0,G},j,r,B,l,f;
        end;elseif D<=241 then
        return 192,G[5],j,r,B,Y,I;
    else
        local j=A[41](u,F);
        return j<128 and 138 or 237,G,j,r,B,Y,I;
    end;
end,[67]=buffer.readi32,Bq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if B<=51 then
        if B<=50 then
            A[36](F,j,(A[126](u,A[25](v,j+D),A.qU[G])));
            return 117,r,A.oU[G],I;
        else
            local A,u=v+(I-128)*128,Y+2;
            return 121,r,G,A;
        end;elseif B<=52 then
        local A=r[1];
        Y[G]=v;
        return 56,A,G,I;
    else
        return 207>=l and 83 or 59,r,G,I;
    end;
end,jq=function(A,A,u,I,r,Y,G,j,B,F)
    if r<=183 then
        if r<=182 then
            local D=I+(B-128)*128;
            return 179,2+F,j,D,A,Y;
        else
            local I=16384*(A-128);
            local D=Y-128+128*u+I;
            return 198,F,j+3,B,D,Y;
        end;elseif r<=184 then
        return 238,1+F,j,B,A,Y;
    else
        local u,I,r=G[1],G[3],G[4];
        local D,v=u+I,I<=0;
        I,u=D>=r,D<=r;
        r=v and I or not v and u;
        G[1]=D;
        if r then
            return 253,F,j,B,A,D;
        else
            return 164,F,j,B,A,Y;
        end;
    end;
end,W={},hq=function(A,u,I,r,Y,G,j,B,F)
    if B<=20 then
        return G==54 and 122 or 7,F,I;elseif B<=21 then
        local G,B=A.oU[I],4;
        local D,v,l=A[36],A.TU,A[25](r,B+u);
        D(v,B,(A[126](A.qU[G],Y,l)));
        B=A.oU[G];
        return 192,F,(A[100](A.TU,j));
    else
        return 113,F[2],I;
    end;
end,m=function(A,u,I,r,Y,G,j,B,F)
    if F<=66 then
        if F<=65 then
            return 226,j,u+1,Y,I;
        else
            return 84,j,1+u,Y,I;
        end;elseif F<=67 then
        G[r]=B;
        return 256,j,u,Y,I;
    else
        local I=Y-87018;
        local r,Y,G=A[85](I),A[85](I),1+0;
        return 9,{1-G,I+0,nil,G,j},u,r,Y;
    end;
end,[108]=bit32.bor,[68]=buffer.writebits,[29]=buffer.copy,EU=function(A,A,u)
    return A[6][A[5]+u];
end,Mt=function(A,u,I,r,Y,G,j,B,F,D,v)
    if G<=172 then
        if G<=171 then
            local l,f=B-1,1+0;
            return 134,{j,nil,F-f,f,l+0},D,B,I;
        else
            return 36,j[3],D,B,I;
        end;elseif G<=173 then
        local G,F,l,f=A[41](v,B+3),128*(I-128),(Y-128)*2097152,(r-128)*16384;
        local A,r=G%128+(G-G%128)*2097152+(l+(F+f)),B+4;
        return 121,j,D,B,A;
    else
        local A=u+(B-128)*128;
        return 47,j,2+D,A,I;
    end;
end,oq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if D then
        if f<=212 then
            if f<=211 then
                local D=A[41](G,2+I);
                return 128>D and 100 or 27,v,I,X,r,F,j,D;
            else
                return 159,v[3],I,X,r,F,j,B;
            end;elseif f<=213 then
            local D=A[41](G,X);
            return 128<=D and 245 or 107,v,I,X,D,F,j,B;
        else
            return 90,v,1+I,X,r,F,j,B;
        end;elseif f<=216 then
        if f<=215 then
            local D=A[41](G,I+1);
            return 128<=D and 2 or 14,v,I,X,r,D,j,B;
        else
            local A=l+(j-128)*128;
            return 5,v,I,2+X,r,F,A,B;
        end;elseif f<=217 then
        X[Y]=u;
        return 200,v,I,X,r,F,j,B;
    else
        return 203,v,(I-128)*128+X,2,r,F,j,B;
    end;
end,[115]=buffer.writei8,[88]=buffer.tostring,D=function(A,u,I,r,Y,G,j,B,F,D,v)
    if G<=16 then
        local G=A[41](r,3+v);
        local A,r,l,f=128*(j-128),(F-128)*2097152,16384*(B-128),G%128;
        local B=r+(A+(G-G%128)*2097152+f+l);
        return 69,v+4,D,u,B;
    else
        local A,r=16384*(u-128),I-128;
        local u=Y*128+(A+r);
        return 110,v,D+3,u,j;
    end;
end,[41]=buffer.readu8,t=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X,s)
    if G<=114 then
        if G<=113 then
            local J=A[41](Y,3+j);
            local x,t,m,L=128*(I-128),(v-128)*2097152,(s-128)*16384,J%128;
            local v=2097152*(J-J%128)+m+(t+L)+x;
            return 71,F,u,4+j,v,s;
        else
            local v=A[41](Y,F+3);
            local A,Y,J,x,t=(j-128)*128,(D-128)*2097152,16384*(r-128),v%128,v%128;
            local r=2097152*(v-t);
            v=Y+(J+x)+(r+A);
            return 239,F+4,u,v,I,s;
        end;elseif G<=115 then
        local A=B+(s-128)*128;
        return 67,F,2+u,j,I,A;
    else
        l[X]=f-f%1;
        return 232,F,u,j,I,s;
    end;
end,X=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if B<=29 then
        if B<=28 then
            return 61,v[1],F,Y,r,j;
        else
            local f,X=(r-128)*16384,D-128;
            local D=128*I+(X+f);
            return 238,v,F,Y+3,D,j;
        end;elseif B<=30 then
        local I=A[41](F,3+Y);
        local B,D,f,X=(u-128)*128,2097152*(l-128),(G-128)*16384,I%128;
        return 60,v,2097152*(I-I%128)+(f+D+B)+X,Y+4,r,j;
    else
        local u=A[41](F,Y);
        return 128>u and 50 or 150,v,F,Y,r,u;
    end;
end,[57]=buffer.readbits,Kq=function(A,u,I,r,Y,G,j,B,F,D)
    if F<=175 then
        if F<=174 then
            local v=A[41](j,2);
            return 128<=v and 122 or 70,Y,B,v,I,u,r,G;
        else
            local v,l,f=Y[4],Y[2],Y[5];
            local X,s=v+l,l<=0;
            v,l=X>=f,X<=f;
            f=s and v or not s and l;
            Y[4]=X;
            if f then
                return 25,Y,B,D,X,u,r,G;
            else
                return 11,Y,B,D,I,u,r,G;
            end;
        end;elseif F<=176 then
        local F,v=A[25](j,B),B+4;
        local l,f,X,s=A[25](j,v),4+v,u-u%1,1+0;
        return 259,{nil,X-s,Y,F+0,s},F,D,I,l,r,f;
    else
        local u,r,F=A[25](j,B),B+4,1+0;
        return 10,{1-F,Y,u+0,F,nil},r,D,I,1,{},G;
    end;
end,Zt=function(A,u,I,r,Y,G,j,B)
    if r<=168 then
        local F,D,D=1+G,0,(181+(j+28)%256*93)%256;
        A[54](A.TU,0,(A[126](28,A[41](I,0+F),D)));
        return 192,B,A[41](A.TU,u),I;elseif r<=169 then
        local r,F,D=A[50](u,1+I%G,I%G+2),1+I,1+0;
        local A=F-D;
        return 182,{Y+0,nil,B,D,A},j,r;
    else
        return 192,B,G(u,Y,j),I;
    end;
end,sU=function(A,u,I,r)
    local Y,G,j,B,F,D,v,l,f,X,s,J=A:Iq();
    local x,t,m,L,i,S,N,h,M,W,H,V,p,a=G,j,u,I,r,B,F,D,v,l,f,X,s,J;
    while Y do
        if x<=15 then
            if x<=7 then
                if x<=3 then
                    x,t,i,h=A:Fq(M,i,t,x,h);
                else
                    x,L,i,M,W=A:Nq(x,V,M,L,S,i,h,H,W,N);
                end;elseif x<=11 then
                j,J,s,F,u,l=A:iq(N,x,V,a,M,L,H,m,W,S,h);
                if j==2 then
                    x,L,S,N,h=J,s,F,u,l;elseif j==1 then
                    return m,L;
                end;
            else
                x,t,m,L,i,h,M,V=A:mq(M,t,m,i,x,H,V,h,L);
            end;elseif x<=23 then
            if x<=19 then
                x,i,N,h,M=A:zq(S,h,x,i,M,W,N);
            else
                x,t,i,h,M=A:gq(V,W,H,i,p,t,h,M,x);
            end;elseif x<=27 then
            x,t,L,N,M,W,H,V,p,a=A:yq(h,t,S,N,M,W,p,i,H,a,x,L,V);
        else
            x,i,N,h,M,W=A:Zq(x,N,W,M,i,S,h);
        end;
    end;
end,[53]=typeof,[15]=buffer.writei16,T=function(A,u,I,r,Y,G,j,B,F)
    if B<=21 then
        if B<=20 then
            local D=A[41](r,2+Y);
            return D<128 and 45 or 119,I,Y,D,u;
        else
            local D=A[41](r,I);
            return D<128 and 214 or 152,I,D,G,u;
        end;elseif B<=22 then
        local B,D,v=16384*(I-128),j-128,128*F;
        return 12,D+B+v,3+Y,G,u;
    else
        local u=A[41](r,2+I);
        return u>=128 and 201 or 109,I,Y,G,u;
    end;
end,[112]=buffer.readi8,Bt=function(A,u)
    return A[59](u,1,u.n);
end,Nq=function(A,u,I,r,Y,G,j,B,F,D,v)
    if u<=5 then
        if u<=4 then
            local l=A[41](F,j+2);
            return 128<=l and 23 or 31,Y,j,r,l;
        else
            local l=A[41](F,3+j);
            local f,X,s,J,x=(r-128)*128,2097152*(D-128),16384*(I-128),l%128,l%128;
            local I=2097152*(l-x);
            x=s+f+(I+X)+J;
            return 27,Y,j+4,x,D;
        end;elseif u<=6 then
        local u=A[41](F,1+j);
        return 128>u and 29 or 14,Y,j,r,u;
    else
        local u=(r*Y+D)%256;
        A[54](F,B,(A[126](j,u,(A[41](G,v+B)))));
        return 1,u,j,r,D;
    end;
end,h=function(A,u,I,r,Y,G,j,B,F)
    if r<=118 then
        if r<=117 then
            local D=A[41](u,2+G);
            return 128>D and 154 or 16,B,j,Y,D;
        else
            return 198,1+B,j,Y,F;
        end;elseif r<=119 then
        local r=A[41](u,3+B);
        local G,D,v,l=(j-128)*128,(Y-128)*2097152,16384*(I-128),r%128;
        local I=(r-r%128)*2097152+(D+l)+(G+v);
        return 79,B+4,I,Y,F;
    else
        local I=A[41](u,B);
        return I<128 and 73 or 194,B,j,I,F;
    end;
end,Rt=function(A,u,I,r,Y,G,j,B,F)
    if B<=125 then
        if B<=124 then
            local D=j[4];
            I[0]=r;
            return 192,D,u,Y;
        else
            local I=A[41](F,G);
            return I<128 and 3 or 163,j,I,Y;
        end;elseif B<=126 then
        return 192,j[5],u,Y;
    else
        local I=A[41](G,r+2);
        return 128>I and 10 or 205,j,u,I;
    end;
end,[73]=coroutine.wrap,[47]=string.unpack,zq=function(A,u,I,r,Y,G,j,B)
    if r<=17 then
        if r<=16 then
            return 27,Y+1,B,I,G;
        else
            local F,D=(I-128)*16384,G-128;
            local v=128*j+(F+D);
            return 24,Y,B+3,v,G;
        end;elseif r<=18 then
        local r=A[41](u,B+1);
        return 128>r and 30 or 28,Y,B,I,r;
    else
        return 21,Y+2,B,I,G;
    end;
end,Vq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if D<=200 then
        if D<=199 then
            local f=(j-128)*128+B;
            return 226,u,G+2,v,l,r,f;
        else
            local B,f,X=Y[4],Y[1],Y[5];
            local s,J=B+f,f<=0;
            B,f=s>=X,s<=X;
            X=J and B or not J and f;
            Y[4]=s;
            if X then
                return 254,u,G,s,l,r,j;
            else
                return 212,u,G,v,l,r,j;
            end;
        end;elseif D<=201 then
        local Y=A[41](I,u+3);
        local B,D,f,X=(r-128)*128,(F-128)*2097152,16384*(j-128),Y%128;
        local F=f+(Y-Y%128)*2097152+X+B+D;
        return 67,u+4,G,v,l,F,j;
    else
        local Y=A[41](I,2+u);
        return Y>=128 and 124 or 39,u,G,v,Y,r,j;
    end;
end,Sq=function(A,u,I,r,Y,G,j,B,F,D,v)
    if I<=33 then
        local l,f,X,s=r[4],Y(u),A[1],B+F;
        local Y=A[41](G,s);
        return 128>Y and 80 or 115,l,f,X,s,Y,D;elseif I<=34 then
        return 47,r,1+B,F,j,v,D;
    else
        local I=A[41](u,G);
        return I<128 and 98 or 150,r,B,F,j,v,I;
    end;
end,Ft=function(A,u,I,r,Y,G,j,B,F,D)
    if u<=145 then
        if u<=144 then
            A[36](A.TU,I,(A[126](A[25](F,I+Y),A.qU[D],G)));
            local I,I=A.oU[D],A.TU;
            local v,l=A[89](I,B),A[89](I,4);
            return 192,r,Y,A[9781](v,l),F,j;
        else
            local I=1+0;
            return 36,{1-I,I,nil,D+0,r},Y,0,F,j;
        end;elseif u<=146 then
        return 72,r,1,G,F,j;
    else
        local u=A[41](F,G+2);
        if u>=128 then
            return 48,r,Y,G,F,u;
        else
            return 206,r,Y,G,u,j;
        end;
    end;
end,oU={},[95]=string.gsub,[52]=tonumber,[0]=string.find,[124]=1.884873942E9,Pt=function(A,A,u,I,r,Y,G)
    if I<=60 then
        local j,B=(A-128)*16384,G-128;
        local G=j+(Y*128+B);
        return 79,u,r+3,G;elseif I<=61 then
        return 89,1+u,r,A;
    else
        local I=A+(r-128)*128;
        return 89,2+u,I,A;
    end;
end,Tq=function(A,u,I,r,Y,G,j,B,F)
    if I<=232 then
        if I<=231 then
            local D=A[41](F,1+u);
            return D<128 and 32 or 106,D,r,G,B;
        else
            return 10,Y,1+r,G,B;
        end;elseif I<=233 then
        local u=A[41](F,2+j);
        return 128>u and 29 or 35,Y,r,u,B;
    else
        local u=A[41](F,j+2);
        return 128<=u and 141 or 97,Y,r,G,u;
    end;
end,ft=function(A,u,I,r,Y,G,j,B,F,D)
    if r<=132 then
        if r<=131 then
            local v,l=A[41](D,G),G+1;
            if 15<v then
                return 99,B,v,l,F;
            else
                return 109,B,l,I,F;
            end;
        else
            local D=A[41](I,3+B);
            local A,v,l,f,X=(G-128)*128,2097152*(u-128),(Y-128)*16384,D%128,D%128;
            local Y=(D-X)*2097152;
            D=A+v+(f+Y+l);
            return 130,4+B,D,I,F;
        end;elseif r<=133 then
        return 202<=u and 105 or 24,B,G,I,F;
    else
        local A,u,r=j[3],j[4],j[5];
        local Y,D=A+u,u<=0;
        u,A=Y>=r,Y<=r;
        r=D and u or not D and A;
        j[3]=Y;
        if r then
            return 128,B,G,I,Y;
        else
            return 43,B,G,I,F;
        end;
    end;
end,Aq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if F<=44 then
        if F<=43 then
            local f,X,s=B[1],j(u),D+Y;
            local J=A[41](r,s);
            return 128>J and 155 or 135,f,X,D,s,J,j;
        else
            local f=(v*I+G)%256;
            A[54](u,l,(A[126](f,j,(A[41](r,l+D)))));
            return 74,B,Y,D,f,l,j;
        end;elseif F<=45 then
        local u=(D-128)*16384;
        local G=j-128+128*v+u;
        return 157,B,3+Y,G,I,l,j;
    else
        local u,G,j,F=D+1,(124+I)%256,2088533116,0;
        local I,D,v=A[36],A.TU,A[25](r,F+u);
        I(D,F,(A[126](j,A.qU[G],v)));
        return 144,B,Y,u,j,A.oU[G],4;
    end;
end,[26]=function(A,A,A,A,A,A)
    return function(A,A,A)
        return function()
            return{};
        end;
    end;
end,Et=function(A,u,I,r,Y,G,j)
    if Y<=81 then
        local B=1+I;
        local F=A[41](G,B);
        return F>=128 and 64 or 190,B,F,j;elseif Y<=82 then
        local Y,B=16384*(I-128),j-128;
        local F=u*128+B+Y;
        return 89,r+3,F,j;
    else
        local u,Y,Y=I+1,0,(93*((j+133)%256)+181)%256;
        A[54](A.TU,0,(A[126](Y,133,(A[41](G,u+0)))));
        return 192,r,I,A[41](A.TU,r)~=174;
    end;
end,[33]=buffer.writestring,V=function(A)
    return true,235,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,a=function(A,u,I,r,Y,G,j,B,F,D,v)
    if u<=126 then
        if u<=125 then
            return 2,13,F+1,Y,r,B,v;
        else
            local l=D+128*(B-128);
            return 2,69,F+2,Y,r,l,v;
        end;elseif u<=127 then
        return 1;elseif u<=128 then
        local u=A[41](G,3+Y);
        local D,l,f,X=128*(r-128),2097152*(j-128),16384*(I-128),u%128;
        local I=(u-u%128)*2097152+f+(D+X)+l;
        return 2,131,F,4+Y,I,B,v;
    else
        local u=A[41](G,F+1);
        return 2,u<128 and 56 or 15,F,Y,r,B,u;
    end;
end,[76]=string.pack,bq=function(A,u,I,r,Y,G,j,B)
    if r<=24 then
        if r<=23 then
            local F=A[41](Y,B+3);
            local A,Y,D,v,l=128*(u-128),(I-128)*2097152,16384*(G-128),F%128,F%128;
            local f=(F-l)*2097152;
            F=v+A+D+Y+f;
            return 85,4+B,F,I;
        else
            local A=G[I];
            if A then
                return 192,B,u,A;
            else
                return 39,B,u,I;
            end;
        end;elseif r<=25 then
        return 123~=j and 93 or 120,B,u,I;
    else
        local A,r=(u-128)*16384,G-128;
        local u=128*j+(r+A);
        return 11,3+B,u,I;
    end;
end,[91]=bit32.bnot,[21]=buffer.readu16,[18]=vector.create,It=function(A,u,I,r,Y,G,j,B,F)
    if F<=141 then
        A[36](I,B,(A[126](G,A[25](r,B+j),A.qU[Y])));
        return 54,j,u,A.oU[Y];elseif F<=142 then
        return Y>154 and 133 or 212,j,u,Y;
    else
        return 72,u+(j-128)*128,2,Y;
    end;
end,eq=function(A,u,I,r,Y,G,j,B,F,D)
    if r<=252 then
        if r<=251 then
            local v=A[41](I,G+3);
            local l,f,X,s=128*(B-128),(D-128)*2097152,16384*(Y-128),v%128;
            local Y=(v-v%128)*2097152+(X+(s+l+f));
            return 110,4+G,j,Y;
        else
            local Y=A[41](I,G+2);
            return 128>Y and 183 or 49,G,j,Y;
        end;elseif r<=253 then
        local r=A[41](I,F);
        return r>=128 and 123 or 184,G,j,r;
    else
        local r=A[41](I,u);
        return r<128 and 190 or 94,G,r,B;
    end;
end,nU=function(A,u,I,r)
    local Y,G,j,B,F,D,v,l=A[101],A[123],A[118],4,u,r,I;
    while true do
        if B<=3 then
            if B<=1 then
                if B<=0 then
                    B=Y(F,":(%d+)[\13%:\10][^%u%U]*")and 2 or 6;
                else
                    D(v..l..": "..F,0);
                    B=3;
                end;elseif B<=2 then
                u=D[v];
                if u then
                    B,D,v,l=1,G,"LPH:",u;
                else
                    B,D,v=7,G,"LPH:";
                end;
            else
                return;
            end;elseif B<=5 then
            if B<=4 then
                B=j(F)=="string"and 0 or 5;
            else
                G(F,1);
                B=3;
            end;elseif B<=6 then
            G(F,0);
            B=3;
        else
            B,l=1,"?";
        end;
    end;
end,[99]=UDim2.new,At=function(A,u,I,r,Y,G,j,B)
    if Y<=6 then
        local F=B-78402;
        local D=A[85](F);
        j[4]=D;
        local v=1+0;
        return 20,{nil,1-v,F+0,G,v},D,r;elseif Y<=7 then
        local Y=(u*j+I)%256;
        local F=(I+Y*u)%256;
        local D=(I+u*F)%256;
        local v,l,f,X=(u*D+I)%256,A.qU,F*256,D*65536;
        l[j]=f+(16777216*v+Y+X);
        A.oU[j]=v;
        return 31,G,B,r;
    else
        local r=A[41](u,1+I);
        return 128>r and 9 or 29,G,B,r;
    end;
end,Gt=function(A,u,I,r,Y,G)
    if I<=4 then
        local I=A[41](G,r+1);
        return 128>I and 35 or 30,Y,G,r,I;
    else
        local A=1+0;
        return 31,{Y,nil,0-A,A,255+0},93,181,u;
    end;
end,[71]=buffer.writef32,[54]=buffer.writeu8,[93]=string.char,[13]=coroutine.resume,w=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if B<=90 then
        if B<=89 then
            return 242,l+1,l,v,j,D;
        else
            local f=A[41](r,F);
            return f>=128 and 64 or 62,u,l,f,j,D;
        end;elseif B<=91 then
        local A=16384*(D-128);
        local r=I-128+128*G+A;
        return 226,u,3+l,v,j,r;
    else
        local A=128*(j-128)+Y;
        return 71,u,l+2,v,A,D;
    end;
end,[101]=string.match,M=function(A,u,I,r,Y,G,j,B,F,D)
    if D<=86 then
        if D<=85 then
            local v=A[41](j,G);
            return 128<=v and 52 or 6,v,B,u;
        else
            local v=A[41](j,G+2);
            return v<128 and 83 or 113,Y,B,v;
        end;elseif D<=87 then
        B[I]=r-r%1;
        return 37,Y,B,u;
    else
        local I=A[41](j,F);
        return 128>I and 140 or 215,Y,I,u;
    end;
end,Yt=function(A,u,I,r,Y,G,j,B)
    if B<=195 then
        local F=A[41](G,2+r);
        return 128>F and 76 or 23,r,Y,F,u;elseif B<=196 then
        local B=Y+1;
        local F=A[41](G,B);
        return 128<=F and 65 or 77,B,F,j,u;
    else
        local A,G,B=I[3],I[4],I[1];
        local F,D=A+G,G<=0;
        A,G=F>=B,F<=B;
        B=D and A or not D and G;
        I[3]=F;
        if B then
            return 139,r,Y,j,F;
        else
            return 204,r,Y,j,u;
        end;
    end;
end,st=function(A,A,u,I)
    if A<=117 then
        local A,r,Y=I[1],I[3],I[4];
        local G,j=A+r,r<=0;
        r,A=G>=Y,G<=Y;
        Y=j and r or not j and A;
        I[1]=G;
        if Y then
            return 50,G;
        else
            return 5,u;
        end;
    else
        local A,r,Y=I[4],I[2],I[3];
        local G,j=A+r,r<=0;
        r,A=G>=Y,G<=Y;
        Y=j and r or not j and A;
        I[4]=G;
        if Y then
            return 73,G;
        else
            return 29,u;
        end;
    end;
end,[9781]=Vector2.new,et=function(A,u,I,r,Y,G,j,B,F,D,v)
    if j<=128 then
        local l=(u+v*B)%256;
        A[54](F,I,(A[126](l,G,(A[41](D,r+I)))));
        return 134,l;elseif j<=129 then
        local u,I,j=1+Y,(176+B)%256,0;
        A[36](A.TU,0,(A[126](2964369584,A[25](D,u+0),A.qU[I])));
        u=A.oU[I];
        return 192,(A[89](A.TU,G));
    else
        local u=A[74](D,r,Y);
        G[B]=u;
        return 192,u;
    end;
end,[59]=unpack,_=function(A,u,I,r,Y,G,j,B,F,D,v)
    if u<=33 then
        if u<=32 then
            return 12,128*(v-128)+F,2+I,B,r,j;
        else
            local F=A[41](Y,I);
            return 128>F and 248 or 18,v,I,B,r,F;
        end;elseif u<=34 then
        local u=A[41](Y,v+2);
        return 128>u and 55 or 26,v,I,u,r,j;
    else
        local u=A[41](Y,3+v);
        local A,Y,F,l,f=(r-128)*128,2097152*(D-128),16384*(G-128),u%128,u%128;
        local r=(u-f)*2097152;
        f=l+Y+A+(F+r);
        return 238,v+4,I,B,f,j;
    end;
end,q=function(A,u,I,r,Y,G,j,B,F)
    if B<=5 then
        if B<=4 then
            return 12,G,Y,u,j+1,r,I;
        else
            local D=r-87018;
            local v,l,f=A[85](D),A[85](D),1+0;
            return 3,{f,nil,1-f,G,D+0},Y,u,j,v,l;
        end;elseif B<=6 then
        return 21,G,Y,j+1,j,r,I;
    else
        local Y=A[41](F,j);
        return 128<=Y and 59 or 89,G,Y,u,j,r,I;
    end;
end,Wt=function(A,u,I,r,Y,G,j)
    if r<=84 then
        return 85,1+G,Y;elseif r<=85 then
        return 192,G,(A[85](u,A[41](I,G),G+1));
    else
        return A[50](G,1+j%u,j%u+2)==I and 1 or 182,G,Y;
    end;
end,Uq=function(A,u,I,r,Y,G,j,B,F,D)
    if B<=167 then
        if B<=166 then
            local v=128*(I-128)+r;
            return 228,D+2,G,u,v,F;
        else
            return 128>j and 43 or 93,D,G,u,I,F;
        end;elseif B<=168 then
        local j=A[41](Y,D);
        return 128<=j and 143 or 51,D,G,u,I,j;
    else
        local j=A[41](Y,3+G);
        local A,Y,B,v=128*(u-128),2097152*(I-128),(r-128)*16384,j%128;
        local u=A+(j-j%128)*2097152+B+(v+Y);
        return 84,D,G+4,u,I,F;
    end;
end,[34]=buffer.len,[117]=function(A,A,A,A,A)
    return function(A,A)
        local u=A[1];
        local I=A[2];
        return function()
            local A=0;
            while true do
                if A<=0 then
                    u[6][u[5]](I[6][I[5]]);
                    A=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,Mq=function(A,u)
    local I,r,Y,G=2,u[1];
    while true do
        if I<=1 then
            if I<=0 then
                local j=u[1][5];
                if j then
                    I,r,Y,G=3,u[1],u[2],j;
                else
                    I,r,Y=4,u[1],u[2];
                end;
            else
                return 1,(A[45](u[1]));
            end;elseif I<=2 then
            I,r,Y=u[1][6]and 1 or 0,u[1],u[2];elseif I<=3 then
            return 1,G;
        else
            u[2]=u[1][4];
            local j={__index=function(B,F)
                local D,v=A:lU(u,B,F);
                if D==1 then
                    return v;
                end;
            end};
            u[1][5]=j;
            I,r,Y,G=3,u[1],u[2],j;
        end;
    end;
    u[2]=Y;
    u[1]=r;
    return 0;
end,KU=function(A,u,I,r,Y,G,j)
    if I<=32 then
        local I=A[41](G,3+u);
        local A,G,B,F=128*(Y-128),2097152*(j-128),16384*(r-128),I%128;
        local D=2097152*(I-I%128)+F+(G+B+A);
        return 23,4+u,D;
    else
        local A,I=16384*(Y-128),j-128;
        local Y=A+128*r+I;
        return 23,3+u,Y;
    end;
end,XU=function(A,...)
    local u,I,r,Y,G,j,B,F,D,v,l,f=A:St();
    local X,s,J,x,t,m,L,i,S,N,h,M=I,r,A[6](...),Y,G,j,B,F,D,v,l,f;
    while u do
        if X<=17 then
            if X<=8 then
                if X<=3 then
                    Y,v,l,f,D=A:vt(L,S,t,X,i,m,x);
                    if Y==2 then
                        X,x,t,i=v,l,f,D;elseif Y==1 then
                        return x;
                    end;elseif X<=5 then
                    X,s,x,t,N=A:Gt(N,X,t,s,x);
                else
                    X,s,i,S=A:At(x,t,S,X,s,m,i);
                end;elseif X<=12 then
                X,t,i,S,N=A:Lt(N,x,i,S,h,t,X);
            else
                r=A[6](A:dt(M,m,L,i,t,N,X,x,s,h,A:Bt(J)));
                local u,I,Y,G,j,B,F,D=A:Bt(r);
                X,s,x,t,m,L,N,M=u,I,Y,G,j,B,F,D;
            end;elseif X<=26 then
            if X<=21 then
                X,t,i,S=A:xt(m,X,S,x,t,N,i,s);
            else
                X,t,i,S,N=A:PU(h,X,N,t,M,x,S,i);
            end;elseif X<=31 then
            if X<=28 then
                X,t,i,h=A:UU(h,X,N,x,S,t,i);
            else
                X,m,N,h=A:JU(x,s,h,N,t,m,X);
            end;elseif X<=33 then
            X,t,L=A:KU(t,X,S,L,x,i);
        else
            X,s,t,i,S=A:rU(X,i,t,s,S,x,N);
        end;
    end;
end,Vt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if B<=91 then
        if B<=90 then
            local s=A[41](v,r+3);
            local J,x,t,m,L=128*(f-128),(u-128)*2097152,16384*(Y-128),s%128,s%128;
            local Y=(s-L)*2097152;
            s=J+x+(m+Y+t);
            return 47,4+r,s,u,v,I,X,G,j,D,F,l;
        else
            return 11,r+1,f,u,v,I,X,G,j,D,F,l;
        end;elseif B<=92 then
        return 103,r,f,u,1+v,I,X,G,j,D,F,l;
    else
        local I,r,Y=f+1,93,181;
        local G,j=0,(r*((u+101)%256)+Y)%256;
        return 161,I,101,r,v,Y,G,j,A[54],A.TU,A[41](v,I+G),A[126];
    end;
end,UU=function(A,u,I,r,Y,G,j,B)
    if I<=27 then
        local I=A[41](Y,1+j);
        return I<128 and 12 or 17,j,B,I;
    else
        local A=16384*(B-128);
        local I=G-128+(A+r*128);
        return 6,3+j,I,u;
    end;
end,[103]=ipairs,nq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if v<=204 then
        if v<=203 then
            local f;
            local X=F[5];
            if Y==2 then
                return 74,X,Y,I,l,j,B,u;
            else
                return 165,r,Y,I,f,X,B,u;
            end;
        else
            local F=A[41](D,I);
            return 128<=F and 209 or 136,r,Y,I,l,j,F,u;
        end;elseif v<=205 then
        local F=G+(u-128)*128;
        return 84,r,Y,I+2,l,j,B,F;
    else
        local Y=A[41](D,I+2);
        return 128>Y and 144 or 108,r,Y,I,l,j,B,u;
    end;
end,[81]=1.540310852E9,qq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if Y<=208 then
        if Y<=207 then
            local s=A[41](v,3+l);
            local J,x,t,m,L=(D-128)*128,2097152*(X-128),(B-128)*16384,s%128,s%128;
            local B=(s-L)*2097152;
            s=m+x+B+t+J;
            return 217,4+l,r,u,I,s,G;
        else
            local B=(G-128)*16384;
            local X=j-128+f*128+B;
            return 5,l,r,u+3,I,D,X;
        end;elseif Y<=209 then
        local Y=A[41](v,u+1);
        return 128>Y and 157 or 20,l,r,u,I,Y,G;
    else
        local A,Y=(I-128)*16384,F-128;
        local I=D*128+Y+A;
        return 179,l,3+r,u,I,D,G;
    end;
end,[3246]=Vector3.new,[100]=buffer.readf64,L=function(A,u,I,r,Y,G,j,B,F)
    if F<=147 then
        if F<=146 then
            return 111,G[4],Y,r,B,j;
        else
            local D=A[41](I,Y+3);
            local v,l,f,X,s=(r-128)*128,2097152*(B-128),(u-128)*16384,D%128,D%128;
            local u=2097152*(D-s);
            s=l+(f+v+X)+u;
            return 213,G,4+Y,s,B,j;
        end;elseif F<=148 then
        local u=A[41](I,2+Y);
        return 128>u and 91 or 236,G,Y,r,B,u;
    else
        local u,F=A[25](I,Y),4+Y;
        local A=u/2;
        if 0~=u%2 then
            return 224,G,F,A,B,j;
        else
            return 87,G,F,r,A,j;
        end;
    end;
end,Eq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f)
    if l<=187 then
        if l<=186 then
            local X,s=(j-128)*16384,Y-128;
            local Y=B*128+X+s;
            return 68,3+v,D,f,Y,G;
        else
            local Y=A[41](u,3+D);
            local B,X,s,J=128*(G-128),(r-128)*2097152,16384*(I-128),Y%128;
            local I=(Y-Y%128)*2097152+(s+J)+B+X;
            return 5,v,D+4,f,j,I;
        end;elseif l<=188 then
        return 167,v,D,A[41](u,1+F),j,G;
    else
        local I=A[41](u,1);
        return 128>I and 218 or 174,v,I,f,j,G;
    end;
end,Qq=function(A,u,I,r,Y)
    if I<=6 then
        return 79,u,Y+1;elseif I<=7 then
        local I=Y+1;
        local G=A[41](r,I);
        return G>=128 and 100 or 91,I,G;
    else
        return 96,u,1+Y;
    end;
end,Lq=function(A,u,I,r,Y,G,j,B,F)
    if u<=47 then
        local D=A[31](F);
        A[29](D,0,G,r,F);
        local v=F+r;
        return 192,D,B;elseif u<=48 then
        local u=A[41](G,3+j);
        local A,r,G,F,D=(B-128)*128,2097152*(Y-128),(I-128)*16384,u%128,u%128;
        local I=(u-D)*2097152;
        D=G+r+I+(A+F);
        return 170,4+j,D;
    else
        return 100<Y and 9 or 58,j,B;
    end;
end,J=function(A,...)
    return(...)[...];
end,[104]=bit32.countrz,[123]=error,v=function(A,A,u,I,r,Y,G,j,B,F)
    if Y<=135 then
        if Y<=134 then
            local D=128*(I-128)+A;
            return 217,B,2+j,u,D;
        else
            return 37,B[3],j,r,u;
        end;elseif Y<=136 then
        return 79,B,j,1+u,I;
    else
        local A,r=16384*(u-128),G-128;
        local u=F*128+r+A;
        return 239,B,j+3,u,I;
    end;
end,Y=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X,s,J,x,t,m,L)
    if X<=110 then
        if X<=109 then
            local i=16384*(x-128);
            local S=r-128+s*128+i;
            return 67,m,3+D,L,t,S;
        else
            local r=A[41](m,I);
            return 128<=r and 77 or 66,m,D,L,r,x;
        end;elseif X<=111 then
        local I={};
        F[-1]=L;
        x[-1]=Y;
        F[-2]=I;
        x[-2]=I;
        A[70](F,j);
        A[70](x,j);
        return 127,f,D,A[v](A,nil,D,L,l,B,Y,G,F,t,J,u,nil,x),t,x;
    else
        return 228,m,D+1,L,t,x;
    end;
end,gt=function(A,u,I,r,Y,G,j,B,F,D,v,l,f,X)
    if r<=162 then
        local s=A[41](D,j+2);
        return s<128 and 31 or 0,u,v,s;elseif r<=163 then
        local r=A[41](D,j+1);
        return r>=128 and 162 or 2,u,r,l;
    else
        D(G,l,(X(F,I,Y)));
        local r,Y=1,(I*u+v)%256;
        A[54](A.TU,r,(A[126](A[41](j,B+r),Y,F)));
        return 192,A[21](A.TU,f),v,l;
    end;
end,Ht=function(A,u,I,r,Y,G,j,B,F,D)
    if I<=186 then
        if I<=185 then
            local v=A[41](F,1+Y);
            return 128<=v and 195 or 179,Y,G,v,B;
        else
            local v=A[41](u,F+2);
            return 128>v and 101 or 30,Y,G,D,v;
        end;elseif I<=187 then
        local I;
        D[j],I=A[25](u,F),4+F;
        return 57,Y,I,D,B;
    else
        local A=128*(G-128)+r;
        return 130,2+Y,A,D,B;
    end;
end,i=function(A,u,I,r,Y,G,j,B)
    if G<=62 then
        return 179,u,1+r,I;elseif G<=63 then
        local G,F,D,v=A[41](Y,3+u),128*(r-128),(B-128)*2097152,16384*(j-128);
        local j=G%128+(v+(G-G%128)*2097152+D+F);
        return 47,u+4,j,I;
    else
        local I=A[41](Y,r+1);
        return I>=128 and 132 or 182,u,r,I;
    end;
end,aq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if l<=30 then
        local f=A[41](Y,3+F);
        local Y,X,s,J,x=(v-128)*128,2097152*(I-128),(G-128)*16384,f%128,f%128;
        local I=(f-x)*2097152;
        f=X+Y+(I+(J+s));
        return 207,D,r,4+F,f;elseif l<=31 then
        local I,Y=16384*(D-128),B-128;
        return 136,u*128+(I+Y),r,3+F,v;
    else
        local u=A[41](F,j+1);
        return 128>u and 62 or 166,D,u,F,v;
    end;
end,[8]=tostring,pt=function(A,u,I,r,Y,G,j,B,F)
    if j<=209 then
        return 192,Y[4],I,r;elseif j<=210 then
        local j,D,D=1+I,0,(181+(B+214)%256*93)%256;
        A[54](A.TU,0,(A[126](A[41](G,j+0),D,214)));
        return 192,Y,-A[41](A.TU,F),r;
    else
        local A=(r-128)*16384;
        local I,r=u-128+G*128+A,B+3;
        return 145,Y,B,I;
    end;
end,[42]=next,[85]=table.create,[97]=pcall,jU=function(A,u,I)
    local r,Y,G,j,B,F,D,v,l,f,X,s,J,x,t,m,L,i,S,N,h=A:V();
    local M,W,H,V,p,a,R,T,b,e,C,U,P,o,n,K,z,Q,c,O,y,g=Y,G,I,u,j,B,F,D,v,l,f,X,s,J,x,t,m,L,i,S,N,h;
    while r do
        if M<=129 then
            if M<=64 then
                if M<=31 then
                    if M<=15 then
                        if M<=7 then
                            if M<=3 then
                                M,W,a,U,o,n,c=A:n(W,n,U,o,H,c,M,a);
                            else
                                M,W,V,a,R,z,Q=A:q(a,Q,z,V,W,R,M,H);
                            end;elseif M<=11 then
                            M,W,H,o,n=A:o(p,M,W,n,o,H,a);
                        else
                            M,a,T,U,g=A:k(R,U,O,g,M,z,H,o,c,a,T);
                        end;elseif M<=23 then
                        if M<=19 then
                            if M<=17 then
                                M,a,R,P,K=A:D(P,o,H,n,M,K,Q,z,R,a);
                            else
                                M,a,z,O=A:l(R,y,a,z,H,M,O,g);
                            end;
                        else
                            M,a,R,U,O=A:T(O,a,H,R,U,T,M,b);
                        end;elseif M<=27 then
                        M,W,a,R,C,c=A:s(a,H,T,C,W,c,O,R,y,M,e);
                    else
                        M,W,H,a,P,K=A:X(O,n,P,a,g,K,M,H,o,W,y);
                    end;elseif M<=47 then
                    if M<=39 then
                        if M<=35 then
                            M,a,R,e,P,K=A:_(M,R,P,H,n,K,e,T,o,a);
                        else
                            M,H,p,a,e,C,y=A:R(C,p,M,U,e,y,H,a);
                        end;elseif M<=43 then
                        M,p,a,R,T,o=A:e(T,H,M,R,o,a,p);
                    else
                        M,W,R,e,P=A:f(e,C,P,R,U,p,H,M,W);
                    end;elseif M<=55 then
                    if M<=51 then
                        M,a,R,C,P=A:c(o,M,C,P,a,U,H,R);
                    else
                        M,p,a,R,n=A:I(p,K,a,R,e,M,H,T,n);
                    end;elseif M<=59 then
                    M,p,a,T,O=A:F(C,R,U,M,p,o,H,a,O,y,T);elseif M<=61 then
                    M,R,T,c=A:N(M,P,z,n,R,H,T,K,b,p,a,c,o,e,V,U,Q,C);
                else
                    M,p,a,e=A:i(p,e,a,H,M,T,R);
                end;elseif M<=96 then
                if M<=80 then
                    if M<=72 then
                        if M<=68 then
                            M,W,R,U,o=A:m(R,o,z,U,n,W,Q,M);
                        else
                            M,a,R,z,y=A:z(U,T,n,R,z,H,M,y,a,K);
                        end;elseif M<=76 then
                        M,a,R,z,c=A:g(M,a,c,H,z,R);
                    else
                        M,W,a,R,C,U,n,O=A:y(T,U,O,W,b,a,C,H,M,R,n);
                    end;elseif M<=88 then
                    if M<=84 then
                        M,p,a,R,n,K=A:Z(R,p,Q,K,n,T,H,z,M,a);
                    else
                        M,p,U,Q=A:M(Q,C,P,p,R,H,U,a,M);
                    end;elseif M<=92 then
                    M,p,R,T,K,O=A:w(p,y,H,z,g,K,M,a,O,T,R);
                else
                    M,a,e,U,c=A:O(H,c,R,a,e,p,U,M);
                end;elseif M<=112 then
                if M<=104 then
                    if M<=100 then
                        M,a,R,C,P,z,c=A:Q(R,y,z,O,M,a,P,C,o,Q,c);
                    else
                        M,R,o,K,O=A:H(O,K,o,R,H,M,a,n);
                    end;elseif M<=108 then
                    M,V,p,R,b=A:u(V,H,p,b,M,a,R);
                else
                    M,H,a,T,o,Q=A:Y(V,R,c,z,e,p,P,b,a,K,n,C,M,O,U,Q,o,H,T);
                end;elseif M<=120 then
                if M<=116 then
                    M,p,a,R,K,Q=A:t(a,K,e,H,M,R,c,p,T,z,P,o,U,Q);
                else
                    M,R,e,C,Q=A:h(H,U,M,C,a,e,R,Q);
                end;elseif M<=124 then
                if M<=122 then
                    M,a,R,n=A:b(R,M,z,K,a,T,n,H);
                else
                    M,a,e,o=A:p(H,M,U,a,C,e,o);
                end;
            else
                s,J,m,Y,X,I,t=A:a(M,e,T,R,H,b,K,a,z,y);
                if s==2 then
                    M,a,R,T,K,y=J,m,Y,X,I,t;elseif s==1 then
                    return T,H,R;
                end;
            end;elseif M<=194 then
            if M<=161 then
                if M<=145 then
                    if M<=137 then
                        if M<=133 then
                            M,W,a,R,T,b,e,C=A:S(a,W,R,T,e,H,C,M,b);
                        else
                            M,W,p,R,C=A:v(U,R,C,P,M,T,p,W,e);
                        end;elseif M<=141 then
                        M,p,a,U,z=A:G(o,Q,z,a,n,p,M,H,U,c);
                    else
                        M,H,V,p,R,C,Q,O=A:A(p,R,Q,U,C,M,H,O,V,a);
                    end;elseif M<=153 then
                    if M<=149 then
                        M,W,R,C,P,g=A:L(o,H,C,R,W,g,P,M);
                    else
                        M,p,a,T,z=A:B(T,H,M,a,R,z,p);
                    end;elseif M<=157 then
                    M,p,a,R,T,e,C,K=A:d(T,U,R,C,P,p,e,a,Q,K,z,M,H);
                else
                    M,W,H,a,R,T,C,U,O=A:x(a,C,W,U,H,M,R,p,o,b,T,O,V);
                end;elseif M<=177 then
                if M<=169 then
                    if M<=165 then
                        M,W,U,c=A:Pq(R,M,c,U,H,a,W);
                    else
                        M,a,R,o,n,z=A:Uq(o,n,K,H,R,T,M,z,a);
                    end;elseif M<=173 then
                    M,p,a,n,z,Q=A:Jq(K,z,T,Q,R,M,a,n,H,p);
                else
                    M,W,a,T,e,U,P,o=A:Kq(U,e,P,W,o,H,a,M,T);
                end;elseif M<=185 then
                if M<=181 then
                    M,p,a,R,e=A:rq(T,a,R,H,e,M,p);
                else
                    M,a,R,T,C,U=A:jq(C,P,e,M,U,W,R,T,a);
                end;elseif M<=189 then
                M,a,R,T,U,z=A:Eq(H,c,Q,o,z,U,n,p,R,a,M,T);
            else
                M,p,a,R,T,P,n,c=A:Wq(H,T,a,n,O,M,e,R,P,c,p,b);
            end;elseif M<=226 then
            if M<=210 then
                if M<=202 then
                    if M<=198 then
                        M,H,a,R,e,C=A:Cq(O,H,T,P,C,a,R,o,M,e);
                    else
                        M,a,R,e,U,Q,O=A:Vq(a,H,Q,W,R,O,y,c,M,e,U);
                    end;elseif M<=206 then
                    M,p,a,R,T,b,e,o=A:nq(o,R,p,a,n,b,e,V,H,M,T);
                else
                    M,p,a,R,T,C,z=A:qq(R,T,a,M,z,Q,P,e,C,H,p,c,U);
                end;elseif M<=218 then
                N=M<=214;
                v,B,h,i,f,l,x,j=A:oq(C,a,P,e,H,z,y,o,N,W,Q,M,R);
                M,W,a,R,P,o,z,y=v,B,h,i,f,l,x,j;elseif M<=222 then
                M,V,p,a,P,K=A:kq(H,P,R,M,V,a,K,p);
            else
                M,W,R,C,P,o,z,Q=A:Dq(c,H,R,Q,z,C,P,M,W,o,O);
            end;elseif M<=242 then
            if M<=234 then
                if M<=230 then
                    M,W,H,a,n,K,O=A:lq(U,H,n,M,K,g,a,O,y,W,P);
                else
                    M,T,U,n,c=A:Tq(R,M,U,T,n,a,c,H);
                end;elseif M<=238 then
                M,p,a,R,O=A:sq(a,p,U,O,H,R,y,M,P,e,g);
            else
                M,W,a,R,T,e,C=A:Xq(H,C,R,e,W,a,T,p,M);
            end;elseif M<=250 then
            if M<=246 then
                M,a,R,o,n=A:_q(a,H,M,K,n,z,R,o);
            else
                M,R,n,K=A:Rq(n,K,M,R,H,z);
            end;elseif M<=254 then
            M,R,C,P=A:eq(p,H,M,n,R,C,P,a,o);elseif M<=256 then
            M,H,z,g=A:fq(W,z,H,M,a,g);
        else
            M,a,R,n,Q=A:cq(M,Q,W,a,R,n,H,T);
        end;
    end;
end,Tt=function(A,u,I,r,Y,G,j,B,F)
    if B<=114 then
        local D=1+G;
        local v=A[41](I,D);
        return 128>v and 34 or 202,F,D,v,I,Y;elseif B<=115 then
        local B=A[41](I,1+j);
        if 128>B then
            return 215,F,u,G,B,Y;
        else
            return 147,F,u,G,I,B;
        end;
    else
        local I,j=A[85](r),1+0;
        local A=1-j;
        return 70,{F,r+0,j,A,nil},u,G,I,Y;
    end;
end,qU={},lq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if Y<=228 then
        if Y<=227 then
            local f=16384*(F-128);
            local X=D-128+j*128+f;
            return 13,v,I,B+3,r,G,X;
        else
            local j=r-87018;
            local f,X,s=A[85](j),A[85](j),1+0;
            local A=1-s;
            return 256,{nil,s,v,j+0,A},I,B,f,X,F;
        end;elseif Y<=229 then
        local A=(F-128)*16384;
        return 60,v,D-128+128*I+A,B+3,r,G,F;
    else
        l[r]=u;
        return 259,v,I,B,r,G,F;
    end;
end,F=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if Y<=57 then
        if Y<=56 then
            local f=128*(D-128)+v;
            return 13,G,2+F,l,f;
        else
            r[j]=u;
            return 223,G,F,l,D;
        end;elseif Y<=58 then
        local u=A[41](B,G+2);
        return u>=128 and 63 or 171,G,F,u,D;
    else
        local u=A[41](B,I+1);
        return 128>u and 222 or 206,u,F,l,D;
    end;
end,U=function(A,...)
    (...)[...]=nil;
end,Xt=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if I<=119 then
        local I=(l*v+B)%256;
        A[54](r,G,(A[126](I,F,(A[41](Y,G+u)))));
        return 176,u,G,D,I,F,j,l,B,r;
    else
        local u,I,r,j=1+G,(D+125)%256,2105376125,0;
        local G,B,F=A[36],A.TU,A[25](Y,u+j);
        G(B,j,(A[126](A.qU[I],r,F)));
        B=A.oU[I];
        j=4;
        return 16,u,r,B,j,A[36],A.TU,A[25](Y,u+j),A.qU[B],A[126];
    end;
end,O=function(A,u,I,r,Y,G,j,B,F)
    if F<=94 then
        if F<=93 then
            local D=A[41](u,j+2);
            return 128>D and 137 or 114,Y,D,B,I;
        else
            local D=A[41](u,j+1);
            return 128>D and 134 or 220,Y,G,D,I;
        end;elseif F<=95 then
        return 60,Y+1,G,B,I;
    else
        local I=A[41](u,r+2);
        return I>=128 and 187 or 208,Y,G,B,I;
    end;
end,[39]=bit32.rrotate,Lt=function(A,u,I,r,Y,G,j,B)
    if B<=10 then
        if B<=9 then
            local F=128*(r-128)+Y;
            return 6,j+2,F,Y,u;
        else
            return 6,1+j,r,Y,u;
        end;elseif B<=11 then
        local B=A[41](I,j+3);
        local A,I,F,D=128*(Y-128),2097152*(u-128),16384*(G-128),B%128;
        local v=A+(2097152*(B-B%128)+(I+F)+D);
        return 2,4+j,r,v,u;
    else
        local A=128*(u-128)+G;
        return 21,2+j,r,Y,A;
    end;
end,o=function(A,A,u,I,r,Y,G,j)
    if u<=9 then
        if u<=8 then
            if 0==j then
                return 85,I,G,Y,r;
            else
                return 127,I,A,Y,r;
            end;
        else
            local A,j,B=I[1],I[4],I[2];
            local F,D=A+j,j<=0;
            j,A=F>=B,F<=B;
            B=D and j or not D and A;
            I[1]=F;
            if B then
                return 31,I,G,Y,F;
            else
                return 241,I,G,Y,r;
            end;
        end;elseif u<=10 then
        local A,u,j=I[1],I[4],I[3];
        local B,F=A+u,u<=0;
        u,A=B>=j,B<=j;
        j=F and u or not F and A;
        I[1]=B;
        if j then
            return 1,I,G,B,r;
        else
            return 24,I,G,Y,r;
        end;
    else
        return 204,I[1],G,Y,r;
    end;
end,[110]=function(A,A,A)
    return function(A)
        local u=A[1];
        local I=A[2];
        local r=A[3];
        return function()
            local A=1;
            while true do
                if A<=0 then
                    return;
                else
                    u[6][u[5]]=true;
                    I[6][I[5]]=I[6][I[5]]-I[6][I[5]]%2+1;
                    r[6][r[5]]=(678983*r[6][r[5]]+257691061)%268435456;
                    r[6][r[5]],A=(537599*r[6][r[5]]+60525575)%268435456,0;
                end;
            end;
        end;
    end;
end,Cq=function(A,u,I,r,Y,G,j,B,F,D,v)
    if D<=196 then
        if D<=195 then
            local l=A[41](I,2+B);
            return 128>l and 191 or 128,I,j,B,l,G;
        else
            return 60,I+128*(u-128),j+2,B,v,G;
        end;elseif D<=197 then
        local A=(G-128)*16384;
        local u=Y-128+128*F+A;
        return 213,I,j,3+B,v,u;
    else
        r[v]=G;
        return 175,I,j,B,v,G;
    end;
end,[74]=buffer.readstring,[49]=function(A,A,A,A)
    return function(A)
        return function(A,u,I)
            local r,Y,G,j=1,A,u,I;
            while true do
                if r<=0 then
                    return;
                else
                    A,u=game:GetService("StarterGui"),{Title=Y,Text=G};
                    u.Duration=j or 5;
                    A:SetCore("SendNotification",u);
                    r=0;
                end;
            end;
        end;
    end;
end,C={},u=function(A,u,I,r,Y,G,j,B)
    if G<=106 then
        if G<=105 then
            local F=A[41](I,1+B);
            return F>=128 and 195 or 130,u,r,B,F;
        else
            local F=A[41](I,B+2);
            return F<128 and 22 or 80,u,r,B,F;
        end;elseif G<=107 then
        return 110,u,r,B+1,Y;
    else
        local G=A[41](I,3+B);
        local A,I,F,D=128*(u-128),2097152*(r-128),16384*(j-128),G%128;
        return 242,I+((G-G%128)*2097152+(F+(A+D))),4+B,B,Y;
    end;
end,CU=function(A,u,I,r)
    local Y=A[63];
    Y();
    for A,G,j,B,F,D,v,l,f,X in u,I,r do
        Y(true,{A,G,j,B,F,D,v,l,f,X});
    end;
end,[4]=function(A,A,A,A,A)
    return function(A)
        local u=A[1];
        local I=A[2];
        local r=A[3];
        return function()
            local A=0;
            while true do
                if A<=0 then
                    u[6][u[5]]=true;
                    I[6][I[5]]=I[6][I[5]]-I[6][I[5]]%2+1;
                    r[6][r[5]],A=(867735*r[6][r[5]]+256166123)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,iq=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if I<=9 then
        if I<=8 then
            local f,X=F[4][j],F[7];
            local F=f+1;
            f=A[41](X,F);
            return 2,128>f and 26 or 18,j,X,F,f;
        else
            local F=A[41](v,3+u);
            local f,X,s,J=(l-128)*128,2097152*(G-128),(D-128)*16384,F%128;
            local G=X+(s+(f+(F-F%128)*2097152+J));
            return 2,24,j,v,4+u,G;
        end;elseif I<=10 then
        return 1;
    else
        local I,G=A[36],A[25](v,Y+u);
        I(B,Y,(A[126](A.qU[j],r,G)));
        return 2,25,A.oU[j],v,u,l;
    end;
end,[118]=type,[83]=rawget,ut=function(A,u,I,r,Y,G,j,B,F)
    if G<=191 then
        if G<=189 then
            local D=128*(j-128)+Y;
            return 2,96,F,r+2,I,D,B;elseif G<=190 then
            return 2,27,F+1,r,I,j,B;
        else
            local Y=j+128*(I-128);
            return 2,79,F,2+r,Y,j,B;
        end;elseif G<=192 then
        return 1;elseif G<=193 then
        local Y=A[41](u,2+r);
        return 2,Y>=128 and 18 or 15,F,r,I,j,Y;
    else
        local A=r+1;
        return 2,121,F,r,I,j,B;
    end;
end,Wq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f)
    if j<=191 then
        if j<=190 then
            return 217,l+1,r,F,I,D,Y,v;
        else
            local X,s,J=16384*(I-128),f-128,B*128;
            local B=s+X+J;
            return 131,l,r,F+3,B,D,Y,v;
        end;elseif j<=192 then
        local B=A[41](u,r);
        return 128>B and 112 or 219,l,r,F,I,D,B,v;elseif j<=193 then
        local j=G+128*(v-128);
        return 142,l,2+r,F,I,D,Y,j;
    else
        local G=A[41](u,1+F);
        return 128>G and 99 or 41,l,r,F,I,G,Y,v;
    end;
end,Iq=function(A)
    return true,8,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[16]=coroutine.close,[119]=function(A,u,I,r,Y,G,j,B,F,F,D,v,l,f,X,s)
    local s,J,x,t,m,L,i,S,N,h,M,W,H,V,p,a,R,T=A[85],A[97],A[109],A[126],A[108],A[79],A[98],A[59],A[41],A[36],A[25],A[54],A.WU,A[6],A[48],A[91],A[42],A.nU;
    local function b(e,C,U,U,U,P)
        local P,o,n,K,z,Q,c,O,y,g,_,Z,q,E,k,d,w,Ap=s,J,x,t,m,L,i,S,N,h,M,W,H,V,p,a,R,T;
        local function s(...)
            local J,x,t=U,C,P;
            local m,L,i,S,N=t(X),v,l;
            local v,l,X,h,M,W,H,V,p,a,R,T,C,U,P=O,w,k,n,K,z,Q,c,y,g,_,Z,q,E,d;
            local n,K,z,Q,c=o(function(...)
                local o,O,y,g,_,Z,q,E,k;
                if i==58 then
                    while true do
                        local d=f[L];
                        if d<42 then
                            if d>=21 then
                                if d>=31 then
                                    if d<36 then
                                        if d>=33 then
                                            if d<34 then
                                                m[I[L]]=G;elseif d==35 then
                                                m[F[L]]=m[D[L]]-Y[L];
                                            else
                                                m[D[L]]=m[F[L]]~=I[L];
                                            end;elseif d~=32 then
                                            m[I[L]]=m[D[L]]*m[F[L]];
                                        else
                                            m[I[L]]=e[D[L]][r[L]];
                                        end;elseif d>=39 then
                                        if d>=40 then
                                            if d~=41 then
                                                L=I[L];
                                            else
                                                m[I[L]]=A[D[L]];
                                                m[I[L+1]]=A[D[L+1]];
                                                m[I[L+2]]=A[D[L+2]];
                                                L+=2;
                                            end;
                                        else
                                            m[I[L]]=h(m[F[L]],m[D[L]]);
                                        end;elseif d<37 then
                                        m[I[L]]=M(F[L],m[D[L]]);elseif d==38 then
                                        m[F[L]]=m[I[L]]/B[L];
                                    else
                                        m[D[L]]=F;
                                    end;
                                else
                                    if d<26 then
                                        if d<23 then
                                            if d==22 then
                                                m[F[L]]=Y[L]+m[D[L]];
                                            else
                                                m[F[L]][m[D[L]]]=Y[L];
                                            end;elseif d>=24 then
                                            if d~=25 then
                                                m[F[L]]=W(I[L],m[D[L]]);
                                            else
                                                m[D[L]]=M(m[F[L]],m[I[L]]);
                                            end;
                                        else
                                            m[F[L]]=m[D[L]]+I[L];
                                        end;
                                    else
                                        if d<28 then
                                            if d==27 then
                                                m[D[L]]=J;elseif m[I[L]]~=m[D[L]]then
                                                L=F[L];
                                            end;
                                        else
                                            if d<29 then
                                                m[D[L]]=Y[L];
                                            else
                                                if d==30 then
                                                    x=m[F[L]];
                                                else
                                                    o,_=D[L]+1,I[L];
                                                    local w=L;
                                                    for up=1,F[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        I[o]=M(I[o],(h(V(_,0),127)));
                                                        F[o]=M(F[o],(h(V(_,7),127)));
                                                        D[o]=M(D[o],(h(V(_,14),127)));
                                                        f[o]=M(f[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    f[L]=84;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if d>=10 then
                                    if d>=15 then
                                        if d<18 then
                                            if d<16 then
                                                m[D[L]]={};elseif d==17 then
                                                m[I[L]]=m[F[L]]~=m[D[L]];
                                            else
                                                local w;
                                                local up,Ip,rp,Yp,Gp=F[L],B[L],Y[L],S,N;
                                                local jp,Bp,Fp=rp[-2];
                                                if jp then
                                                    local Dp=#jp/3;
                                                    if Dp>0 then
                                                        w,Bp,Fp={},Yp,Gp;
                                                        for vp=1,Dp,1 do
                                                            local Dp=(vp-1)*3;
                                                            local lp,fp=jp[Dp+3],jp[Dp+2];
                                                            if lp==2 then
                                                                Bp=Bp or{};
                                                                local Xp=Bp[fp];
                                                                if Xp then
                                                                 else
                                                                    Xp={[6]=m,[5]=fp};
                                                                    Bp[fp]=Xp;
                                                                end;
                                                                w[vp]=Xp;
                                                            else
                                                                if lp==3 then
                                                                    w[vp]=m[fp];
                                                                else
                                                                    if lp==1 then
                                                                        w[vp]=e[fp];
                                                                    else
                                                                        if lp==0 then
                                                                            Fp=Fp or{};
                                                                            local lp=Fp[fp];
                                                                            if lp then
                                                                             else
                                                                                lp={[5]=fp,[6]=m,[4]=jp[Dp+1]};
                                                                                Fp[fp]=lp;
                                                                            end;
                                                                            w[vp]=lp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        Bp,Fp=Yp,Gp;
                                                    end;
                                                else
                                                    Bp,Fp=Yp,Gp;
                                                end;
                                                Yp=rp[-1];
                                                rp[Yp]=w;
                                                Gp=Ip(v(rp,1,rp[0]));
                                                rp[Yp]=nil;
                                                m[up]=Gp;
                                                S,N=Bp,Fp;
                                            end;
                                        else
                                            if d<19 then
                                                m[F[L]]=m[D[L]]%m[I[L]];
                                            else
                                                if d~=20 then
                                                    m[I[L]]=A[D[L]];
                                                else
                                                    o=D[L];
                                                    m[o],m[o+1]=I[L],F[L];
                                                end;
                                            end;
                                        end;
                                    else
                                        if d>=12 then
                                            if d<13 then
                                                m[I[L]]=D[L];
                                            else
                                                if d==14 then
                                                    m[F[L]]=I;
                                                else
                                                    o=D[L];
                                                    _,Z,q,E=m[o],m[o+1],m[o+2],m[o+3];
                                                    m[o]=_(Z,q,E);
                                                end;
                                            end;
                                        else
                                            if d==11 then
                                                m[I[L]]=x;
                                            else
                                                local w,up,Ip=I[L],F[L],G[4];
                                                local rp=M(Ip[w],102499434);
                                                Ip[w]=rp;
                                                Ip,w=G[7],rp+1;
                                                rp=p(Ip,w);
                                                local Yp,Gp;
                                                if rp<128 then
                                                    Yp,Gp=rp,w+1;
                                                else
                                                    local jp=p(Ip,w+1);
                                                    if jp<128 then
                                                        Yp,Gp=(rp-128)*128+jp,w+2;
                                                    else
                                                        local Bp=p(Ip,w+2);
                                                        if Bp<128 then
                                                            Yp,Gp=(rp-128)*16384+(jp-128)+Bp*128,w+3;
                                                        else
                                                            local Fp=p(Ip,w+3);
                                                            Yp,Gp=(rp-128)*128+(jp-128)*2097152+(Bp-128)*16384+Fp%128+(Fp-Fp%128)*2097152,w+4;
                                                        end;
                                                    end;
                                                end;
                                                rp,w=up*16843009,Gp+Yp;
                                                local jp=w-Yp%4;
                                                for Yp=Gp,jp-1,4 do
                                                    a(Ip,Yp,(M(R(Ip,Yp),rp)));
                                                end;
                                                for rp=jp,w-1,1 do
                                                    T(Ip,rp,(M(p(Ip,rp),up)));
                                                end;
                                                Ip,jp,Gp=L,L,L;
                                                I[L]=167;
                                                F[Ip]=173;
                                                D[jp]=26;
                                                f[Gp]=84;
                                            end;
                                        end;
                                    end;
                                else
                                    if d<5 then
                                        if d>=2 then
                                            if d>=3 then
                                                if d==4 then
                                                    L=if m[D[L]]then F[L]else I[L];
                                                else
                                                    local w,up=I[L],L;
                                                    for Ip=w,F[up],1 do
                                                        m[Ip]=nil;
                                                    end;
                                                end;
                                            else
                                                m[D[L]]=F[L]-m[I[L]];
                                            end;elseif d==1 then
                                            m[D[L]]=m[I[L]]//F[L];
                                        else
                                            m[F[L]]=not m[D[L]];
                                        end;
                                    else
                                        if d>=7 then
                                            if d>=8 then
                                                if d==9 then
                                                    m[D[L]]=C[r[L]][Y[L]];
                                                else
                                                    m[I[L]]=W(r[L],m[D[L]]);
                                                end;
                                            else
                                                L=if m[D[L]]then I[L]else F[L];
                                            end;
                                        else
                                            if d==6 then
                                                o,_=I[L]+1,M(F[L],(h(M(x,(h(V(x,29),7))),536870911)));
                                                local w=L;
                                                for up=1,D[w],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    I[o]=M(I[o],(h(V(_,0),127)));
                                                    F[o]=M(F[o],(h(V(_,7),127)));
                                                    D[o]=M(D[o],(h(V(_,14),127)));
                                                    f[o]=M(f[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                f[L]=84;
                                            else
                                                m[D[L]]=m[F[L]]-m[I[L]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if d<63 then
                                if d>=52 then
                                    if d<57 then
                                        if d>=54 then
                                            if d>=55 then
                                                if d~=56 then
                                                    m[F[L]]=m[I[L]]==D[L];
                                                else
                                                    m[F[L]]=m[I[L]]-D[L];
                                                end;
                                            else
                                                m[F[L]]=M(B[L],m[I[L]]);
                                            end;elseif d==53 then
                                            m[D[L]]=D;
                                        else
                                            L=m[D[L]];
                                        end;elseif d<60 then
                                        if d>=58 then
                                            if d~=59 then
                                                m[I[L]]=m[D[L]]*F[L];
                                            else
                                                m[D[L]]=m[I[L]]//m[F[L]];
                                            end;
                                        else
                                            local w,up,Ip=I[L],r[L],m[D[L]];
                                            local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                            local up,Ip,Gp,jp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                            rp=h(up*Gp+H(h(up*jp+Ip*Gp,65535),16),4294967295);
                                            Yp=nil;
                                            repeat
                                                Gp=rp%4294967296;
                                                if Gp~=Gp then
                                                    Yp=0;
                                                    break;
                                                end;
                                                Yp=Gp-Gp%1;
                                            until true;
                                            m[w]=Yp;
                                        end;elseif d<61 then
                                        m[F[L]]=M(m[D[L]],I[L]);elseif d~=62 then
                                        m[F[L]]=D[L]*m[I[L]];
                                    else
                                        m[I[L]]=m[F[L]];
                                    end;
                                else
                                    if d<47 then
                                        if d>=44 then
                                            if d<45 then
                                                local w,up,Ip=I[L],F[L],m[D[L]];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local Gp,jp,Bp,Fp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                up=h(Gp*Bp+H(h(Gp*Fp+jp*Bp,65535),16),4294967295);
                                                Yp=nil;
                                                repeat
                                                    Ip=up%4294967296;
                                                    if Ip~=Ip then
                                                        Yp=0;
                                                        break;
                                                    end;
                                                    Yp=Ip-Ip%1;
                                                until true;
                                                m[w]=Yp;elseif d~=46 then
                                                m[I[L]](r[L]);
                                            else
                                                m[F[L]]=D[L]^m[I[L]];
                                            end;
                                        else
                                            if d~=43 then
                                                local w,up,Ip=D[L],m[I[L]],m[F[L]];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local up,Gp,jp,Bp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                Ip=h(up*jp+H(h(up*Bp+Gp*jp,65535),16),4294967295);
                                                jp=nil;
                                                repeat
                                                    Gp=Ip%4294967296;
                                                    if Gp~=Gp then
                                                        jp=0;
                                                        break;
                                                    end;
                                                    jp=Gp-Gp%1;
                                                until true;
                                                m[w]=jp;
                                            else
                                                o,_,Z,q=I[L],M(J,h(V(J,14),262143),(h(V(J,28),15))),F[L],D[L];
                                                E=q<2097152 and 7 or 14;
                                                k,g=V(q,E),h(q,H(1,E)-1);
                                                local w=L;
                                                F[w]=M(Z,14,(h(V(_,7),127)));
                                                w=L;
                                                I[w]=M(o,12,(h(_,127)));
                                                w=L;
                                                f[w]=M(k,74,(h(V(_,21),127)));
                                                w=L;
                                                D[w]=M(g,69,(h(V(_,14),127)));
                                                L-=1;
                                            end;
                                        end;
                                    else
                                        if d<49 then
                                            if d~=48 then
                                                i=I[L];
                                                L=F[L]+1;
                                                break;
                                            else
                                                m[I[L]]=m[F[L]]+B[L];
                                            end;
                                        else
                                            if d<50 then
                                                o=F[L];
                                                _,Z,q=m[o],m[o+1],m[o+2];
                                                m[o]=_(Z,q);
                                            else
                                                if d~=51 then
                                                    m[D[L]]=h(F[L],m[I[L]]);
                                                else
                                                    m[I[L]]=m[F[L]]%D[L];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if d<74 then
                                    if d<68 then
                                        if d<65 then
                                            if d==64 then
                                                J=m[D[L]];
                                            else
                                                o=e[D[L]];
                                                m[F[L]]=o[6][o[5]];
                                            end;
                                        else
                                            if d>=66 then
                                                if d~=67 then
                                                    o,_=I[L]+1,M(F[L],(h(M(J,(h(V(J,29),7))),536870911)));
                                                    local w=L;
                                                    for up=1,D[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        I[o]=M(I[o],(h(V(_,0),127)));
                                                        F[o]=M(F[o],(h(V(_,7),127)));
                                                        D[o]=M(D[o],(h(V(_,14),127)));
                                                        f[o]=M(f[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    f[L]=84;
                                                else
                                                    m[D[L]]=I[L]+m[F[L]];
                                                end;
                                            else
                                                m[I[L]]=m[D[L]][m[F[L]]];
                                            end;
                                        end;
                                    else
                                        if d<71 then
                                            if d>=69 then
                                                if d==70 then
                                                    o,_,Z,q=D[L],F[L],M(J,h(V(J,14),262143),(h(V(J,28),15))),I[L];
                                                    E=q<16384 and 7 or(q<2097152 and 14 or 21);
                                                    k,g=V(q,E),h(q,H(1,E)-1);
                                                    local w=L;
                                                    I[w]=M(g,78,(h(Z,127)));
                                                    w=L;
                                                    f[w]=M(k,16,(h(V(Z,21),127)));
                                                    w=L;
                                                    F[w]=M(_,49,(h(V(Z,7),127)));
                                                    w=L;
                                                    D[w]=M(o,81,(h(V(Z,14),127)));
                                                    L-=1;
                                                else
                                                    m[F[L]]=f;
                                                end;
                                            else
                                                m[F[L]]=m[D[L]]+m[I[L]];
                                            end;
                                        else
                                            if d<72 then
                                                m[F[L]]=e[D[L]];
                                            else
                                                if d==73 then
                                                    m[F[L]]=h(Y[L],m[D[L]]);
                                                else
                                                    o,_=D[L],m[F[L]];
                                                    m[o+1]=_;
                                                    m[o]=_[Y[L]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if d<79 then
                                        if d>=76 then
                                            if d>=77 then
                                                if d~=78 then
                                                    o,_,Z=D[L],F[L],I[L];
                                                    q,E,k=o+Z-1,o+_,U(m[o](v(m,o+1,o+_)));
                                                    X(k,1,Z,o,m);
                                                else
                                                    o=I[L];
                                                    m[o],m[o+1]=m[F[L]],m[D[L]];
                                                end;
                                            else
                                                m[I[L]]=M(r[L],B[L]);
                                            end;
                                        else
                                            if d==75 then
                                                m[D[L]]=h(m[F[L]],I[L]);
                                            else
                                                m[F[L]]=m[D[L]]+m[I[L]];
                                                m[F[L+1]]=m[D[L+1]]+m[I[L+1]];
                                                local w,up,Ip=I[L+2],m[D[L+2]];
                                                repeat
                                                    local rp=up%4294967296;
                                                    if rp~=rp then
                                                        Ip=0;
                                                        break;
                                                    end;
                                                    Ip=rp-rp%1;
                                                until true;
                                                m[w]=Ip;
                                                L+=2;
                                            end;
                                        end;
                                    else
                                        if d<82 then
                                            if d>=80 then
                                                if d==81 then
                                                    m[F[L]][D[L]]=Y[L];
                                                else
                                                    m[I[L]]=M(m[F[L]],B[L]);
                                                end;
                                            else
                                                local w,up,Ip=I[L],m[D[L]];
                                                repeat
                                                    local rp=up%4294967296;
                                                    if rp~=rp then
                                                        Ip=0;
                                                        break;
                                                    end;
                                                    Ip=rp-rp%1;
                                                until true;
                                                m[w]=Ip;
                                            end;elseif d>=83 then
                                            if not(d==84)then
                                                L=m[F[L]];
                                            end;elseif m[D[L]]~=I[L]then
                                            L=F[L];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        L+=1;
                    end;
                else
                end;
                if i==240 then
                    while true do
                        local d=D[L];
                        if d<37 then
                            if d>=18 then
                                if d<27 then
                                    if d<22 then
                                        if d>=20 then
                                            if d~=21 then
                                                m[f[L]]=m[I[L]]+m[F[L]];
                                                m[f[L+1]]=m[I[L+1]]+m[F[L+1]];
                                                L+=1;
                                            else
                                                o=e[F[L]];
                                                o[6][o[5]]=Y[L];
                                            end;
                                        else
                                            if d==19 then
                                                local w,up,Ip=F[L],M(I[L],(h(M(x,(h(V(x,29),7))),536870911))),G[4];
                                                local rp=M(Ip[w],102499434);
                                                Ip[w]=rp;
                                                w,Ip=G[7],rp+1;
                                                rp=p(w,Ip);
                                                local Yp,Gp;
                                                if rp<128 then
                                                    Yp,Gp=rp,Ip+1;
                                                else
                                                    local jp=p(w,Ip+1);
                                                    if jp<128 then
                                                        Yp,Gp=(rp-128)*128+jp,Ip+2;
                                                    else
                                                        local Bp=p(w,Ip+2);
                                                        if Bp<128 then
                                                            Yp,Gp=(rp-128)*16384+(jp-128)+Bp*128,Ip+3;
                                                        else
                                                            local Fp=p(w,Ip+3);
                                                            Yp,Gp=(rp-128)*128+(jp-128)*2097152+(Bp-128)*16384+Fp%128+(Fp-Fp%128)*2097152,Ip+4;
                                                        end;
                                                    end;
                                                end;
                                                rp,Ip=up*16843009,Gp+Yp;
                                                local jp=Ip-Yp%4;
                                                for Yp=Gp,jp-1,4 do
                                                    a(w,Yp,(M(R(w,Yp),rp)));
                                                end;
                                                for Yp=jp,Ip-1,1 do
                                                    T(w,Yp,(M(p(w,Yp),up)));
                                                end;
                                                rp,Gp,up=L,L,L;
                                                F[L]=214;
                                                I[rp]=165;
                                                f[Gp]=67;
                                                D[up]=32;
                                            else
                                                m[f[L]]=e[F[L]][Y[L]];
                                            end;
                                        end;
                                    else
                                        if d<24 then
                                            if d~=23 then
                                                m[I[L]]=m[F[L]]*m[f[L]];
                                            else
                                                o=e[I[L]];
                                                m[F[L]]=o[6][o[5]];
                                            end;
                                        else
                                            if d<25 then
                                                L=f[L];
                                            else
                                                if d==26 then
                                                    o,_,Z,q=F[L],f[L],M(x,h(V(x,14),262143),(h(V(x,28),15))),I[L];
                                                    E=q<2097152 and 7 or 14;
                                                    k,g=h(q,H(1,E)-1),V(q,E);
                                                    local w=L;
                                                    F[w]=M(o,20,(h(Z,127)));
                                                    w=L;
                                                    f[w]=M(_,10,(h(V(Z,14),127)));
                                                    w=L;
                                                    I[w]=M(k,83,(h(V(Z,7),127)));
                                                    w=L;
                                                    D[w]=M(g,14,(h(V(Z,21),127)));
                                                    L-=1;
                                                else
                                                    if m[f[L]]~=I[L]then
                                                        L=F[L];
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if d<32 then
                                        if d<29 then
                                            if d~=28 then
                                                m[I[L]]=e[f[L]];
                                            else
                                                m[f[L]]=r[L];
                                            end;
                                        else
                                            if d<30 then
                                                m[F[L]]=m[I[L]]~=j[L];
                                            else
                                                if d==31 then
                                                    o,_=F[L]+1,f[L];
                                                    local w=L;
                                                    for up=1,I[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        F[o]=M(F[o],(h(V(_,0),127)));
                                                        I[o]=M(I[o],(h(V(_,7),127)));
                                                        f[o]=M(f[o],(h(V(_,14),127)));
                                                        D[o]=M(D[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    D[L]=32;
                                                else
                                                    i=I[L];
                                                    L=F[L]+1;
                                                    break;
                                                end;
                                            end;
                                        end;
                                    else
                                        if d>=34 then
                                            if d<35 then
                                                o=F[L];
                                                _,Z,q=m[o],m[o+1],m[o+2];
                                                m[o]=_(Z,q);
                                            else
                                                if d~=36 then
                                                    m[F[L]]=m[f[L]]+Y[L];
                                                else
                                                    L=m[I[L]];
                                                end;
                                            end;
                                        else
                                            if not(d~=33)then
                                                x=m[I[L]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if d<9 then
                                    if d<4 then
                                        if d>=2 then
                                            if d==3 then
                                                local w,up,Ip=F[L],f[L],G[4];
                                                local rp=M(Ip[w],102499434);
                                                Ip[w]=rp;
                                                Ip,w=G[7],rp+1;
                                                rp=p(Ip,w);
                                                local Yp,Gp;
                                                if rp<128 then
                                                    Yp,Gp=rp,w+1;
                                                else
                                                    local jp=p(Ip,w+1);
                                                    if jp<128 then
                                                        Yp,Gp=(rp-128)*128+jp,w+2;
                                                    else
                                                        local Bp=p(Ip,w+2);
                                                        if Bp<128 then
                                                            Yp,Gp=(rp-128)*16384+(jp-128)+Bp*128,w+3;
                                                        else
                                                            local Fp=p(Ip,w+3);
                                                            Yp,Gp=(rp-128)*128+(jp-128)*2097152+(Bp-128)*16384+Fp%128+(Fp-Fp%128)*2097152,w+4;
                                                        end;
                                                    end;
                                                end;
                                                rp,w=up*16843009,Gp+Yp;
                                                local jp=w-Yp%4;
                                                for Bp=Gp,jp-1,4 do
                                                    a(Ip,Bp,(M(R(Ip,Bp),rp)));
                                                end;
                                                for rp=jp,w-1,1 do
                                                    T(Ip,rp,(M(p(Ip,rp),up)));
                                                end;
                                                Yp,Gp,w=L,L,L;
                                                F[L]=137;
                                                f[Yp]=8;
                                                I[Gp]=43;
                                                D[w]=32;
                                            else
                                                m[I[L]]=m[F[L]]-m[f[L]];
                                            end;elseif d==1 then
                                            m[F[L]]=W(m[I[L]],m[f[L]]);
                                        else
                                            m[f[L]]=F[L]*m[I[L]];
                                        end;elseif d>=6 then
                                        if d>=7 then
                                            if d~=8 then
                                                m[f[L]]=P(m[F[L]]);
                                            else
                                                local w,up,Ip=I[L],F[L],j[L];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local Ip,Gp,jp,Bp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                rp=h(Ip*jp+H(h(Ip*Bp+Gp*jp,65535),16),4294967295);
                                                Yp=nil;
                                                repeat
                                                    up=rp%4294967296;
                                                    if up~=up then
                                                        Yp=0;
                                                        break;
                                                    end;
                                                    Yp=up-up%1;
                                                until true;
                                                m[w]=Yp;
                                            end;
                                        else
                                            m[f[L]]=J;
                                        end;elseif d==5 then
                                        m[f[L]]=#m[I[L]];
                                    else
                                        m[F[L]]=m[f[L]][Y[L]];
                                    end;
                                else
                                    if d>=13 then
                                        if d<15 then
                                            if d==14 then
                                                m[I[L]]=m[F[L]]==m[f[L]];
                                            else
                                                m[f[L]]=m[I[L]]+m[F[L]];
                                            end;
                                        else
                                            if d<16 then
                                                m[I[L]]=C[j[L]];
                                            else
                                                if d==17 then
                                                    m[f[L]]=m[I[L]]+m[F[L]];
                                                    m[f[L+1]]=m[I[L+1]]+m[F[L+1]];
                                                    local w,up,Ip=f[L+2],m[F[L+2]];
                                                    repeat
                                                        local rp=up%4294967296;
                                                        if rp~=rp then
                                                            Ip=0;
                                                            break;
                                                        end;
                                                        Ip=rp-rp%1;
                                                    until true;
                                                    m[w]=Ip;
                                                    L+=2;
                                                else
                                                    o,_,Z=F[L],f[L],I[L];
                                                    q=o+_;
                                                    E=m[q];
                                                    k=E.n;
                                                    g=_+k-1;
                                                    E.n=g;
                                                    X(E,1,k,_,E);
                                                    X(m,o+1,q-1,1,E);
                                                    m[o]=U(m[o](v(E,1,E.n)));
                                                end;
                                            end;
                                        end;
                                    else
                                        if d<11 then
                                            if d==10 then
                                                local w,up,Ip=I[L],m[F[L]],f[L];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local up,Gp,jp,Bp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                Ip=h(up*jp+H(h(up*Bp+Gp*jp,65535),16),4294967295);
                                                jp=nil;
                                                repeat
                                                    Gp=Ip%4294967296;
                                                    if Gp~=Gp then
                                                        jp=0;
                                                        break;
                                                    end;
                                                    jp=Gp-Gp%1;
                                                until true;
                                                m[w]=jp;
                                            else
                                                m[F[L]]=m[f[L]]//m[I[L]];
                                            end;elseif d==12 then
                                            local w,up,Ip=F[L],m[I[L]],m[f[L]];
                                            local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                            local up,Gp,jp,Bp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                            Ip=h(up*jp+H(h(up*Bp+Gp*jp,65535),16),4294967295);
                                            rp=nil;
                                            repeat
                                                Gp=Ip%4294967296;
                                                if Gp~=Gp then
                                                    rp=0;
                                                    break;
                                                end;
                                                rp=Gp-Gp%1;
                                            until true;
                                            m[w]=rp;
                                        else
                                            m[I[L]]=M(m[f[L]],m[F[L]]);
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if d>=55 then
                                if d<64 then
                                    if d>=59 then
                                        if d<61 then
                                            if d~=60 then
                                                m[f[L]]=m[I[L]](v(m[F[L]],1,m[F[L]].n));
                                            else
                                                m[f[L]]=W(I[L],m[F[L]]);
                                            end;
                                        else
                                            if d>=62 then
                                                if d==63 then
                                                    m[f[L]]=m[I[L]]-F[L];
                                                else
                                                    o=I[L];
                                                    m[o],m[o+1]=f[L],F[L];
                                                end;
                                            else
                                                m[f[L]]=F[L];
                                            end;
                                        end;
                                    else
                                        if d>=57 then
                                            if d~=58 then
                                                o,_,Z=f[L],F[L],I[L];
                                                q=o+_;
                                                m[o]=U(m[o](v(m,o+1,q)));
                                            else
                                                local w,up,Ip=f[L],m[F[L]];
                                                repeat
                                                    local rp=up%4294967296;
                                                    if rp~=rp then
                                                        Ip=0;
                                                        break;
                                                    end;
                                                    Ip=rp-rp%1;
                                                until true;
                                                m[w]=Ip;
                                            end;
                                        else
                                            if d==56 then
                                                m[F[L]]=h(Y[L],m[f[L]]);elseif m[I[L]]~=r[L]then
                                                L=f[L];
                                            end;
                                        end;
                                    end;
                                else
                                    if d<69 then
                                        if d<66 then
                                            if d==65 then
                                                L=if m[f[L]]then I[L]else F[L];
                                            else
                                                m[f[L]]=not m[F[L]];
                                            end;elseif d<67 then
                                            m[I[L]]=f[L]-m[F[L]];elseif d~=68 then
                                            m[f[L]]=M(I[L],m[F[L]]);
                                        else
                                            m[I[L]]=A[F[L]];
                                        end;elseif d<71 then
                                        if d==70 then
                                            m[F[L]]=m[I[L]]/j[L];
                                        else
                                            m[I[L]]=f[L]+m[F[L]];
                                        end;elseif d>=72 then
                                        if d~=73 then
                                            m[F[L]]=C[j[L]][Y[L]];
                                        else
                                            m[I[L]]=m[f[L]];
                                        end;
                                    else
                                        local w,up,Ip=F[L],Y[L],m[f[L]];
                                        local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                        local Gp,jp,Bp,Fp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                        up=h(Gp*Bp+H(h(Gp*Fp+jp*Bp,65535),16),4294967295);
                                        Ip=nil;
                                        repeat
                                            Gp=up%4294967296;
                                            if Gp~=Gp then
                                                Ip=0;
                                                break;
                                            end;
                                            Ip=Gp-Gp%1;
                                        until true;
                                        m[w]=Ip;
                                    end;
                                end;
                            else
                                if d<46 then
                                    if d>=41 then
                                        if d<43 then
                                            if d~=42 then
                                                m[F[L]]=f[L]^m[I[L]];
                                            else
                                                m[F[L]]=W(j[L],m[I[L]]);
                                            end;
                                        else
                                            if d>=44 then
                                                if d~=45 then
                                                    o,_=F[L]+1,M(I[L],(h(M(x,(h(V(x,29),7))),536870911)));
                                                    local w=L;
                                                    for up=1,f[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        F[o]=M(F[o],(h(V(_,0),127)));
                                                        I[o]=M(I[o],(h(V(_,7),127)));
                                                        f[o]=M(f[o],(h(V(_,14),127)));
                                                        D[o]=M(D[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    D[L]=32;
                                                else
                                                    m[F[L]]=m[I[L]]*f[L];
                                                end;
                                            else
                                                m[F[L]]=m[I[L]]+f[L];
                                            end;
                                        end;
                                    else
                                        if d>=39 then
                                            if d~=40 then
                                                o=f[L];
                                                _,Z,q,E=m[o],m[o+1],m[o+2],m[o+3];
                                                m[o]=_(Z,q,E);
                                            else
                                                o,_,Z,q=F[L],M(x,h(V(x,14),262143),(h(V(x,28),15))),f[L],I[L];
                                                E=o<16384 and 7 or(o<2097152 and 14 or 21);
                                                k,g=V(o,E),h(o,H(1,E)-1);
                                                local w=L;
                                                f[w]=M(Z,37,(h(V(_,14),127)));
                                                w=L;
                                                D[w]=M(k,119,(h(V(_,21),127)));
                                                w=L;
                                                I[w]=M(q,73,(h(V(_,7),127)));
                                                w=L;
                                                F[w]=M(g,30,(h(_,127)));
                                                L-=1;
                                            end;
                                        else
                                            if d~=38 then
                                                m[I[L]]=m[f[L]]==F[L];
                                            else
                                                m[I[L]]=M(r[L],m[f[L]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if d<50 then
                                        if d>=48 then
                                            if d==49 then
                                                local w,up,Ip=I[L],F[L],m[f[L]];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local up,Ip,Gp,jp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                rp=h(up*Gp+H(h(up*jp+Ip*Gp,65535),16),4294967295);
                                                up=nil;
                                                repeat
                                                    jp=rp%4294967296;
                                                    if jp~=jp then
                                                        up=0;
                                                        break;
                                                    end;
                                                    up=jp-jp%1;
                                                until true;
                                                m[w]=up;
                                            else
                                                m[f[L]]=M(m[I[L]],r[L]);
                                            end;elseif d==47 then
                                            m[F[L]]=x;
                                        else
                                            m[F[L]]=h(f[L],m[I[L]]);
                                        end;
                                    else
                                        if d<52 then
                                            if d==51 then
                                                m[f[L]]=m[I[L]]();
                                            else
                                                o,_=F[L]+1,M(I[L],(h(M(J,(h(V(J,29),7))),536870911)));
                                                local w=L;
                                                for up=1,f[w],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    F[o]=M(F[o],(h(V(_,0),127)));
                                                    I[o]=M(I[o],(h(V(_,7),127)));
                                                    f[o]=M(f[o],(h(V(_,14),127)));
                                                    D[o]=M(D[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                D[L]=32;
                                            end;
                                        else
                                            if d<53 then
                                                J=m[f[L]];
                                            else
                                                if d~=54 then
                                                    o,_=f[L],m[F[L]];
                                                    m[o+1]=_;
                                                    m[o]=_[Y[L]];
                                                else
                                                    m[I[L]]=j[L]+m[F[L]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        L+=1;
                    end;
                else
                end;
                if i==28 then
                    while true do
                        local d=F[L];
                        if d>=42 then
                            if d>=63 then
                                if d<73 then
                                    if d>=68 then
                                        if d<70 then
                                            if d==69 then
                                                o,_,Z=I[L],D[L],f[L];
                                                q=o+_;
                                                m[o]=U(m[o](v(m,o+1,q)));
                                            else
                                                if S then
                                                    local w,up=S,f[L];
                                                    local Ip=w[up];
                                                    if Ip then
                                                        Ip[6]=Ip;
                                                        Ip[4]=m[up];
                                                        Ip[5]=4;
                                                        w[up]=nil;
                                                    end;
                                                    up,w=S,D[L];
                                                    Ip=up[w];
                                                    if Ip then
                                                        Ip[6]=Ip;
                                                        Ip[4]=m[w];
                                                        Ip[5]=4;
                                                        up[w]=nil;
                                                    end;
                                                    w,up=S,I[L];
                                                    Ip=w[up];
                                                    if Ip then
                                                        Ip[6]=Ip;
                                                        Ip[4]=m[up];
                                                        Ip[5]=4;
                                                        w[up]=nil;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if d<71 then
                                                i=f[L];
                                                L=I[L]+1;
                                                break;elseif d==72 then
                                                o,_=I[L]+1,M(f[L],(h(M(J,(h(V(J,29),7))),536870911)));
                                                local w=L;
                                                for up=1,D[w],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    I[o]=M(I[o],(h(V(_,0),127)));
                                                    f[o]=M(f[o],(h(V(_,7),127)));
                                                    D[o]=M(D[o],(h(V(_,14),127)));
                                                    F[o]=M(F[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                F[L]=79;
                                            else
                                                m[D[L]]=m[I[L]](v(m[f[L]],1,m[f[L]].n));
                                            end;
                                        end;
                                    else
                                        if d>=65 then
                                            if d>=66 then
                                                if d~=67 then
                                                    o,_,Z=I[L],f[L],D[L];
                                                    q,E=o+Z-1,o+_;
                                                    k=m[E];
                                                    g=k.n;
                                                    y=_+g-1;
                                                    k.n=y;
                                                    X(k,1,g,_,k);
                                                    X(m,o+1,E-1,1,k);
                                                    O=U(m[o](v(k,1,k.n)));
                                                    X(O,1,Z,o,m);
                                                else
                                                    o,_=I[L]+1,M(f[L],(h(M(x,(h(V(x,29),7))),536870911)));
                                                    local w=L;
                                                    for up=1,D[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        I[o]=M(I[o],(h(V(_,0),127)));
                                                        f[o]=M(f[o],(h(V(_,7),127)));
                                                        D[o]=M(D[o],(h(V(_,14),127)));
                                                        F[o]=M(F[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    F[L]=79;
                                                end;
                                            else
                                                local w,up,Ip=I[L],B[L],m[f[L]];
                                                local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                local up,Ip,Gp,jp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                rp=h(up*Gp+H(h(up*jp+Ip*Gp,65535),16),4294967295);
                                                jp=nil;
                                                repeat
                                                    Yp=rp%4294967296;
                                                    if Yp~=Yp then
                                                        jp=0;
                                                        break;
                                                    end;
                                                    jp=Yp-Yp%1;
                                                until true;
                                                m[w]=jp;
                                            end;
                                        else
                                            if d~=64 then
                                                m[D[L]]=W(m[I[L]],j[L]);
                                            else
                                                m[D[L]]=e[I[L]];
                                            end;
                                        end;
                                    end;
                                else
                                    if d<78 then
                                        if d<75 then
                                            if d==74 then
                                                m[I[L]]=B[L]..m[f[L]];
                                            else
                                                m[f[L]]=f;
                                            end;elseif d<76 then
                                            J=m[D[L]];elseif d~=77 then
                                            m[D[L]]=m[I[L]]/j[L];
                                        else
                                            L=if m[D[L]]then f[L]else I[L];
                                        end;elseif d>=81 then
                                        if d>=82 then
                                            if d~=83 then
                                                local w,up,Ip=f[L],m[I[L]];
                                                repeat
                                                    local rp=up%4294967296;
                                                    if rp~=rp then
                                                        Ip=0;
                                                        break;
                                                    end;
                                                    Ip=rp-rp%1;
                                                until true;
                                                m[w]=Ip;
                                            else
                                                m[D[L]]=F;
                                            end;
                                        else
                                            m[D[L]](m[f[L]],m[I[L]]);
                                        end;elseif d>=79 then
                                        if not(d~=80)then
                                            m[I[L]](j[L]);
                                        end;
                                    else
                                        m[D[L]]=h(j[L],m[I[L]]);
                                    end;
                                end;
                            else
                                if d>=52 then
                                    if d>=57 then
                                        if d>=60 then
                                            if d<61 then
                                                m[D[L]]=m[f[L]]-Y[L];elseif d~=62 then
                                                m[f[L]]=I[L]^m[D[L]];
                                            else
                                                m[f[L]]=Y[L]+m[D[L]];
                                            end;elseif d<58 then
                                            m[I[L]]=M(B[L],m[f[L]]);elseif d==59 then
                                            m[D[L]]=m[I[L]]-f[L];
                                        else
                                            m[f[L]]=C[B[L]][Y[L]];
                                        end;
                                    else
                                        if d<54 then
                                            if d==53 then
                                                m[f[L]](m[I[L]]);
                                            else
                                                o=e[I[L]];
                                                m[D[L]]=o[6][o[5]];
                                            end;
                                        else
                                            if d<55 then
                                                m[D[L]]=f[L]-m[I[L]];
                                            else
                                                if d~=56 then
                                                    o,_=f[L]+1,I[L];
                                                    local w=L;
                                                    for up=1,D[w],1 do
                                                        _=h(M(_,(H(_,13))),536870911);
                                                        _=M(_,(V(_,13)));
                                                        _=h(M(_,(H(_,14))),536870911);
                                                        I[o]=M(I[o],(h(V(_,0),127)));
                                                        f[o]=M(f[o],(h(V(_,7),127)));
                                                        D[o]=M(D[o],(h(V(_,14),127)));
                                                        F[o]=M(F[o],(h(V(_,21),127)));
                                                        o=o+1;
                                                    end;
                                                    F[L]=79;
                                                else
                                                    m[D[L]]=D;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if d>=47 then
                                        if d>=49 then
                                            if d<50 then
                                                m[f[L]]=m[I[L]]~=D[L];elseif d==51 then
                                                m[I[L]]=G;
                                            else
                                                m[I[L]]=P(m[f[L]]);
                                            end;
                                        else
                                            if d==48 then
                                                o,_,Z=D[L],I[L],f[L];
                                                q,E,k=o+Z-1,o+_,U(m[o](v(m,o+1,o+_)));
                                                X(k,1,Z,o,m);
                                            else
                                                m[f[L]]=m[I[L]]==D[L];
                                            end;
                                        end;
                                    else
                                        if d>=44 then
                                            if d<45 then
                                                m[f[L]]=m[D[L]]-m[I[L]];elseif d~=46 then
                                                m[D[L]]=m[f[L]]//I[L];
                                            else
                                                m[f[L]]=D[L];
                                            end;elseif d==43 then
                                            m[I[L]]=M(m[D[L]],j[L]);
                                        else
                                            L=if m[f[L]]then I[L]else D[L];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if d>=21 then
                                if d>=31 then
                                    if d<36 then
                                        if d>=33 then
                                            if d<34 then
                                                m[f[L]]=m[D[L]]+Y[L];
                                            else
                                                if d==35 then
                                                    o,_=D[L],m[I[L]];
                                                    m[o+1]=_;
                                                    m[o]=_[j[L]];
                                                else
                                                    m[f[L]]=e[D[L]][Y[L]];
                                                end;
                                            end;
                                        else
                                            if d==32 then
                                                m[f[L]]=Y[L];
                                            else
                                                o,_,Z,q=M(x,h(V(x,14),262143),(h(V(x,28),15))),D[L],f[L],I[L];
                                                E=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                                k,g=h(Z,H(1,E)-1),V(Z,E);
                                                local w=L;
                                                f[w]=M(k,96,(h(V(o,7),127)));
                                                w=L;
                                                F[w]=M(g,124,(h(V(o,21),127)));
                                                w=L;
                                                D[w]=M(_,88,(h(V(o,14),127)));
                                                w=L;
                                                I[w]=M(q,98,(h(o,127)));
                                                L-=1;
                                            end;
                                        end;
                                    else
                                        if d>=39 then
                                            if d>=40 then
                                                if d~=41 then
                                                    local w,up,Ip=D[L],f[L],m[I[L]];
                                                    local rp,Yp=h(up,4294967295),h(Ip,4294967295);
                                                    local up,Ip,Gp,jp=h(rp,65535),V(rp,16),h(Yp,65535),V(Yp,16);
                                                    rp=h(up*Gp+H(h(up*jp+Ip*Gp,65535),16),4294967295);
                                                    Gp=nil;
                                                    repeat
                                                        Ip=rp%4294967296;
                                                        if Ip~=Ip then
                                                            Gp=0;
                                                            break;
                                                        end;
                                                        Gp=Ip-Ip%1;
                                                    until true;
                                                    m[w]=Gp;
                                                else
                                                    o,_,Z,q=M(x,h(V(x,14),262143),(h(V(x,28),15))),f[L],I[L],D[L];
                                                    E=Z<2097152 and 7 or 14;
                                                    k,g=V(Z,E),h(Z,H(1,E)-1);
                                                    local w=L;
                                                    D[w]=M(q,77,(h(V(o,14),127)));
                                                    w=L;
                                                    F[w]=M(k,8,(h(V(o,21),127)));
                                                    w=L;
                                                    I[w]=M(g,57,(h(o,127)));
                                                    w=L;
                                                    f[w]=M(_,23,(h(V(o,7),127)));
                                                    L-=1;
                                                end;
                                            else
                                                m[I[L]]=m[f[L]]();
                                            end;
                                        else
                                            if d<37 then
                                                m[I[L]]=W(B[L],m[f[L]]);elseif d==38 then
                                                m[D[L]]=h(m[f[L]],m[I[L]]);
                                            else
                                                m[I[L]]=f[L]*m[D[L]];
                                            end;
                                        end;
                                    end;
                                else
                                    if d<26 then
                                        if d<23 then
                                            if d==22 then
                                                m[D[L]]=not m[I[L]];
                                            else
                                                m[f[L]]=D[L]+m[I[L]];
                                            end;elseif d>=24 then
                                            if d==25 then
                                                m[I[L]]=m[D[L]]*m[f[L]];
                                            else
                                                m[f[L]]=m[I[L]];
                                            end;
                                        else
                                            m[D[L]]=J;
                                        end;
                                    else
                                        if d<28 then
                                            if d==27 then
                                                m[I[L]]=x;
                                            else
                                                m[D[L]]=m[f[L]]~=m[I[L]];
                                            end;
                                        else
                                            if d<29 then
                                                m[I[L]]=m[D[L]]+f[L];
                                            else
                                                if d==30 then
                                                    o,_,Z=f[L],I[L],D[L];
                                                    q=o+_;
                                                    E=m[q];
                                                    k=E.n;
                                                    g=_+k-1;
                                                    E.n=g;
                                                    X(E,1,k,_,E);
                                                    X(m,o+1,q-1,1,E);
                                                    m[o]=U(m[o](v(E,1,E.n)));
                                                else
                                                    L=m[f[L]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if d<10 then
                                    if d>=5 then
                                        if d<7 then
                                            if d~=6 then
                                                m[f[L]]=U(m[D[L]](v(m[I[L]],1,m[I[L]].n)));
                                            else
                                                L=I[L];
                                            end;elseif d<8 then
                                            m[D[L]]=m[I[L]]+m[f[L]];elseif d==9 then
                                            m[I[L]]=M(m[D[L]],m[f[L]]);
                                        else
                                            m[D[L]]=C[j[L]];
                                        end;
                                    else
                                        if d<2 then
                                            if d~=1 then
                                                m[f[L]]=m[I[L]]//m[D[L]];
                                            else
                                                local w,up,Ip=D[L],I[L],G[4];
                                                local rp=M(Ip[w],102499434);
                                                Ip[w]=rp;
                                                Ip,w=G[7],rp+1;
                                                rp=p(Ip,w);
                                                local Yp,Gp;
                                                if rp<128 then
                                                    Yp,Gp=rp,w+1;
                                                else
                                                    local jp=p(Ip,w+1);
                                                    if jp<128 then
                                                        Yp,Gp=(rp-128)*128+jp,w+2;
                                                    else
                                                        local Bp=p(Ip,w+2);
                                                        if Bp<128 then
                                                            Yp,Gp=(rp-128)*16384+(jp-128)+Bp*128,w+3;
                                                        else
                                                            local Fp=p(Ip,w+3);
                                                            Yp,Gp=(rp-128)*128+(jp-128)*2097152+(Bp-128)*16384+Fp%128+(Fp-Fp%128)*2097152,w+4;
                                                        end;
                                                    end;
                                                end;
                                                rp,w=up*16843009,Gp+Yp;
                                                local jp=w-Yp%4;
                                                for Bp=Gp,jp-1,4 do
                                                    a(Ip,Bp,(M(R(Ip,Bp),rp)));
                                                end;
                                                for a=jp,w-1,1 do
                                                    T(Ip,a,(M(p(Ip,a),up)));
                                                end;
                                                up,Yp,w=L,L,L;
                                                D[L]=32;
                                                I[up]=129;
                                                f[Yp]=68;
                                                F[w]=79;
                                            end;
                                        else
                                            if d>=3 then
                                                if d==4 then
                                                    m[I[L]]=m[D[L]](m[f[L]]);
                                                else
                                                    local p,a,R=D[L],Y[L],j[L];
                                                    local T,w=h(a,4294967295),h(R,4294967295);
                                                    local a,up,Ip,rp=h(T,65535),V(T,16),h(w,65535),V(w,16);
                                                    R=h(a*Ip+H(h(a*rp+up*Ip,65535),16),4294967295);
                                                    w=nil;
                                                    repeat
                                                        a=R%4294967296;
                                                        if a~=a then
                                                            w=0;
                                                            break;
                                                        end;
                                                        w=a-a%1;
                                                    until true;
                                                    m[p]=w;
                                                end;
                                            else
                                                o=D[L];
                                                m[o],m[o+1]=m[I[L]],m[f[L]];
                                            end;
                                        end;
                                    end;
                                else
                                    if d>=15 then
                                        if d<18 then
                                            if d>=16 then
                                                if d~=17 then
                                                    m[I[L]]=A[D[L]];
                                                else
                                                    m[f[L]]=I;
                                                end;
                                            else
                                                local p,a=I[L],L;
                                                for R=p,f[a],1 do
                                                    m[R]=nil;
                                                end;
                                            end;elseif d<19 then
                                            m[I[L]]=m[f[L]][B[L]];elseif d==20 then
                                            local p;
                                            local a,R,T,w,up=f[L],Y[L],B[L],S,N;
                                            local Ip,rp,Yp=T[-2];
                                            if Ip then
                                                local Gp=#Ip/3;
                                                if Gp>0 then
                                                    p,rp,Yp={},w,up;
                                                    for jp=1,Gp,1 do
                                                        local Gp=(jp-1)*3;
                                                        local Bp,Fp=Ip[Gp+3],Ip[Gp+2];
                                                        if Bp==2 then
                                                            rp=rp or{};
                                                            local Dp=rp[Fp];
                                                            if Dp then
                                                             else
                                                                Dp={[6]=m,[5]=Fp};
                                                                rp[Fp]=Dp;
                                                            end;
                                                            p[jp]=Dp;
                                                        else
                                                            if Bp==3 then
                                                                p[jp]=m[Fp];
                                                            else
                                                                if Bp==1 then
                                                                    p[jp]=e[Fp];
                                                                else
                                                                    if Bp==0 then
                                                                        Yp=Yp or{};
                                                                        local Bp=Yp[Fp];
                                                                        if Bp then
                                                                         else
                                                                            Bp={[5]=Fp,[6]=m,[4]=Ip[Gp+1]};
                                                                            Yp[Fp]=Bp;
                                                                        end;
                                                                        p[jp]=Bp;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                else
                                                    rp,Yp=w,up;
                                                end;
                                            else
                                                rp,Yp=w,up;
                                            end;
                                            Ip=T[-1];
                                            T[Ip]=p;
                                            up=R(v(T,1,T[0]));
                                            T[Ip]=nil;
                                            m[a]=up;
                                            S,N=rp,Yp;
                                        else
                                            m[f[L]]=m[I[L]]*D[L];
                                        end;
                                    else
                                        if d<12 then
                                            if d==11 then
                                                m[I[L]]=m[f[L]](B[L]);
                                            else
                                                m[f[L]]=M(m[D[L]],I[L]);
                                            end;
                                        else
                                            if d<13 then
                                                o=D[L];
                                                m[o],m[o+1]=I[L],f[L];
                                            else
                                                if d==14 then
                                                    if m[D[L]]~=Y[L]then
                                                        L=f[L];
                                                    end;
                                                else
                                                    x=m[f[L]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        L+=1;
                    end;
                else
                end;
                if i==98 then
                    while true do
                        y=I[L];
                        if y<35 then
                            if y<17 then
                                if y>=8 then
                                    if y<12 then
                                        if y>=10 then
                                            if y~=11 then
                                                m[F[L]]=m[f[L]]-B[L];
                                            else
                                                m[F[L]]=M(m[D[L]],f[L]);
                                            end;elseif y==9 then
                                            m[f[L]](r[L]);
                                        else
                                            local Y,i,p=f[L],F[L],m[D[L]];
                                            local a,R=h(i,4294967295),h(p,4294967295);
                                            local p,T,d,w=h(a,65535),V(a,16),h(R,65535),V(R,16);
                                            O=h(p*d+H(h(p*w+T*d,65535),16),4294967295);
                                            i=nil;
                                            repeat
                                                w=O%4294967296;
                                                if w~=w then
                                                    i=0;
                                                    break;
                                                end;
                                                i=w-w%1;
                                            until true;
                                            m[Y]=i;
                                        end;elseif y>=14 then
                                        if y<15 then
                                            m[f[L]]=D[L];elseif y~=16 then
                                            m[D[L]]=r[L]+m[f[L]];
                                        else
                                            L=D[L];
                                        end;elseif y==13 then
                                        m[f[L]]=G;
                                    else
                                        m[f[L]]=D[L]-m[F[L]];
                                    end;
                                else
                                    if y>=4 then
                                        if y>=6 then
                                            if y==7 then
                                                m[F[L]](m[f[L]],B[L]);
                                            else
                                                local Y;
                                                Y,m[F[L]]=nil,F;
                                                m[D[L+1]]=f;
                                                local i,p,a,R,T=F[L+2],B[L+2],j[L+2],S,N;
                                                local O,d,w=a[-2];
                                                if O then
                                                    local up=#O/3;
                                                    if up>0 then
                                                        Y,d,w={},R,T;
                                                        for Ip=1,up,1 do
                                                            local up=(Ip-1)*3;
                                                            local rp,Yp=O[up+3],O[up+2];
                                                            if rp==2 then
                                                                d=d or{};
                                                                local Gp=d[Yp];
                                                                if Gp then
                                                                 else
                                                                    Gp={[6]=m,[5]=Yp};
                                                                    d[Yp]=Gp;
                                                                end;
                                                                Y[Ip]=Gp;
                                                            else
                                                                if rp==3 then
                                                                    Y[Ip]=m[Yp];
                                                                else
                                                                    if rp==1 then
                                                                        Y[Ip]=e[Yp];
                                                                    else
                                                                        if rp==0 then
                                                                            w=w or{};
                                                                            local rp=w[Yp];
                                                                            if rp then
                                                                             else
                                                                                rp={[5]=Yp,[6]=m,[4]=O[up+1]};
                                                                                w[Yp]=rp;
                                                                            end;
                                                                            Y[Ip]=rp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        d,w=R,T;
                                                    end;
                                                else
                                                    d,w=R,T;
                                                end;
                                                T=a[-1];
                                                a[T]=Y;
                                                R=p(v(a,1,a[0]));
                                                a[T]=nil;
                                                m[i]=R;
                                                S,N=d,w;
                                                o,_,Z=F[L+3],f[L+3],D[L+3];
                                                q,E,k=o+Z-1,o+_,U(m[o](v(m,o+1,o+_)));
                                                X(k,1,Z,o,m);
                                                p,i=F[L+4],L+4;
                                                for Y=p,D[i],1 do
                                                    m[Y]=nil;
                                                end;
                                                L+=4;
                                            end;
                                        else
                                            if y==5 then
                                                local Y,i=S,N;
                                                if Y then
                                                    for p in l,Y,nil do
                                                        local a=Y[p];
                                                        if a then
                                                            a[6]=a;
                                                            a[4]=m[p];
                                                            a[5]=4;
                                                            Y[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if i then
                                                    for p,a in l,i,nil do
                                                        Y=a[4];
                                                        if i then
                                                            a=i[p];
                                                            if a then
                                                                local R,T=p+Y-1,t(Y);
                                                                X(m,p,R,1,T);
                                                                a[6]=T;
                                                                a[5]=1;
                                                                i[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,false;
                                            else
                                                m[F[L]]=D;
                                            end;
                                        end;
                                    else
                                        if y<2 then
                                            if y==1 then
                                                m[f[L]]=F[L]^m[D[L]];
                                            else
                                                local Y;
                                                Y,m[D[L]]=nil,f;
                                                local i,p,a,R,T=F[L+1],B[L+1],j[L+1],S,N;
                                                local O,d,w=a[-2];
                                                if O then
                                                    local up=#O/3;
                                                    if up>0 then
                                                        Y,d,w={},R,T;
                                                        for Ip=1,up,1 do
                                                            local up=(Ip-1)*3;
                                                            local rp,Yp=O[up+3],O[up+2];
                                                            if rp==2 then
                                                                d=d or{};
                                                                local Gp=d[Yp];
                                                                if Gp then
                                                                 else
                                                                    Gp={[6]=m,[5]=Yp};
                                                                    d[Yp]=Gp;
                                                                end;
                                                                Y[Ip]=Gp;
                                                            else
                                                                if rp==3 then
                                                                    Y[Ip]=m[Yp];
                                                                else
                                                                    if rp==1 then
                                                                        Y[Ip]=e[Yp];
                                                                    else
                                                                        if rp==0 then
                                                                            w=w or{};
                                                                            local rp=w[Yp];
                                                                            if rp then
                                                                             else
                                                                                rp={[5]=Yp,[6]=m,[4]=O[up+1]};
                                                                                w[Yp]=rp;
                                                                            end;
                                                                            Y[Ip]=rp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        d,w=R,T;
                                                    end;
                                                else
                                                    d,w=R,T;
                                                end;
                                                T=a[-1];
                                                a[T]=Y;
                                                O=p(v(a,1,a[0]));
                                                a[T]=nil;
                                                m[i]=O;
                                                S,N=d,w;
                                                o,_,Z=F[L+2],f[L+2],D[L+2];
                                                q,E,k=o+Z-1,o+_,U(m[o](v(m,o+1,o+_)));
                                                X(k,1,Z,o,m);
                                                a,R=F[L+3],L+3;
                                                for Y=a,D[R],1 do
                                                    m[Y]=nil;
                                                end;
                                                L+=3;
                                            end;
                                        else
                                            if y==3 then
                                                o,_=f[L],m[D[L]];
                                                m[o+1]=_;
                                                m[o]=_[r[L]];
                                            else
                                                local Y;
                                                local i,p,a,R,T=F[L],B[L],j[L],S,N;
                                                local O,d,w=a[-2];
                                                if O then
                                                    local up=#O/3;
                                                    if up>0 then
                                                        Y,d,w={},R,T;
                                                        for Ip=1,up,1 do
                                                            local up=(Ip-1)*3;
                                                            local rp,Yp=O[up+3],O[up+2];
                                                            if rp==2 then
                                                                d=d or{};
                                                                local Gp=d[Yp];
                                                                if Gp then
                                                                 else
                                                                    Gp={[6]=m,[5]=Yp};
                                                                    d[Yp]=Gp;
                                                                end;
                                                                Y[Ip]=Gp;
                                                            else
                                                                if rp==3 then
                                                                    Y[Ip]=m[Yp];
                                                                else
                                                                    if rp==1 then
                                                                        Y[Ip]=e[Yp];
                                                                    else
                                                                        if rp==0 then
                                                                            w=w or{};
                                                                            local rp=w[Yp];
                                                                            if rp then
                                                                             else
                                                                                rp={[5]=Yp,[6]=m,[4]=O[up+1]};
                                                                                w[Yp]=rp;
                                                                            end;
                                                                            Y[Ip]=rp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        d,w=R,T;
                                                    end;
                                                else
                                                    d,w=R,T;
                                                end;
                                                R=a[-1];
                                                a[R]=Y;
                                                T=p(v(a,1,a[0]));
                                                a[R]=nil;
                                                m[i]=T;
                                                S,N=d,w;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if y<26 then
                                    if y<21 then
                                        if y<19 then
                                            if y==18 then
                                                m[D[L]]=I;
                                            else
                                                m[D[L]]=f[L]+m[F[L]];
                                            end;
                                        else
                                            if y==20 then
                                                m[F[L]]=not m[D[L]];
                                            else
                                                o,_,Z=F[L],f[L],D[L];
                                                q,E,k=o+Z-1,o+_,U(m[o](v(m,o+1,o+_)));
                                                X(k,1,Z,o,m);
                                            end;
                                        end;
                                    else
                                        if y>=23 then
                                            if y>=24 then
                                                if not(y==25)then
                                                    m[D[L]]=h(F[L],m[f[L]]);
                                                end;
                                            else
                                                m[F[L]]=J;
                                            end;elseif y~=22 then
                                            local Y,i,p=D[L],m[F[L]],m[f[L]];
                                            local a,R=h(i,4294967295),h(p,4294967295);
                                            local i,p,T,U=h(a,65535),V(a,16),h(R,65535),V(R,16);
                                            R=h(i*T+H(h(i*U+p*T,65535),16),4294967295);
                                            p=nil;
                                            repeat
                                                U=R%4294967296;
                                                if U~=U then
                                                    p=0;
                                                    break;
                                                end;
                                                p=U-U%1;
                                            until true;
                                            m[Y]=p;
                                        else
                                            m[D[L]]=f;
                                        end;
                                    end;
                                else
                                    if y<30 then
                                        if y>=28 then
                                            if y==29 then
                                                if m[f[L]]~=D[L]then
                                                    L=F[L];
                                                end;
                                            else
                                                o,_,Z,q=f[L],D[L],M(x,h(V(x,14),262143),(h(V(x,28),15))),F[L];
                                                E=q<16384 and 7 or(q<2097152 and 14 or 21);
                                                k,g=V(q,E),h(q,H(1,E)-1);
                                                local Y=L;
                                                I[Y]=M(k,96,(h(V(Z,21),127)));
                                                Y=L;
                                                F[Y]=M(g,100,(h(V(Z,14),127)));
                                                Y=L;
                                                D[Y]=M(_,50,(h(V(Z,7),127)));
                                                Y=L;
                                                f[Y]=M(o,78,(h(Z,127)));
                                                L-=1;
                                            end;
                                        else
                                            if y~=27 then
                                                m[F[L]]=C[B[L]];
                                            else
                                                m[F[L]]=W(m[D[L]],j[L]);
                                            end;
                                        end;
                                    else
                                        if y>=32 then
                                            if y>=33 then
                                                if y==34 then
                                                    local Y,i,p=f[L],B[L],m[F[L]];
                                                    local a,R=h(i,4294967295),h(p,4294967295);
                                                    local i,p,T,U=h(a,65535),V(a,16),h(R,65535),V(R,16);
                                                    a=h(i*T+H(h(i*U+p*T,65535),16),4294967295);
                                                    i=nil;
                                                    repeat
                                                        R=a%4294967296;
                                                        if R~=R then
                                                            i=0;
                                                            break;
                                                        end;
                                                        i=R-R%1;
                                                    until true;
                                                    m[Y]=i;
                                                else
                                                    m[D[L]]=m[F[L]];
                                                end;
                                            else
                                                m[D[L]]=m[F[L]]+j[L];
                                            end;elseif y==31 then
                                            local Y,i=F[L],L;
                                            for p=Y,D[i],1 do
                                                m[p]=nil;
                                            end;
                                        else
                                            J=m[F[L]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if y>=53 then
                                if y<62 then
                                    if y>=57 then
                                        if y<59 then
                                            if y==58 then
                                                m[f[L]]=m[D[L]]+m[F[L]];
                                            else
                                                m[F[L]]=M(m[f[L]],m[D[L]]);
                                            end;
                                        else
                                            if y>=60 then
                                                if y==61 then
                                                    o,_,Z,q=F[L],D[L],f[L],M(x,h(V(x,14),262143),(h(V(x,28),15)));
                                                    E=o<2097152 and 7 or 14;
                                                    k,g=h(o,H(1,E)-1),V(o,E);
                                                    local Y=L;
                                                    I[Y]=M(g,34,(h(V(q,21),127)));
                                                    Y=L;
                                                    F[Y]=M(k,57,(h(V(q,14),127)));
                                                    Y=L;
                                                    f[Y]=M(Z,106,(h(q,127)));
                                                    Y=L;
                                                    D[Y]=M(_,51,(h(V(q,7),127)));
                                                    L-=1;
                                                else
                                                    m[F[L]]=m[f[L]]();
                                                end;
                                            else
                                                m[f[L]]=m[D[L]](m[F[L]]);
                                            end;
                                        end;
                                    else
                                        if y<55 then
                                            if y==54 then
                                                m[f[L]]=M(m[F[L]],B[L]);
                                            else
                                                m[D[L]]=A[f[L]];
                                            end;elseif y~=56 then
                                            local Y,i,p=F[L],B[L],j[L];
                                            local a,R=h(i,4294967295),h(p,4294967295);
                                            local p,T,U,O=h(a,65535),V(a,16),h(R,65535),V(R,16);
                                            a=h(p*U+H(h(p*O+T*U,65535),16),4294967295);
                                            i=nil;
                                            repeat
                                                T=a%4294967296;
                                                if T~=T then
                                                    i=0;
                                                    break;
                                                end;
                                                i=T-T%1;
                                            until true;
                                            m[Y]=i;
                                        else
                                            m[D[L]]=m[F[L]]-f[L];
                                        end;
                                    end;
                                else
                                    if y>=66 then
                                        if y>=68 then
                                            if y<69 then
                                                o,_=f[L]+1,M(D[L],(h(M(x,(h(V(x,29),7))),536870911)));
                                                local Y=L;
                                                for i=1,F[Y],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    f[o]=M(f[o],(h(V(_,0),127)));
                                                    D[o]=M(D[o],(h(V(_,7),127)));
                                                    F[o]=M(F[o],(h(V(_,14),127)));
                                                    I[o]=M(I[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                I[L]=25;
                                            else
                                                if y==70 then
                                                    L=m[F[L]];
                                                else
                                                    m[F[L]]=W(B[L],m[f[L]]);
                                                end;
                                            end;
                                        else
                                            if y~=67 then
                                                m[D[L]]=W(f[L],m[F[L]]);
                                            else
                                                m[F[L]]=f[L]*m[D[L]];
                                            end;
                                        end;
                                    else
                                        if y<64 then
                                            if y==63 then
                                                o,_=D[L]+1,F[L];
                                                local Y=L;
                                                for i=1,f[Y],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    f[o]=M(f[o],(h(V(_,0),127)));
                                                    D[o]=M(D[o],(h(V(_,7),127)));
                                                    F[o]=M(F[o],(h(V(_,14),127)));
                                                    I[o]=M(I[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                I[L]=25;
                                            else
                                                m[F[L]]=e[f[L]];
                                                m[f[L+1]](r[L+1]);
                                                m[f[L+2]]=G;
                                                L+=2;
                                            end;
                                        else
                                            if y==65 then
                                                m[F[L]]=m[f[L]]/B[L];
                                            else
                                                m[D[L]]=P(m[f[L]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if y>=44 then
                                    if y>=48 then
                                        if y>=50 then
                                            if y>=51 then
                                                if y==52 then
                                                    m[F[L]]=h(j[L],m[D[L]]);
                                                else
                                                    m[F[L]]=e[f[L]];
                                                end;
                                            else
                                                m[F[L]]=m[f[L]]*m[D[L]];
                                            end;elseif y~=49 then
                                            m[F[L]]=m[f[L]]+D[L];
                                        else
                                            m[F[L]]=m[D[L]][j[L]];
                                        end;
                                    else
                                        if y<46 then
                                            if y~=45 then
                                                o,_=f[L]+1,M(D[L],(h(M(J,(h(V(J,29),7))),536870911)));
                                                local Y=L;
                                                for J=1,F[Y],1 do
                                                    _=h(M(_,(H(_,13))),536870911);
                                                    _=M(_,(V(_,13)));
                                                    _=h(M(_,(H(_,14))),536870911);
                                                    f[o]=M(f[o],(h(V(_,0),127)));
                                                    D[o]=M(D[o],(h(V(_,7),127)));
                                                    F[o]=M(F[o],(h(V(_,14),127)));
                                                    I[o]=M(I[o],(h(V(_,21),127)));
                                                    o=o+1;
                                                end;
                                                I[L]=25;
                                            else
                                                local Y,J,i=D[L],m[F[L]];
                                                repeat
                                                    local h=J%4294967296;
                                                    if h~=h then
                                                        i=0;
                                                        break;
                                                    end;
                                                    i=h-h%1;
                                                until true;
                                                m[Y]=i;
                                            end;
                                        else
                                            if y==47 then
                                                m[F[L]]=m[f[L]]//m[D[L]];
                                            else
                                                m[F[L]]=e[f[L]];
                                                m[f[L+1]](r[L+1]);
                                                m[f[L+2]]=G;
                                                m[F[L+3]]=D;
                                                m[D[L+4]]=I;
                                                L+=4;
                                            end;
                                        end;
                                    end;
                                else
                                    if y<39 then
                                        if y<37 then
                                            if y~=36 then
                                                m[F[L]](m[D[L]],m[f[L]]);
                                            else
                                                m[f[L]]=x;
                                            end;elseif y==38 then
                                            m[D[L]]=C[j[L]][r[L]];
                                        else
                                            m[F[L]]=B[L];
                                        end;elseif y>=41 then
                                        if y<42 then
                                            m[f[L]]=m[D[L]]==F[L];elseif y==43 then
                                            m[F[L]]=F;
                                        else
                                            L=if m[D[L]]then F[L]else f[L];
                                        end;elseif y~=40 then
                                        m[f[L]]=m[D[L]]*F[L];
                                    else
                                        x=m[D[L]];
                                    end;
                                end;
                            end;
                        end;
                        L+=1;
                    end;
                end;
            end,...);
            if n then
                if K then
                    if z then
                        return m[Q](v(c,1,c.n));
                    else
                        return m[Q](v(m,Q+1,c));
                    end;elseif Q then
                    if z then
                        return v(Q,1,Q.n);
                    else
                        return v(m,Q,c);
                    end;
                end;
            else
                local I,r=S,N;
                if I then
                    for Y in l,I,nil do
                        local G=I[Y];
                        if G then
                            G[6]=G;
                            G[4]=m[Y];
                            G[5]=4;
                            I[Y]=nil;
                        end;
                    end;
                end;
                if r then
                    for Y,G in l,r,nil do
                        I=G[4];
                        if r then
                            G=r[Y];
                            if G then
                                local j=t(I);
                                X(m,Y,Y+I-1,1,j);
                                G[6]=j;
                                G[5]=1;
                                r[Y]=nil;
                            end;
                        end;
                    end;
                end;
                Ap(A,K,L,u);
            end;
        end;
        return s;
    end;
    return b;
end,[87]=buffer.fromstring,[120]=function(A,u,u,I,r,Y,G,j,B,B,F,D,v,l,f,X,X)
    local X,s,J,x,t,m,L,i,S,N,h,M,W,H,V,p,a,R,T=A[85],A[6],A[59],A[48],A[98],A[109],A[126],A[41],A[36],A[25],A[54],A[42],A.WU,A[79],A[73],A.VU,A[108],A[91],A[12];
    return function(b,e,e,e,C,U)
        local U,P,o,n,K,z,Q,c,O,y,g,_,Z,q,E,k,d,w,Ap=X,s,J,x,t,m,L,i,S,N,h,M,W,H,V,p,a,R,T;
        return function(...)
            local X,s,J,x,t,m,L,i,S,N,h,M,W,H,V,p;
            local a=U(f);
            local f,R,T,up;
            if v==183 then
                f,R,T,up=D,e,C,v;
                while true do
                    local Ip,rp=F[f];
                    if Ip<87 then
                        if Ip<43 then
                            if Ip<21 then
                                if Ip<10 then
                                    if Ip>=5 then
                                        if Ip<7 then
                                            if Ip~=6 then
                                                m,V,i=u[f],B[f],l[f];
                                                p,s,L=m+i-1,m+V,P(a[m](o(a,m+1,m+V)));
                                                n(L,1,i,m,a);
                                            else
                                                a[l[f]]=B[f]-a[u[f]];
                                            end;
                                        else
                                            if Ip<8 then
                                                a[B[f]]=a[l[f]][a[u[f]]];elseif Ip~=9 then
                                                a[B[f]]=a[u[f]]*a[l[f]];
                                            else
                                                a[l[f]],a[B[f]]=a[u[f]]();
                                            end;
                                        end;
                                    else
                                        if Ip<2 then
                                            if Ip~=1 then
                                                R=a[u[f]];
                                            else
                                                m,V,i=l[f],u[f],B[f];
                                                p=a[m];
                                                n(a,m+1,m+V,i+1,p);
                                            end;
                                        else
                                            if Ip>=3 then
                                                if Ip==4 then
                                                    local Yp,Gp,jp=B[f],Q(l[f],(z(Q(T,(z(K(T,29),7))),536870911))),Y[4];
                                                    local Bp=Q(jp[Yp],102499434);
                                                    jp[Yp]=Bp;
                                                    Yp,jp=Y[7],Bp+1;
                                                    Bp=c(Yp,jp);
                                                    local Fp,Dp;
                                                    if Bp<128 then
                                                        Fp,Dp=Bp,jp+1;
                                                    else
                                                        local vp=c(Yp,jp+1);
                                                        if vp<128 then
                                                            Fp,Dp=(Bp-128)*128+vp,jp+2;
                                                        else
                                                            local lp=c(Yp,jp+2);
                                                            if lp<128 then
                                                                Fp,Dp=(Bp-128)*16384+(vp-128)+lp*128,jp+3;
                                                            else
                                                                local fp=c(Yp,jp+3);
                                                                Fp,Dp=(Bp-128)*128+(vp-128)*2097152+(lp-128)*16384+fp%128+(fp-fp%128)*2097152,jp+4;
                                                            end;
                                                        end;
                                                    end;
                                                    jp,Bp=Gp*16843009,Dp+Fp;
                                                    local vp=Bp-Fp%4;
                                                    for Fp=Dp,vp-1,4 do
                                                        O(Yp,Fp,(Q(y(Yp,Fp),jp)));
                                                    end;
                                                    for jp=vp,Bp-1,1 do
                                                        g(Yp,jp,(Q(c(Yp,jp),Gp)));
                                                    end;
                                                    B[f]=115;
                                                    l[f]=93;
                                                    u[f]=128;
                                                    F[f]=88;
                                                else
                                                    T=a[u[f]];
                                                end;
                                            else
                                                m=l[f];
                                                a[m],a[m+1]=a[B[f]],u[f];
                                            end;
                                        end;
                                    end;
                                else
                                    local Yp=i;
                                    if Ip<15 then
                                        local Gp=V;
                                        if Ip<12 then
                                            local jp=m;
                                            if Ip~=11 then
                                                a[B[f]]=z(a[l[f]],a[u[f]]);
                                            else
                                                m=B[f];
                                                i=m+u[f];
                                                if S then
                                                    for Bp in _,S,nil do
                                                        local Fp=S[Bp];
                                                        if Fp then
                                                            Fp[6]=Fp;
                                                            Fp[4]=a[Bp];
                                                            Fp[5]=4;
                                                            S[Bp]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Bp,Fp in _,N,nil do
                                                        local Dp=Fp[4];
                                                        if N then
                                                            Fp=N[Bp];
                                                            if Fp then
                                                                local vp=U(Dp);
                                                                n(a,Bp,Bp+Dp-1,1,vp);
                                                                Fp[6]=vp;
                                                                Fp[5]=1;
                                                                N[Bp]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[m](o(a,m+1,i));
                                            end;
                                            m=jp;
                                        else
                                            if Ip>=13 then
                                                if Ip~=14 then
                                                    a[B[f]]=B;
                                                else
                                                    m=b[B[f]];
                                                    m[6][m[5]][a[u[f]]]=G[f];
                                                end;
                                            else
                                                a[u[f]]=a[l[f]]//a[B[f]];
                                            end;
                                        end;
                                        V=Gp;
                                    else
                                        if Ip>=18 then
                                            if Ip>=19 then
                                                if Ip==20 then
                                                    local Gp,jp,Bp,Fp=u[f],I[f],G[f];
                                                    local Dp=Bp[-2];
                                                    if Dp then
                                                        local vp=#Dp/3;
                                                        if vp>0 then
                                                            Fp={};
                                                            local lp,fp=S,N;
                                                            for Xp=1,vp,1 do
                                                                local vp=(Xp-1)*3;
                                                                local sp,Jp=Dp[vp+3],Dp[vp+2];
                                                                if sp==2 then
                                                                    lp=lp or{};
                                                                    local xp=lp[Jp];
                                                                    if xp then
                                                                     else
                                                                        xp={[6]=a,[5]=Jp};
                                                                        lp[Jp]=xp;
                                                                    end;
                                                                    Fp[Xp]=xp;
                                                                else
                                                                    if sp==3 then
                                                                        Fp[Xp]=a[Jp];
                                                                    else
                                                                        if sp==1 then
                                                                            Fp[Xp]=b[Jp];
                                                                        else
                                                                            if sp==0 then
                                                                                fp=fp or{};
                                                                                local sp=fp[Jp];
                                                                                if sp then
                                                                                 else
                                                                                    sp={[5]=Jp,[6]=a,[4]=Dp[vp+1]};
                                                                                    fp[Jp]=sp;
                                                                                end;
                                                                                Fp[Xp]=sp;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            S,N=lp,fp;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    Dp=Bp[-1];
                                                    Bp[Dp]=Fp;
                                                    local Fp=jp(o(Bp,1,Bp[0]));
                                                    Bp[Dp]=nil;
                                                    a[Gp]=Fp;
                                                else
                                                    a[B[f]]=a[l[f]]%a[u[f]];
                                                end;
                                            else
                                                m,V=u[f],a[B[f]];
                                                a[m+1]=V;
                                                a[m]=V[G[f]];
                                            end;
                                        else
                                            if Ip<16 then
                                                a[u[f]][l[f]]=I[f];
                                            else
                                                if Ip==17 then
                                                    a[B[f]]=r[f];
                                                else
                                                    m=B[f];
                                                    a[m],a[m+1]=u[f],l[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                    i=Yp;
                                end;
                            else
                                if Ip<32 then
                                    if Ip<26 then
                                        if Ip<23 then
                                            if Ip~=22 then
                                                a[B[f]]=a[l[f]](a[u[f]]);elseif S then
                                                local Yp=u[f];
                                                local Gp=S[Yp];
                                                if Gp then
                                                    Gp[6]=Gp;
                                                    Gp[4]=a[Yp];
                                                    Gp[5]=4;
                                                    S[Yp]=nil;
                                                end;
                                            end;elseif Ip<24 then
                                            a[B[f]]=u;elseif Ip~=25 then
                                            a[B[f]]=l[f]^a[u[f]];
                                        else
                                            a[B[f]]=a[u[f]]+l[f];
                                        end;
                                    else
                                        if Ip<29 then
                                            if Ip<27 then
                                                a[u[f]]=a[l[f]]%I[f];elseif Ip~=28 then
                                                for Yp=l[f],u[f],1 do
                                                    a[Yp]=nil;
                                                end;
                                            else
                                                a[l[f]]=#a[u[f]];
                                            end;
                                        else
                                            if Ip<30 then
                                                m,V,i=u[f],l[f],B[f];
                                                p,s=m+i-1,m+V;
                                                L=a[s];
                                                H=L.n;
                                                h=V+H-1;
                                                L.n=h;
                                                n(L,1,H,V,L);
                                                n(a,m+1,s-1,1,L);
                                                J=P(a[m](o(L,1,L.n)));
                                                n(J,1,i,m,a);
                                            else
                                                if Ip==31 then
                                                    a[B[f]]=Z[r[f]][G[f]];
                                                else
                                                    V,m=(Q(l[f],(z(Q(T,(z(K(T,29),7))),536870911)))),B[f]+1;
                                                    for Yp=1,u[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        B[m]=Q(B[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        u[m]=Q(u[m],(z(K(V,14),127)));
                                                        F[m]=Q(F[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    F[f]=88;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip>=37 then
                                        if Ip<40 then
                                            if Ip>=38 then
                                                if Ip==39 then
                                                    a[l[f]]=a[u[f]]*I[f];
                                                else
                                                    a[u[f]](o(a[l[f]],1,a[l[f]].n));
                                                end;
                                            else
                                                a[l[f]]=a[u[f]]==I[f];
                                            end;
                                        else
                                            if Ip>=41 then
                                                if Ip==42 then
                                                    a[u[f]]=B[f];
                                                else
                                                    a[l[f]]=a[u[f]]();
                                                end;
                                            else
                                                x,X,t,W=M[7],M[6],M[9],M[8];
                                                M=M[5];
                                            end;
                                        end;
                                    else
                                        if Ip>=34 then
                                            if Ip<35 then
                                                a[B[f]]=a[l[f]]~=a[u[f]];
                                            else
                                                if Ip~=36 then
                                                    a[u[f]]=q(a[l[f]],B[f]);
                                                else
                                                    V,m=(Q(l[f],(z(Q(R,(z(K(R,29),7))),536870911)))),B[f]+1;
                                                    for Yp=1,u[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        B[m]=Q(B[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        u[m]=Q(u[m],(z(K(V,14),127)));
                                                        F[m]=Q(F[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    F[f]=88;
                                                end;
                                            end;
                                        else
                                            if Ip~=33 then
                                                m=b[u[f]];
                                                m[6][m[5]]=a[B[f]];
                                            else
                                                a[B[f]](G[f]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if Ip<65 then
                                if Ip>=54 then
                                    if Ip>=59 then
                                        if Ip>=62 then
                                            if Ip<63 then
                                                m,V,i,p=u[f],B[f],l[f],Q(R,z(K(R,14),262143),(z(K(R,28),15)));
                                                s=i<2097152 and 7 or 14;
                                                L,H=K(i,s),z(i,q(1,s)-1);
                                                F[f]=Q(L,115,(z(K(p,21),127)));
                                                B[f]=Q(V,68,(z(p,127)));
                                                l[f]=Q(H,7,(z(K(p,7),127)));
                                                u[f]=Q(m,127,(z(K(p,14),127)));
                                                f=f-1;
                                            else
                                                if Ip~=64 then
                                                    m=l[f];
                                                    a[m],a[m+1]=I[f],r[f];
                                                else
                                                    local Yp,Gp,jp=u[f],a[l[f]];
                                                    repeat
                                                        local Bp=Gp%4294967296;
                                                        if Bp~=Bp then
                                                            jp=0;
                                                            break;
                                                        end;
                                                        jp=Bp-Bp%1;
                                                    until true;
                                                    a[Yp]=jp;
                                                end;
                                            end;
                                        else
                                            if Ip<60 then
                                                a[u[f]]=I[f]+a[l[f]];
                                            else
                                                if Ip~=61 then
                                                    rp=M;
                                                    M,m,V={[7]=x,[8]=W,[5]=rp,[9]=t,[6]=X},B[f],E(k);
                                                    V(A,a[m],a[m+1],a[m+2]);
                                                    W=l[f];
                                                    f,x=u[f],V;
                                                else
                                                    local Yp,Gp,jp=B[f],G[f],a[u[f]];
                                                    local Bp,Fp=z(Gp,4294967295),z(jp,4294967295);
                                                    local Dp,vp,lp,fp=z(Bp,65535),K(Bp,16),z(Fp,65535),K(Fp,16);
                                                    jp=z(Dp*lp+q(z(Dp*fp+vp*lp,65535),16),4294967295);
                                                    Gp=nil;
                                                    repeat
                                                        Fp=jp%4294967296;
                                                        if Fp~=Fp then
                                                            Gp=0;
                                                            break;
                                                        end;
                                                        Gp=Fp-Fp%1;
                                                    until true;
                                                    a[Yp]=Gp;
                                                end;
                                            end;
                                        end;
                                    else
                                        if Ip<56 then
                                            if Ip==55 then
                                                a[l[f]][a[u[f]]]=I[f];
                                            else
                                                a[u[f]]=Q(I[f],G[f]);
                                            end;
                                        else
                                            if Ip<57 then
                                                a[u[f]]=Y;
                                                a[B[f+1]]=F;
                                                a[B[f+2]]=u;
                                                a[B[f+3]]=B;
                                                f+=3;
                                            else
                                                if Ip==58 then
                                                    a[B[f]]=l;
                                                else
                                                    a[B[f]]=a[u[f]][l[f]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip>=48 then
                                        if Ip<51 then
                                            if Ip>=49 then
                                                if Ip~=50 then
                                                    a[B[f]]={};
                                                else
                                                    a[l[f]]=a[B[f]]==u[f];
                                                end;
                                            else
                                                a[B[f]]=a[l[f]]>r[f];
                                            end;elseif Ip<52 then
                                            if S then
                                                for Yp in _,S,nil do
                                                    local Gp=S[Yp];
                                                    if Gp then
                                                        Gp[6]=Gp;
                                                        Gp[4]=a[Yp];
                                                        Gp[5]=4;
                                                        S[Yp]=nil;
                                                    end;
                                                end;
                                            end;
                                            if N then
                                                for Yp,Gp in _,N,nil do
                                                    local jp=Gp[4];
                                                    if N then
                                                        Gp=N[Yp];
                                                        if Gp then
                                                            local Bp=U(jp);
                                                            n(a,Yp,Yp+jp-1,1,Bp);
                                                            Gp[6]=Bp;
                                                            Gp[5]=1;
                                                            N[Yp]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;elseif Ip~=53 then
                                            a[B[f]][a[l[f]]]=a[u[f]];elseif S then
                                            local Yp=l[f];
                                            local Gp=S[Yp];
                                            if Gp then
                                                Gp[6]=Gp;
                                                Gp[4]=a[Yp];
                                                Gp[5]=4;
                                                S[Yp]=nil;
                                            end;
                                            Yp=u[f];
                                            Gp=S[Yp];
                                            if Gp then
                                                Gp[6]=Gp;
                                                Gp[4]=a[Yp];
                                                Gp[5]=4;
                                                S[Yp]=nil;
                                            end;
                                            Gp=B[f];
                                            Yp=S[Gp];
                                            if Yp then
                                                Yp[6]=Yp;
                                                Yp[4]=a[Gp];
                                                Yp[5]=4;
                                                S[Gp]=nil;
                                            end;
                                        end;
                                    else
                                        if Ip<45 then
                                            if Ip~=44 then
                                                a[u[f]]=z(G[f],a[B[f]]);
                                            else
                                                V,m=l[f],u[f]+1;
                                                for Yp=1,B[f],1 do
                                                    V=z(Q(V,(q(V,13))),536870911);
                                                    V=Q(V,(K(V,13)));
                                                    V=z(Q(V,(q(V,14))),536870911);
                                                    B[m]=Q(B[m],(z(K(V,0),127)));
                                                    l[m]=Q(l[m],(z(K(V,7),127)));
                                                    u[m]=Q(u[m],(z(K(V,14),127)));
                                                    F[m]=Q(F[m],(z(K(V,21),127)));
                                                    m=m+1;
                                                end;
                                                F[f]=88;
                                            end;
                                        else
                                            if Ip<46 then
                                                if S then
                                                    for Yp in _,S,nil do
                                                        local Gp=S[Yp];
                                                        if Gp then
                                                            Gp[6]=Gp;
                                                            Gp[4]=a[Yp];
                                                            Gp[5]=4;
                                                            S[Yp]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Yp,Gp in _,N,nil do
                                                        local jp=Gp[4];
                                                        if N then
                                                            Gp=N[Yp];
                                                            if Gp then
                                                                local Bp=U(jp);
                                                                n(a,Yp,Yp+jp-1,1,Bp);
                                                                Gp[6]=Bp;
                                                                Gp[5]=1;
                                                                N[Yp]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[B[f]](a[l[f]]);elseif Ip~=47 then
                                                a[u[f]]=-a[B[f]];
                                            else
                                                b[l[f]][r[f]]=I[f];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Ip>=76 then
                                    if Ip<81 then
                                        if Ip>=78 then
                                            if Ip<79 then
                                                local Yp,Gp,jp=l[f],u[f],a[B[f]];
                                                local Bp,Fp=z(Gp,4294967295),z(jp,4294967295);
                                                local Gp,jp,Dp,vp=z(Bp,65535),K(Bp,16),z(Fp,65535),K(Fp,16);
                                                Bp=z(Gp*Dp+q(z(Gp*vp+jp*Dp,65535),16),4294967295);
                                                Gp=nil;
                                                repeat
                                                    vp=Bp%4294967296;
                                                    if vp~=vp then
                                                        Gp=0;
                                                        break;
                                                    end;
                                                    Gp=vp-vp%1;
                                                until true;
                                                a[Yp]=Gp;
                                            else
                                                if Ip==80 then
                                                    m,V=l[f],B[f];
                                                    i={n=V-m+1};
                                                    n(a,m,V,1,i);
                                                    a[u[f]]=i;
                                                else
                                                    m,V={...},u[f];
                                                    n(m,1,B[f],V,a);
                                                end;
                                            end;
                                        else
                                            if Ip==77 then
                                                a[B[f]]=d(a[l[f]],r[f]);
                                            else
                                                f=if l[f]<=a[u[f]]then f else B[f];
                                            end;
                                        end;
                                    else
                                        if Ip<84 then
                                            if Ip>=82 then
                                                if Ip==83 then
                                                    a[B[f]]=w(a[u[f]]);
                                                else
                                                    a[B[f]]=a[u[f]]-l[f];
                                                end;
                                            else
                                                a[B[f]]=K(a[u[f]],l[f]);
                                            end;elseif Ip<85 then
                                            a[B[f]]=a[u[f]]+G[f];elseif Ip==86 then
                                            local Yp,Gp,jp=B[f],Q(l[f],(z(Q(R,(z(K(R,29),7))),536870911))),Y[4];
                                            local Bp=Q(jp[Yp],102499434);
                                            jp[Yp]=Bp;
                                            Yp,jp=Y[7],Bp+1;
                                            Bp=c(Yp,jp);
                                            local Fp,Dp;
                                            if Bp<128 then
                                                Fp,Dp=Bp,jp+1;
                                            else
                                                local vp=c(Yp,jp+1);
                                                if vp<128 then
                                                    Fp,Dp=(Bp-128)*128+vp,jp+2;
                                                else
                                                    local lp=c(Yp,jp+2);
                                                    if lp<128 then
                                                        Fp,Dp=(Bp-128)*16384+(vp-128)+lp*128,jp+3;
                                                    else
                                                        local fp=c(Yp,jp+3);
                                                        Fp,Dp=(Bp-128)*128+(vp-128)*2097152+(lp-128)*16384+fp%128+(fp-fp%128)*2097152,jp+4;
                                                    end;
                                                end;
                                            end;
                                            Bp,jp=Gp*16843009,Dp+Fp;
                                            local vp=jp-Fp%4;
                                            for Fp=Dp,vp-1,4 do
                                                O(Yp,Fp,(Q(y(Yp,Fp),Bp)));
                                            end;
                                            for Bp=vp,jp-1,1 do
                                                g(Yp,Bp,(Q(c(Yp,Bp),Gp)));
                                            end;
                                            B[f]=35;
                                            l[f]=166;
                                            u[f]=121;
                                            F[f]=88;
                                        else
                                            a[u[f]]=b[B[f]];
                                        end;
                                    end;
                                else
                                    if Ip>=70 then
                                        if Ip<73 then
                                            if Ip>=71 then
                                                if Ip~=72 then
                                                    a[l[f]]=P(a[B[f]](a[u[f]]));
                                                else
                                                    a[l[f]]=Q(a[B[f]],r[f]);
                                                end;
                                            else
                                                f=if a[l[f]]~=I[f]then u[f]else f;
                                            end;
                                        else
                                            if Ip<74 then
                                                m,V,i=B[f],l[f],u[f];
                                                p=m+V;
                                                a[m]=P(a[m](o(a,m+1,p)));
                                            else
                                                if Ip==75 then
                                                    a[u[f]][l[f]]=B[f];
                                                else
                                                    a[l[f]]=a[B[f]]/r[f];
                                                end;
                                            end;
                                        end;
                                    else
                                        if Ip<67 then
                                            local Yp=f;
                                            if Ip==66 then
                                                up=u[Yp];
                                                f=l[Yp]+1;
                                                break;
                                            else
                                                a[l[Yp]]=z(B[Yp],a[u[Yp]]);
                                            end;
                                            f=Yp;
                                        else
                                            if Ip<68 then
                                                local Yp,Gp,jp=B[f],a[u[f]],a[l[f]];
                                                local Bp,Fp=z(Gp,4294967295),z(jp,4294967295);
                                                local jp,Dp,vp,lp=z(Bp,65535),K(Bp,16),z(Fp,65535),K(Fp,16);
                                                Bp=z(jp*vp+q(z(jp*lp+Dp*vp,65535),16),4294967295);
                                                Gp=nil;
                                                repeat
                                                    Fp=Bp%4294967296;
                                                    if Fp~=Fp then
                                                        Gp=0;
                                                        break;
                                                    end;
                                                    Gp=Fp-Fp%1;
                                                until true;
                                                a[Yp]=Gp;
                                            else
                                                if Ip~=69 then
                                                    f=if a[l[f]]then B[f]else u[f];
                                                else
                                                    a[l[f]]=a[u[f]]..a[B[f]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if Ip<131 then
                            if Ip<109 then
                                if Ip<98 then
                                    if Ip>=92 then
                                        if Ip>=95 then
                                            if Ip>=96 then
                                                if Ip==97 then
                                                    m,V,i,p=B[f],u[f],l[f],Q(R,z(K(R,14),262143),(z(K(R,28),15)));
                                                    s=V<16384 and 7 or(V<2097152 and 14 or 21);
                                                    L,H=K(V,s),z(V,q(1,s)-1);
                                                    u[f]=Q(H,102,(z(K(p,14),127)));
                                                    F[f]=Q(L,108,(z(K(p,21),127)));
                                                    B[f]=Q(m,17,(z(p,127)));
                                                    l[f]=Q(i,84,(z(K(p,7),127)));
                                                    f=f-1;
                                                else
                                                    f=if a[l[f]]~=B[f]then u[f]else f;
                                                end;
                                            else
                                                a[l[f]]=P(a[B[f]](o(a[u[f]],1,a[u[f]].n)));
                                            end;
                                        else
                                            if Ip<93 then
                                                a[l[f]](a[B[f]],a[u[f]]);elseif Ip==94 then
                                                a[B[f]]=Q(u[f],a[l[f]]);
                                            else
                                                a[u[f]]=Y;
                                            end;
                                        end;
                                    else
                                        if Ip<89 then
                                            if Ip~=88 then
                                                a[l[f]]=a[u[f]]//B[f];
                                            end;
                                        else
                                            if Ip>=90 then
                                                if Ip==91 then
                                                    local Yp,Gp,jp=B[f],G[f],r[f];
                                                    local Bp,Fp=z(Gp,4294967295),z(jp,4294967295);
                                                    local Dp,vp,lp,fp=z(Bp,65535),K(Bp,16),z(Fp,65535),K(Fp,16);
                                                    Gp=z(Dp*lp+q(z(Dp*fp+vp*lp,65535),16),4294967295);
                                                    vp=nil;
                                                    repeat
                                                        jp=Gp%4294967296;
                                                        if jp~=jp then
                                                            vp=0;
                                                            break;
                                                        end;
                                                        vp=jp-jp%1;
                                                    until true;
                                                    a[Yp]=vp;
                                                else
                                                    m,V,i=u[f],{...},l[f];
                                                    n(V,1,m-1,i,a);
                                                    a[i+m-1]=P(Ap(m,...));
                                                end;
                                            else
                                                m=B[f];
                                                a[m],a[m+1]=a[u[f]],a[l[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip>=103 then
                                        if Ip>=106 then
                                            if Ip<107 then
                                                if S then
                                                    for Ap in _,S,nil do
                                                        local Yp=S[Ap];
                                                        if Yp then
                                                            Yp[6]=Yp;
                                                            Yp[4]=a[Ap];
                                                            Yp[5]=4;
                                                            S[Ap]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Ap,Yp in _,N,nil do
                                                        local Gp=Yp[4];
                                                        if N then
                                                            Yp=N[Ap];
                                                            if Yp then
                                                                local jp,Bp=Ap+Gp-1,U(Gp);
                                                                n(a,Ap,jp,1,Bp);
                                                                Yp[6]=Bp;
                                                                Yp[5]=1;
                                                                N[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[B[f]];elseif Ip~=108 then
                                                a[l[f]]=d(I[f],a[u[f]]);
                                            else
                                                m=l[f];
                                                a[m],a[m+1]=r[f],B[f];
                                            end;
                                        else
                                            if Ip>=104 then
                                                if Ip~=105 then
                                                    a[u[f]]();
                                                else
                                                    a[l[f]]=a[u[f]]/a[B[f]];
                                                end;
                                            else
                                                a[u[f]]=a[l[f]](I[f]);
                                            end;
                                        end;
                                    else
                                        if Ip<100 then
                                            if Ip~=99 then
                                                a[u[f]]=Y;
                                                a[B[f+1]]=F;
                                                a[B[f+2]]=u;
                                                f+=2;
                                            else
                                                f=a[u[f]];
                                            end;
                                        else
                                            if Ip>=101 then
                                                if Ip==102 then
                                                    a[B[f]]=a[u[f]]>l[f];
                                                else
                                                    f=a[l[f]];
                                                end;
                                            else
                                                a[l[f]]=a[u[f]]~=I[f];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Ip>=120 then
                                    if Ip<125 then
                                        if Ip>=122 then
                                            if Ip<123 then
                                                a[B[f]][G[f]]=r[f];elseif Ip~=124 then
                                                a[B[f]]=l[f]*a[u[f]];
                                            else
                                                a[l[f]]=B[f]+a[u[f]];
                                            end;elseif Ip~=121 then
                                            a[B[f]]=a[u[f]]-G[f];
                                        else
                                            a[l[f]]=b[B[f]][r[f]];
                                        end;
                                    else
                                        if Ip>=128 then
                                            if Ip>=129 then
                                                if Ip~=130 then
                                                    a[l[f]]=a[B[f]]~=u[f];
                                                else
                                                    m=b[B[f]];
                                                    m[6][m[5]]=G[f];
                                                end;
                                            else
                                                a[B[f]]=a[l[f]]<u[f];
                                            end;
                                        else
                                            if Ip>=126 then
                                                if Ip==127 then
                                                    a[l[f]]=a[u[f]]..I[f];
                                                else
                                                    m=u[f];
                                                    local Ap,Yp=x();
                                                    if Ap then
                                                        a[m]=Yp;
                                                        f=l[f];
                                                    else
                                                        f=B[f];
                                                    end;
                                                    V,i=Ap,Yp;
                                                end;
                                            else
                                                f=B[f];
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip<114 then
                                        if Ip>=111 then
                                            if Ip>=112 then
                                                if Ip==113 then
                                                    a[u[f]][I[f]]=l[f];
                                                else
                                                    a[B[f]]=a[u[f]]-a[l[f]];
                                                end;
                                            else
                                                f=if B[f]<a[l[f]]then f else u[f];
                                            end;
                                        else
                                            if Ip==110 then
                                                a[B[f]]=A[l[f]];
                                            else
                                                a[B[f]]=F;
                                            end;
                                        end;
                                    else
                                        if Ip>=117 then
                                            if Ip>=118 then
                                                if Ip==119 then
                                                    a[B[f]]=T;
                                                else
                                                    a[u[f]](I[f],o(a[l[f]],1,a[l[f]].n));
                                                end;
                                            else
                                                a[l[f]]=Z[I[f]];
                                            end;
                                        else
                                            if Ip>=115 then
                                                if Ip==116 then
                                                    a[B[f]]=a[l[f]]*u[f];
                                                else
                                                    m=B[f];
                                                    local Ap,Yp,Gp=x();
                                                    if Ap then
                                                        a[m]=Yp;
                                                        a[m+1]=Gp;
                                                        f=l[f];
                                                    else
                                                        f=u[f];
                                                    end;
                                                    V,i,p=Ap,Yp,Gp;
                                                end;
                                            else
                                                a[u[f]](a[l[f]],o(a[B[f]],1,a[B[f]].n));
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if Ip<153 then
                                if Ip<142 then
                                    if Ip>=136 then
                                        if Ip>=139 then
                                            if Ip>=140 then
                                                if Ip~=141 then
                                                    a[l[f]][r[f]]=a[B[f]];
                                                else
                                                    f=if a[l[f]]<r[f]then f else B[f];
                                                end;
                                            else
                                                a[u[f]]=Q(a[B[f]],a[l[f]]);
                                            end;
                                        else
                                            if Ip<137 then
                                                a[l[f]](a[B[f]]);
                                            else
                                                if Ip~=138 then
                                                    m=a[l[f]];
                                                    a[u[f]]=P(o(m,B[f],m.n));
                                                else
                                                    f=if a[l[f]]then u[f]else B[f];
                                                end;
                                            end;
                                        end;
                                    else
                                        if Ip<133 then
                                            if Ip==132 then
                                                m=b[u[f]];
                                                a[l[f]]=m[6][m[5]];
                                            else
                                                a[B[f]][l[f]]=a[u[f]];
                                            end;
                                        else
                                            if Ip<134 then
                                                f=if a[l[f]]<a[B[f]]then f else u[f];
                                            else
                                                if Ip==135 then
                                                    if S then
                                                        for Ap in _,S,nil do
                                                            local Yp=S[Ap];
                                                            if Yp then
                                                                Yp[6]=Yp;
                                                                Yp[4]=a[Ap];
                                                                Yp[5]=4;
                                                                S[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for Ap,Yp in _,N,nil do
                                                            local Gp=Yp[4];
                                                            if N then
                                                                Yp=N[Ap];
                                                                if Yp then
                                                                    local jp=U(Gp);
                                                                    n(a,Ap,Ap+Gp-1,1,jp);
                                                                    Yp[6]=jp;
                                                                    Yp[5]=1;
                                                                    N[Ap]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[u[f]],a[B[f]];
                                                else
                                                    a[u[f]]=z(a[B[f]],l[f]);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip>=147 then
                                        if Ip>=150 then
                                            if Ip>=151 then
                                                if Ip==152 then
                                                    f=if a[B[f]]<l[f]then f else u[f];
                                                else
                                                    a[B[f]]=G[f]*a[u[f]];
                                                end;
                                            else
                                                a[B[f]]=a[u[f]]+a[l[f]];
                                            end;
                                        else
                                            if Ip<148 then
                                                m=b[B[f]];
                                                a[l[f]]=m[6][m[5]][a[u[f]]];
                                            else
                                                if Ip==149 then
                                                    a[B[f]]=Q(a[l[f]],u[f]);
                                                else
                                                    a[l[f]]=a[u[f]]%B[f];
                                                end;
                                            end;
                                        end;
                                    else
                                        if Ip<144 then
                                            if Ip==143 then
                                                a[B[f]]=a[l[f]]<=u[f];
                                            else
                                                a[u[f]]=not a[B[f]];
                                            end;
                                        else
                                            if Ip>=145 then
                                                if Ip~=146 then
                                                    x+=t;
                                                    m=if t<=0 then x>=X else x<=X;
                                                    if m then
                                                        a[B[f]]=x;
                                                        f=l[f];
                                                    else
                                                        f=u[f];
                                                    end;
                                                else
                                                    a[B[f]]=R;
                                                end;
                                            else
                                                f=if a[B[f]]<=a[l[f]]then f else u[f];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Ip<164 then
                                    if Ip<158 then
                                        if Ip>=155 then
                                            if Ip>=156 then
                                                if Ip~=157 then
                                                    a[l[f]]=a[u[f]][I[f]];
                                                else
                                                    f=if a[l[f]]~=a[u[f]]then B[f]else f;
                                                end;
                                            else
                                                a[l[f]]=b[B[f]][a[u[f]]];
                                            end;
                                        else
                                            if Ip~=154 then
                                                if S then
                                                    for Ap in _,S,nil do
                                                        local Yp=S[Ap];
                                                        if Yp then
                                                            Yp[6]=Yp;
                                                            Yp[4]=a[Ap];
                                                            Yp[5]=4;
                                                            S[Ap]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Ap,Yp in _,N,nil do
                                                        local Gp=Yp[4];
                                                        if N then
                                                            Yp=N[Ap];
                                                            if Yp then
                                                                local jp,Bp=Ap+Gp-1,U(Gp);
                                                                n(a,Ap,jp,1,Bp);
                                                                Yp[6]=Bp;
                                                                Yp[5]=1;
                                                                N[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I[f],r[f];
                                            else
                                                a[l[f]]=a[u[f]];
                                            end;
                                        end;
                                    else
                                        if Ip>=161 then
                                            if Ip>=162 then
                                                if Ip~=163 then
                                                    f=if a[B[f]]<=u[f]then f else l[f];
                                                else
                                                    a[u[f]]=d(l[f],a[B[f]]);
                                                end;
                                            else
                                                local Ap,Yp,Gp=u[f],B[f],Y[4];
                                                local jp=Q(Gp[Ap],102499434);
                                                Gp[Ap]=jp;
                                                Ap,Gp=Y[7],jp+1;
                                                jp=c(Ap,Gp);
                                                local Bp,Fp;
                                                if jp<128 then
                                                    Bp,Fp=jp,Gp+1;
                                                else
                                                    local Dp=c(Ap,Gp+1);
                                                    if Dp<128 then
                                                        Bp,Fp=(jp-128)*128+Dp,Gp+2;
                                                    else
                                                        local vp=c(Ap,Gp+2);
                                                        if vp<128 then
                                                            Bp,Fp=(jp-128)*16384+(Dp-128)+vp*128,Gp+3;
                                                        else
                                                            local lp=c(Ap,Gp+3);
                                                            Bp,Fp=(jp-128)*128+(Dp-128)*2097152+(vp-128)*16384+lp%128+(lp-lp%128)*2097152,Gp+4;
                                                        end;
                                                    end;
                                                end;
                                                jp,Gp=Yp*16843009,Fp+Bp;
                                                local Dp=Gp-Bp%4;
                                                for Bp=Fp,Dp-1,4 do
                                                    O(Ap,Bp,(Q(y(Ap,Bp),jp)));
                                                end;
                                                for jp=Dp,Gp-1,1 do
                                                    g(Ap,jp,(Q(c(Ap,jp),Yp)));
                                                end;
                                                u[f]=167;
                                                B[f]=158;
                                                l[f]=197;
                                                F[f]=88;
                                            end;
                                        else
                                            if Ip<159 then
                                                a[l[f]]=I[f]..a[u[f]];
                                            else
                                                if Ip~=160 then
                                                    rp=M;
                                                    M,m={[7]=x,[8]=W,[5]=rp,[9]=t,[6]=X},l[f];
                                                    t,X=a[m+2]+0,a[m+1]+0;
                                                    x=a[m]-t;
                                                    f=u[f];
                                                else
                                                    a[l[f]]=a[u[f]](o(a[B[f]],1,a[B[f]].n));
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if Ip>=169 then
                                        if Ip>=172 then
                                            if Ip>=173 then
                                                if Ip~=174 then
                                                    m=l[f];
                                                    a[m],a[m+1]=B[f],r[f];
                                                else
                                                    a[l[f]]=d(a[u[f]],a[B[f]]);
                                                end;
                                            else
                                                m=b[l[f]];
                                                m[6][m[5]][a[B[f]]]=a[u[f]];
                                            end;
                                        else
                                            if Ip<170 then
                                                a[l[f]]=P(a[u[f]]());elseif Ip~=171 then
                                                Z[G[f]]=I[f];
                                            else
                                                a[B[f]]=a[l[f]]/u[f];
                                            end;
                                        end;
                                    else
                                        if Ip<166 then
                                            if Ip~=165 then
                                                a[B[f]]=Q(G[f],a[u[f]]);elseif S then
                                                local Ap=l[f];
                                                local rp=S[Ap];
                                                if rp then
                                                    rp[6]=rp;
                                                    rp[4]=a[Ap];
                                                    rp[5]=4;
                                                    S[Ap]=nil;
                                                end;
                                                Ap=u[f];
                                                rp=S[Ap];
                                                if rp then
                                                    rp[6]=rp;
                                                    rp[4]=a[Ap];
                                                    rp[5]=4;
                                                    S[Ap]=nil;
                                                end;
                                            end;elseif Ip<167 then
                                            a[u[f]](G[f],a[B[f]]);elseif Ip==168 then
                                            a[l[f]]=a[u[f]]==a[B[f]];
                                        else
                                            if S then
                                                for Ap in _,S,nil do
                                                    local Ip=S[Ap];
                                                    if Ip then
                                                        Ip[6]=Ip;
                                                        Ip[4]=a[Ap];
                                                        Ip[5]=4;
                                                        S[Ap]=nil;
                                                    end;
                                                end;
                                            end;
                                            if N then
                                                for Ap,Ip in _,N,nil do
                                                    local rp=Ip[4];
                                                    if N then
                                                        Ip=N[Ap];
                                                        if Ip then
                                                            local Yp=U(rp);
                                                            n(a,Ap,Ap+rp-1,1,Yp);
                                                            Ip[6]=Yp;
                                                            Ip[5]=1;
                                                            N[Ap]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return G[f];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            else
                T,R,f,up=C,e,D,v;
            end;
            if up==136 then
                while true do
                    local D=F[f];
                    if D<85 then
                        if D<42 then
                            if D>=21 then
                                if D<31 then
                                    if D>=26 then
                                        if D>=28 then
                                            if D<29 then
                                                a[l[f]]=z(a[B[f]],a[u[f]]);
                                            else
                                                if D~=30 then
                                                    a[B[f]]=U(l[f]);
                                                else
                                                    M,m={[7]=x,[8]=W,[5]=M,[9]=t,[6]=X},u[f];
                                                    t,X=a[m+2]+0,a[m+1]+0;
                                                    x=a[m]-t;
                                                    f=B[f];
                                                end;
                                            end;
                                        else
                                            if D~=27 then
                                                local v,e,C=u[f],a[l[f]],B[f];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local rp,Yp,Gp,jp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                e=z(rp*Gp+q(z(rp*jp+Yp*Gp,65535),16),4294967295);
                                                rp=nil;
                                                repeat
                                                    C=e%4294967296;
                                                    if C~=C then
                                                        rp=0;
                                                        break;
                                                    end;
                                                    rp=C-C%1;
                                                until true;
                                                a[v]=rp;
                                            else
                                                a[u[f]]=R;
                                            end;
                                        end;
                                    else
                                        if D<23 then
                                            if D==22 then
                                                a[u[f]](a[B[f]]);
                                            else
                                                a[l[f]]=b[B[f]];
                                            end;
                                        else
                                            if D<24 then
                                                a[l[f]]=d(B[f],a[u[f]]);
                                            else
                                                if D==25 then
                                                    m=u[f];
                                                    a[m],a[m+1]=l[f],a[B[f]];
                                                else
                                                    a[l[f]][B[f]]=u[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=36 then
                                        if D<39 then
                                            if D>=37 then
                                                if D==38 then
                                                    a[l[f]]=Z[r[f]];
                                                else
                                                    a[l[f]]=q(a[u[f]],B[f]);
                                                end;
                                            else
                                                V,m=(Q(B[f],(z(Q(R,(z(K(R,29),7))),536870911)))),u[f]+1;
                                                for v=1,l[f],1 do
                                                    V=z(Q(V,(q(V,13))),536870911);
                                                    V=Q(V,(K(V,13)));
                                                    V=z(Q(V,(q(V,14))),536870911);
                                                    u[m]=Q(u[m],(z(K(V,0),127)));
                                                    B[m]=Q(B[m],(z(K(V,7),127)));
                                                    l[m]=Q(l[m],(z(K(V,14),127)));
                                                    F[m]=Q(F[m],(z(K(V,21),127)));
                                                    m=m+1;
                                                end;
                                                F[f]=54;
                                            end;
                                        else
                                            if D<40 then
                                                a[u[f]]=B;elseif D==41 then
                                                a[u[f]](a[B[f]],a[l[f]]);
                                            else
                                                a[u[f]][a[B[f]]]=G[f];
                                            end;
                                        end;
                                    else
                                        if D<33 then
                                            if D~=32 then
                                                a[l[f]][B[f]]=r[f];
                                            else
                                                a[u[f]][G[f]]=I[f];
                                            end;
                                        else
                                            if D>=34 then
                                                if D==35 then
                                                    m=B[f];
                                                    a[m],a[m+1]=G[f],u[f];
                                                else
                                                    a[l[f]]=a[u[f]]//a[B[f]];
                                                end;
                                            else
                                                V,m=u[f],l[f]+1;
                                                for v=1,B[f],1 do
                                                    V=z(Q(V,(q(V,13))),536870911);
                                                    V=Q(V,(K(V,13)));
                                                    V=z(Q(V,(q(V,14))),536870911);
                                                    u[m]=Q(u[m],(z(K(V,0),127)));
                                                    B[m]=Q(B[m],(z(K(V,7),127)));
                                                    l[m]=Q(l[m],(z(K(V,14),127)));
                                                    F[m]=Q(F[m],(z(K(V,21),127)));
                                                    m=m+1;
                                                end;
                                                F[f]=54;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D<10 then
                                    if D>=5 then
                                        if D>=7 then
                                            if D>=8 then
                                                if D==9 then
                                                    a[u[f]]=a[B[f]]~=a[l[f]];
                                                else
                                                    f=if r[f]~=a[B[f]]then l[f]else f;
                                                end;
                                            else
                                                a[u[f]]=G[f];
                                            end;
                                        else
                                            if D==6 then
                                                local v,e,C=u[f],a[l[f]],a[B[f]];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local C,rp,Yp,Gp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                Ip=z(C*Yp+q(z(C*Gp+rp*Yp,65535),16),4294967295);
                                                rp=nil;
                                                repeat
                                                    e=Ip%4294967296;
                                                    if e~=e then
                                                        rp=0;
                                                        break;
                                                    end;
                                                    rp=e-e%1;
                                                until true;
                                                a[v]=rp;
                                            else
                                                a[l[f]]=Y;
                                                a[u[f+1]]=F;
                                                a[u[f+2]]=u;
                                                a[u[f+3]]=B;
                                                f+=3;
                                            end;
                                        end;
                                    else
                                        if D>=2 then
                                            if D>=3 then
                                                if D~=4 then
                                                    a[l[f]]=A;
                                                else
                                                    a[l[f]]=Q(a[B[f]],r[f]);
                                                end;
                                            else
                                                a[l[f]]=a[u[f]]*a[B[f]];
                                            end;elseif D==1 then
                                            a[l[f]]=a[u[f]]%B[f];
                                        else
                                            a[u[f]]=u;
                                        end;
                                    end;
                                else
                                    if D<15 then
                                        if D>=12 then
                                            if D<13 then
                                                a[l[f]]=a[u[f]]>=B[f];
                                            else
                                                if D~=14 then
                                                    a[u[f]]=F;
                                                else
                                                    T=a[l[f]];
                                                end;
                                            end;
                                        else
                                            if D==11 then
                                                a[u[f]+a[B[f]]]=a[l[f]];
                                            else
                                                a[u[f]]=l[f]^a[B[f]];
                                            end;
                                        end;
                                    else
                                        if D>=18 then
                                            if D<19 then
                                                m,V,i,p=l[f],u[f],B[f],Q(T,z(K(T,14),262143),(z(K(T,28),15)));
                                                s=m<2097152 and 7 or 14;
                                                L,H=K(m,s),z(m,q(1,s)-1);
                                                u[f]=Q(V,36,(z(p,127)));
                                                B[f]=Q(i,65,(z(K(p,7),127)));
                                                l[f]=Q(H,4,(z(K(p,14),127)));
                                                F[f]=Q(L,125,(z(K(p,21),127)));
                                                f=f-1;
                                            else
                                                if D~=20 then
                                                    a[u[f]]=I[f]*a[l[f]];
                                                else
                                                    x+=t;
                                                    m=if t<=0 then x>=X else x<=X;
                                                    if m then
                                                        a[B[f]]=x;
                                                        f=u[f];
                                                    else
                                                        f=l[f];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if D>=16 then
                                                if D==17 then
                                                    a[l[f]]=a[B[f]]>=a[u[f]];
                                                else
                                                    local v,e,C=u[f],l[f],Y[4];
                                                    local Ap=Q(C[v],102499434);
                                                    C[v]=Ap;
                                                    v,C=Y[7],Ap+1;
                                                    Ap=c(v,C);
                                                    local Ip,rp;
                                                    if Ap<128 then
                                                        Ip,rp=Ap,C+1;
                                                    else
                                                        local Yp=c(v,C+1);
                                                        if Yp<128 then
                                                            Ip,rp=(Ap-128)*128+Yp,C+2;
                                                        else
                                                            local Gp=c(v,C+2);
                                                            if Gp<128 then
                                                                Ip,rp=(Ap-128)*16384+(Yp-128)+Gp*128,C+3;
                                                            else
                                                                local jp=c(v,C+3);
                                                                Ip,rp=(Ap-128)*128+(Yp-128)*2097152+(Gp-128)*16384+jp%128+(jp-jp%128)*2097152,C+4;
                                                            end;
                                                        end;
                                                    end;
                                                    Ap,C=e*16843009,rp+Ip;
                                                    local Yp=C-Ip%4;
                                                    for Ip=rp,Yp-1,4 do
                                                        O(v,Ip,(Q(y(v,Ip),Ap)));
                                                    end;
                                                    for Ap=Yp,C-1,1 do
                                                        g(v,Ap,(Q(c(v,Ap),e)));
                                                    end;
                                                    u[f]=251;
                                                    l[f]=6;
                                                    B[f]=209;
                                                    F[f]=54;
                                                end;
                                            else
                                                m=B[f];
                                                a[m],a[m+1]=a[l[f]],r[f];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=63 then
                                if D>=74 then
                                    if D<79 then
                                        if D<76 then
                                            if D==75 then
                                                f=if a[u[f]]then B[f]else l[f];
                                            else
                                                local v,e,C=u[f],G[f],a[B[f]];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local e,C,rp,Yp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                Ip=z(e*rp+q(z(e*Yp+C*rp,65535),16),4294967295);
                                                Ap=nil;
                                                repeat
                                                    rp=Ip%4294967296;
                                                    if rp~=rp then
                                                        Ap=0;
                                                        break;
                                                    end;
                                                    Ap=rp-rp%1;
                                                until true;
                                                a[v]=Ap;
                                            end;
                                        else
                                            if D>=77 then
                                                if D~=78 then
                                                    a[l[f]]=Y;
                                                    a[u[f+1]]=F;
                                                    a[u[f+2]]=u;
                                                    f+=2;
                                                else
                                                    local v,e,C=u[f],Q(B[f],(z(Q(T,(z(K(T,29),7))),536870911))),Y[4];
                                                    local Ap=Q(C[v],102499434);
                                                    C[v]=Ap;
                                                    v,C=Y[7],Ap+1;
                                                    Ap=c(v,C);
                                                    local Ip,rp;
                                                    if Ap<128 then
                                                        Ip,rp=Ap,C+1;
                                                    else
                                                        local Yp=c(v,C+1);
                                                        if Yp<128 then
                                                            Ip,rp=(Ap-128)*128+Yp,C+2;
                                                        else
                                                            local Gp=c(v,C+2);
                                                            if Gp<128 then
                                                                Ip,rp=(Ap-128)*16384+(Yp-128)+Gp*128,C+3;
                                                            else
                                                                local jp=c(v,C+3);
                                                                Ip,rp=(Ap-128)*128+(Yp-128)*2097152+(Gp-128)*16384+jp%128+(jp-jp%128)*2097152,C+4;
                                                            end;
                                                        end;
                                                    end;
                                                    C,Ap=e*16843009,rp+Ip;
                                                    local Yp=Ap-Ip%4;
                                                    for Ip=rp,Yp-1,4 do
                                                        O(v,Ip,(Q(y(v,Ip),C)));
                                                    end;
                                                    for C=Yp,Ap-1,1 do
                                                        g(v,C,(Q(c(v,C),e)));
                                                    end;
                                                    u[f]=13;
                                                    B[f]=158;
                                                    l[f]=57;
                                                    F[f]=54;
                                                end;
                                            else
                                                a[B[f]]=a[l[f]]-r[f];
                                            end;
                                        end;
                                    else
                                        if D>=82 then
                                            if D<83 then
                                                a[l[f]]=Q(u[f],a[B[f]]);elseif D==84 then
                                                a[B[f]](r[f]);
                                            else
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap,Ip=v+C-1,U(C);
                                                                n(a,v,Ap,1,Ip);
                                                                e[6]=Ip;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[B[f]]();
                                            end;
                                        else
                                            if D>=80 then
                                                if D==81 then
                                                    a[l[f]]=a[B[f]]%r[f];
                                                else
                                                    f=if a[l[f]]<=a[u[f]]then f else B[f];
                                                end;
                                            else
                                                a[u[f]]=a[l[f]](I[f]);
                                            end;
                                        end;
                                    end;
                                else
                                    if D<68 then
                                        if D<65 then
                                            if D~=64 then
                                                f=a[l[f]];
                                            else
                                                m=b[l[f]];
                                                m[6][m[5]][a[B[f]]]=a[u[f]];
                                            end;
                                        else
                                            if D>=66 then
                                                if D==67 then
                                                    if S then
                                                        for v in _,S,nil do
                                                            local e=S[v];
                                                            if e then
                                                                e[6]=e;
                                                                e[4]=a[v];
                                                                e[5]=4;
                                                                S[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for v,e in _,N,nil do
                                                            local C=e[4];
                                                            if N then
                                                                e=N[v];
                                                                if e then
                                                                    local Ap,Ip=v+C,U(C);
                                                                    n(a,v,Ap-1,1,Ip);
                                                                    e[6]=Ip;
                                                                    e[5]=1;
                                                                    N[v]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[u[f]],a[l[f]];
                                                else
                                                    a[u[f]][B[f]]=a[l[f]];
                                                end;
                                            else
                                                f=if a[u[f]]<B[f]then f else l[f];
                                            end;
                                        end;
                                    else
                                        if D<71 then
                                            if D>=69 then
                                                if D==70 then
                                                    a[l[f]]=a[u[f]]==B[f];
                                                else
                                                    a[B[f]]=d(r[f],a[l[f]]);
                                                end;
                                            else
                                                a[l[f]]=a[B[f]][r[f]];
                                            end;
                                        else
                                            if D<72 then
                                                m=a[B[f]];
                                                a[l[f]]=P(o(m,u[f],m.n));
                                            else
                                                if D==73 then
                                                    f=if l[f]<a[B[f]]then f else u[f];
                                                else
                                                    m,V,i,p=l[f],u[f],B[f],Q(T,z(K(T,14),262143),(z(K(T,28),15)));
                                                    s=V<16384 and 7 or(V<2097152 and 14 or 21);
                                                    L,H=K(V,s),z(V,q(1,s)-1);
                                                    F[f]=Q(L,2,(z(K(p,21),127)));
                                                    u[f]=Q(H,84,(z(p,127)));
                                                    l[f]=Q(m,33,(z(K(p,14),127)));
                                                    B[f]=Q(i,96,(z(K(p,7),127)));
                                                    f=f-1;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D<52 then
                                    if D>=47 then
                                        if D<49 then
                                            if D==48 then
                                                a[l[f]]=a[u[f]]-a[B[f]];
                                            else
                                                a[l[f]]=a[B[f]]%a[u[f]];
                                            end;
                                        else
                                            if D<50 then
                                                a[l[f]]=u[f]+a[B[f]];
                                            else
                                                if D==51 then
                                                    m,V,i=l[f],B[f],u[f];
                                                    p,s=m+i-1,m+V;
                                                    L=a[s];
                                                    H=L.n;
                                                    h=V+H-1;
                                                    L.n=h;
                                                    n(L,1,H,V,L);
                                                    n(a,m+1,s-1,1,L);
                                                    J=P(a[m](o(L,1,L.n)));
                                                    n(J,1,i,m,a);
                                                else
                                                    m=b[B[f]];
                                                    a[u[f]]=m[6][m[5]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<44 then
                                            if D==43 then
                                                a[B[f]]=d(a[l[f]],a[u[f]]);
                                            else
                                                a[l[f]][a[u[f]]]=a[B[f]];
                                            end;
                                        else
                                            if D<45 then
                                                m,V,i=B[f],l[f],u[f];
                                                p=a[m];
                                                n(a,m+1,m+V,i+1,p);
                                            else
                                                if D==46 then
                                                    a[u[f]]=I[f]+G[f];
                                                else
                                                    a[l[f]]=a[B[f]]..a[u[f]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=57 then
                                        if D>=60 then
                                            if D<61 then
                                                a[u[f]]=a[B[f]]<=a[l[f]];
                                            else
                                                if D==62 then
                                                    a[u[f]]=z(a[B[f]],l[f]);
                                                else
                                                    m=b[u[f]];
                                                    m[6][m[5]]=I[f];
                                                end;
                                            end;
                                        else
                                            if D>=58 then
                                                if D~=59 then
                                                    a[B[f]]=u[f];
                                                else
                                                    a[u[f]]=a[B[f]]();
                                                end;
                                            else
                                                a[l[f]]=Y;
                                            end;
                                        end;
                                    else
                                        if D>=54 then
                                            if D>=55 then
                                                if D==56 then
                                                    f=if a[u[f]]<a[B[f]]then f else l[f];
                                                else
                                                    x,X,t=M[7],M[6],M[9];
                                                    W,M=M[8],M[5];
                                                end;
                                            else
                                            end;
                                        else
                                            if D~=53 then
                                                a[l[f]]=-a[B[f]];
                                            else
                                                local v,e,C=B[f],u[f],a[l[f]];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local e,C,rp,Yp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                Ap=z(e*rp+q(z(e*Yp+C*rp,65535),16),4294967295);
                                                C=nil;
                                                repeat
                                                    rp=Ap%4294967296;
                                                    if rp~=rp then
                                                        C=0;
                                                        break;
                                                    end;
                                                    C=rp-rp%1;
                                                until true;
                                                a[v]=C;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if D<128 then
                            if D<106 then
                                if D<95 then
                                    if D>=90 then
                                        if D>=92 then
                                            if D>=93 then
                                                if D==94 then
                                                    a[u[f]]=a[l[f]]*B[f];
                                                else
                                                    for v=l[f],B[f],1 do
                                                        a[v]=nil;
                                                    end;
                                                end;
                                            else
                                                f=if a[l[f]]~=a[u[f]]then B[f]else f;
                                            end;
                                        else
                                            if D==91 then
                                                m,V,i=u[f],B[f],l[f];
                                                p=m+V;
                                                a[m]=P(a[m](o(a,m+1,p)));
                                            else
                                                m,V=u[f],a[B[f]];
                                                a[m+1]=V;
                                                a[m]=V[G[f]];
                                            end;
                                        end;
                                    else
                                        if D<87 then
                                            if D==86 then
                                                a[u[f]]=Q(a[l[f]],a[B[f]]);
                                            else
                                                a[B[f]]=a[u[f]]<l[f];
                                            end;elseif D>=88 then
                                            if D==89 then
                                                a[u[f]]=T;
                                            else
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap=U(C);
                                                                n(a,v,v+C-1,1,Ap);
                                                                e[6]=Ap;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            end;
                                        else
                                            a[l[f]]=a[B[f]]..r[f];
                                        end;
                                    end;
                                else
                                    if D>=100 then
                                        local v,e,C=m,V,i;
                                        if D>=103 then
                                            if D>=104 then
                                                if D==105 then
                                                    a[B[f]]=a[l[f]]<a[u[f]];
                                                else
                                                    m=B[f];
                                                    i=m+u[f];
                                                    if S then
                                                        for Ap in _,S,nil do
                                                            local Ip=S[Ap];
                                                            if Ip then
                                                                Ip[6]=Ip;
                                                                Ip[4]=a[Ap];
                                                                Ip[5]=4;
                                                                S[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for Ap,Ip in _,N,nil do
                                                            local rp=Ip[4];
                                                            if N then
                                                                Ip=N[Ap];
                                                                if Ip then
                                                                    local Yp,Gp=Ap+rp-1,U(rp);
                                                                    n(a,Ap,Yp,1,Gp);
                                                                    Ip[6]=Gp;
                                                                    Ip[5]=1;
                                                                    N[Ap]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[m](o(a,m+1,i));
                                                end;
                                            else
                                                a[u[f]]=a[B[f]]+l[f];
                                            end;elseif D>=101 then
                                            if D~=102 then
                                                a[u[f]]=a[B[f]]/l[f];elseif S then
                                                local Ap=l[f];
                                                local Ip=S[Ap];
                                                if Ip then
                                                    Ip[6]=Ip;
                                                    Ip[4]=a[Ap];
                                                    Ip[5]=4;
                                                    S[Ap]=nil;
                                                end;
                                                Ip=B[f];
                                                Ap=S[Ip];
                                                if Ap then
                                                    Ap[6]=Ap;
                                                    Ap[4]=a[Ip];
                                                    Ap[5]=4;
                                                    S[Ip]=nil;
                                                end;
                                            end;
                                        else
                                            a[B[f]]();
                                        end;
                                        m,V,i=v,e,C;
                                    else
                                        if D>=97 then
                                            if D<98 then
                                                m,V,i=B[f],l[f],u[f];
                                                p,s,L=m+i-1,m+V,P(a[m](o(a,m+1,m+V)));
                                                n(L,1,i,m,a);
                                            else
                                                if D~=99 then
                                                    a[u[f]]=a[B[f]]*G[f];
                                                else
                                                    local v,e,C=B[f],a[l[f]];
                                                    repeat
                                                        local Ap=e%4294967296;
                                                        if Ap~=Ap then
                                                            C=0;
                                                            break;
                                                        end;
                                                        C=Ap-Ap%1;
                                                    until true;
                                                    a[v]=C;
                                                end;
                                            end;
                                        else
                                            if D==96 then
                                                a[B[f]]=a[u[f]];
                                            else
                                                a[l[f]]=a[B[f]]==a[u[f]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D>=117 then
                                    if D>=122 then
                                        if D<125 then
                                            if D<123 then
                                                a[l[f]]={};elseif D~=124 then
                                                a[l[f]]=a[B[f]](a[u[f]]);
                                            else
                                                a[u[f]]=P(a[B[f]](o(a[l[f]],1,a[l[f]].n)));
                                            end;
                                        else
                                            if D<126 then
                                                f=if a[u[f]]then l[f]else B[f];
                                            else
                                                if D==127 then
                                                    f=l[f];
                                                else
                                                    a[B[f]]=w(a[l[f]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<119 then
                                            if D~=118 then
                                                a[l[f]]=z(B[f],a[u[f]]);
                                            else
                                                a[l[f]]=Z[r[f]][I[f]];
                                            end;
                                        else
                                            if D<120 then
                                                m=b[l[f]];
                                                m[6][m[5]]=a[B[f]];
                                            else
                                                if D~=121 then
                                                    a[B[f]]=a[u[f]]>l[f];
                                                else
                                                    m,V,i=B[f],l[f],u[f];
                                                    p=m+V;
                                                    s=a[p];
                                                    L=s.n;
                                                    H=V+L-1;
                                                    s.n=H;
                                                    n(s,1,L,V,s);
                                                    n(a,m+1,p-1,1,s);
                                                    a[m]=P(a[m](o(s,1,s.n)));
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=111 then
                                        if D>=114 then
                                            if D<115 then
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap,Ip=v+C,U(C);
                                                                n(a,v,Ap-1,1,Ip);
                                                                e[6]=Ip;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return r[f],G[f];elseif D~=116 then
                                                a[l[f]]=a[B[f]]//u[f];
                                            else
                                                a[B[f]]=#a[l[f]];
                                            end;elseif D>=112 then
                                            if D==113 then
                                                a[u[f]]=b[l[f]][I[f]];
                                            else
                                                a[u[f]]=K(a[B[f]],l[f]);
                                            end;
                                        else
                                            a[u[f]]=a[B[f]]-l[f];
                                        end;
                                    else
                                        if D>=108 then
                                            if D>=109 then
                                                if D~=110 then
                                                    a[u[f]]=G[f]..a[B[f]];elseif S then
                                                    local v=l[f];
                                                    local e=S[v];
                                                    if e then
                                                        e[6]=e;
                                                        e[4]=a[v];
                                                        e[5]=4;
                                                        S[v]=nil;
                                                    end;
                                                end;
                                            else
                                                m=l[f];
                                                a[m],a[m+1]=r[f],I[f];
                                            end;
                                        else
                                            if D==107 then
                                                m=u[f];
                                                a[m],a[m+1]=a[l[f]],a[B[f]];
                                            else
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap,Ip=v+C-1,U(C);
                                                                n(a,v,Ap,1,Ip);
                                                                e[6]=Ip;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[u[f]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=149 then
                                if D>=160 then
                                    if D>=165 then
                                        if D<168 then
                                            if D>=166 then
                                                if D~=167 then
                                                    if S then
                                                        for v in _,S,nil do
                                                            local e=S[v];
                                                            if e then
                                                                e[6]=e;
                                                                e[4]=a[v];
                                                                e[5]=4;
                                                                S[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for v,e in _,N,nil do
                                                            local C=e[4];
                                                            if N then
                                                                e=N[v];
                                                                if e then
                                                                    local Ap=U(C);
                                                                    n(a,v,v+C-1,1,Ap);
                                                                    e[6]=Ap;
                                                                    e[5]=1;
                                                                    N[v]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[l[f]](a[u[f]],a[B[f]]);
                                                else
                                                    m=u[f];
                                                    a[m],a[m+1]=B[f],G[f];
                                                end;
                                            else
                                                m=l[f];
                                                a[m],a[m+1]=a[B[f]],u[f];
                                            end;
                                        else
                                            if D<169 then
                                                a[u[f]](G[f],I[f]);
                                            else
                                                if D==170 then
                                                    local v;
                                                    local e,C,Ap=u[f],G[f],I[f];
                                                    local Ip=Ap[-2];
                                                    if Ip then
                                                        local rp=#Ip/3;
                                                        if rp>0 then
                                                            v={};
                                                            local Yp,Gp=S,N;
                                                            for jp=1,rp,1 do
                                                                local rp=(jp-1)*3;
                                                                local Bp,Fp=Ip[rp+3],Ip[rp+2];
                                                                if Bp==2 then
                                                                    Yp=Yp or{};
                                                                    local Dp=Yp[Fp];
                                                                    if Dp then
                                                                     else
                                                                        Dp={[6]=a,[5]=Fp};
                                                                        Yp[Fp]=Dp;
                                                                    end;
                                                                    v[jp]=Dp;
                                                                else
                                                                    if Bp==3 then
                                                                        v[jp]=a[Fp];
                                                                    else
                                                                        if Bp==1 then
                                                                            v[jp]=b[Fp];
                                                                        else
                                                                            if Bp==0 then
                                                                                Gp=Gp or{};
                                                                                local Bp=Gp[Fp];
                                                                                if Bp then
                                                                                 else
                                                                                    Bp={[5]=Fp,[6]=a,[4]=Ip[rp+1]};
                                                                                    Gp[Fp]=Bp;
                                                                                end;
                                                                                v[jp]=Bp;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                            S,N=Yp,Gp;
                                                        else
                                                        end;
                                                    else
                                                    end;
                                                    Ip=Ap[-1];
                                                    Ap[Ip]=v;
                                                    local v=C(o(Ap,1,Ap[0]));
                                                    Ap[Ip]=nil;
                                                    a[e]=v;
                                                else
                                                    a[l[f]]=a[u[f]]+I[f];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D>=162 then
                                            if D<163 then
                                                a[u[f]]=a[B[f]](o(a[l[f]],1,a[l[f]].n));
                                            else
                                                if D~=164 then
                                                    a[l[f]][I[f]]=a[u[f]];
                                                else
                                                    f=if a[l[f]]<=u[f]then f else B[f];
                                                end;
                                            end;
                                        else
                                            if D~=161 then
                                                a[l[f]]=P(a[B[f]]());
                                            else
                                                a[u[f]]=l;
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=154 then
                                        if D<157 then
                                            if D<155 then
                                                a[l[f]]=a[B[f]]==r[f];
                                            else
                                                if D~=156 then
                                                    local v,e,C=u[f],Q(B[f],(z(Q(R,(z(K(R,29),7))),536870911))),Y[4];
                                                    local Ap=Q(C[v],102499434);
                                                    C[v]=Ap;
                                                    C,v=Y[7],Ap+1;
                                                    Ap=c(C,v);
                                                    local Ip,rp;
                                                    if Ap<128 then
                                                        Ip,rp=Ap,v+1;
                                                    else
                                                        local Yp=c(C,v+1);
                                                        if Yp<128 then
                                                            Ip,rp=(Ap-128)*128+Yp,v+2;
                                                        else
                                                            local Gp=c(C,v+2);
                                                            if Gp<128 then
                                                                Ip,rp=(Ap-128)*16384+(Yp-128)+Gp*128,v+3;
                                                            else
                                                                local jp=c(C,v+3);
                                                                Ip,rp=(Ap-128)*128+(Yp-128)*2097152+(Gp-128)*16384+jp%128+(jp-jp%128)*2097152,v+4;
                                                            end;
                                                        end;
                                                    end;
                                                    v,Ap=e*16843009,rp+Ip;
                                                    local Yp=Ap-Ip%4;
                                                    for Ip=rp,Yp-1,4 do
                                                        O(C,Ip,(Q(y(C,Ip),v)));
                                                    end;
                                                    for v=Yp,Ap-1,1 do
                                                        g(C,v,(Q(c(C,v),e)));
                                                    end;
                                                    u[f]=141;
                                                    B[f]=200;
                                                    l[f]=105;
                                                    F[f]=54;
                                                else
                                                    V,m=(Q(B[f],(z(Q(T,(z(K(T,29),7))),536870911)))),u[f]+1;
                                                    for v=1,l[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        u[m]=Q(u[m],(z(K(V,0),127)));
                                                        B[m]=Q(B[m],(z(K(V,7),127)));
                                                        l[m]=Q(l[m],(z(K(V,14),127)));
                                                        F[m]=Q(F[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    F[f]=54;
                                                end;
                                            end;
                                        else
                                            if D>=158 then
                                                if D==159 then
                                                    m=u[f];
                                                    a[m],a[m+1]=l[f],B[f];
                                                else
                                                    a[u[f]]=A[G[f]];
                                                end;
                                            else
                                                a[u[f]]=z(a[B[f]],G[f]);
                                            end;
                                        end;
                                    else
                                        if D>=151 then
                                            if D>=152 then
                                                if D~=153 then
                                                    a[B[f]]=a[l[f]]~=r[f];
                                                else
                                                    a[l[f]]=B[f]-a[u[f]];
                                                end;
                                            else
                                                a[l[f]]=a[u[f]]~=B[f];
                                            end;elseif D~=150 then
                                            a[u[f]]=Q(I[f],a[l[f]]);
                                        else
                                            a[B[f]]=b[l[f]][a[u[f]]];
                                        end;
                                    end;
                                end;
                            else
                                if D>=138 then
                                    if D<143 then
                                        if D>=140 then
                                            if D<141 then
                                                a[u[f]]=a[l[f]]<=B[f];
                                            else
                                                if D~=142 then
                                                    f=if a[l[f]]~=r[f]then B[f]else f;
                                                else
                                                    a[u[f]]=a[l[f]][a[B[f]]];
                                                end;
                                            end;
                                        else
                                            local v=f;
                                            if D==139 then
                                                m=b[l[v]];
                                                a[u[v]]=m[6][m[5]][a[B[v]]];
                                            else
                                                up=l[v];
                                                f=B[v]+1;
                                                break;
                                            end;
                                            f=v;
                                        end;
                                    else
                                        if D>=146 then
                                            if D>=147 then
                                                if D==148 then
                                                    a[B[f]]=Q(a[l[f]],u[f]);
                                                else
                                                    a[B[f]]=G[f]+a[u[f]];
                                                end;
                                            else
                                                a[u[f]]=B[f]*a[l[f]];
                                            end;
                                        else
                                            if D>=144 then
                                                if D==145 then
                                                    a[u[f]]=z(I[f],a[l[f]]);
                                                else
                                                    f=if a[B[f]]~=u[f]then l[f]else f;
                                                end;
                                            else
                                                a[l[f]]=a[B[f]][u[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=133 then
                                        if D<135 then
                                            if D~=134 then
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap=U(C);
                                                                n(a,v,v+C-1,1,Ap);
                                                                e[6]=Ap;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[u[f]],G[f];
                                            else
                                                a[l[f]]=A[B[f]];
                                            end;
                                        else
                                            if D<136 then
                                                a[B[f]]=not a[u[f]];
                                            else
                                                if D~=137 then
                                                    a[l[f]]=a[u[f]]/a[B[f]];
                                                else
                                                    f=a[l[f]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<130 then
                                            if D==129 then
                                                R=a[l[f]];
                                            else
                                                a[l[f]]=a[u[f]]/I[f];
                                            end;
                                        else
                                            if D<131 then
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap=U(C);
                                                                n(a,v,v+C-1,1,Ap);
                                                                e[6]=Ap;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return r[f];elseif D==132 then
                                                a[B[f]]=a[u[f]]+a[l[f]];
                                            else
                                                f=if l[f]<=a[B[f]]then f else u[f];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            else
            end;
            if up==149 then
                while true do
                    local D=u[f];
                    if D>=96 then
                        local v;
                        if D<144 then
                            if D<120 then
                                if D>=108 then
                                    if D<114 then
                                        if D>=111 then
                                            if D>=112 then
                                                if D==113 then
                                                    a[l[f]]=F[f]+a[B[f]];
                                                else
                                                    f=if l[f]~=a[F[f]]then B[f]else f;
                                                end;
                                            else
                                                a[F[f]]=I[f]-a[l[f]];
                                            end;
                                        else
                                            if D<109 then
                                                f=a[B[f]];
                                            else
                                                if D==110 then
                                                    local e,C,Ap=F[f],a[B[f]];
                                                    repeat
                                                        local Ip=C%4294967296;
                                                        if Ip~=Ip then
                                                            Ap=0;
                                                            break;
                                                        end;
                                                        Ap=Ip-Ip%1;
                                                    until true;
                                                    a[e]=Ap;
                                                else
                                                    a[B[f]]=G[f]%a[F[f]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<117 then
                                            if D>=115 then
                                                if D~=116 then
                                                    a[F[f]]=P(a[B[f]](a[l[f]]));
                                                else
                                                    a[F[f]]=q(a[B[f]],l[f]);
                                                end;
                                            else
                                                a[l[f]]=a[B[f]]~=a[F[f]];
                                            end;
                                        else
                                            if D>=118 then
                                                if D~=119 then
                                                    a[F[f]]();
                                                else
                                                    V,m=(Q(l[f],(z(Q(T,(z(K(T,29),7))),536870911)))),F[f]+1;
                                                    for e=1,B[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        F[m]=Q(F[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        B[m]=Q(B[m],(z(K(V,14),127)));
                                                        u[m]=Q(u[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    u[f]=18;
                                                end;
                                            else
                                                m,V,i=F[f],B[f],l[f];
                                                p,s,L=m+i-1,m+V,P(a[m](o(a,m+1,m+V)));
                                                n(L,1,i,m,a);
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=102 then
                                        if D>=105 then
                                            if D>=106 then
                                                if D~=107 then
                                                    a[l[f]]=a[B[f]]>=a[F[f]];
                                                else
                                                    a[F[f]]=a[B[f]]~=l[f];
                                                end;
                                            else
                                                a[F[f]]=B;
                                            end;elseif D>=103 then
                                            if D==104 then
                                                a[F[f]]=a[B[f]]/G[f];
                                            else
                                                a[B[f]](o(a[F[f]],1,a[F[f]].n));
                                            end;
                                        else
                                            a[B[f]]=G[f]..a[F[f]];
                                        end;
                                    else
                                        if D>=99 then
                                            if D<100 then
                                                T=a[B[f]];
                                            else
                                                if D==101 then
                                                    a[B[f]]=Q(j[f],a[l[f]]);
                                                else
                                                    a[F[f]]=a[B[f]]%G[f];
                                                end;
                                            end;
                                        else
                                            if D>=97 then
                                                if D==98 then
                                                    a[B[f]]=a[F[f]]-l[f];elseif S then
                                                    local e=B[f];
                                                    local C=S[e];
                                                    if C then
                                                        C[6]=C;
                                                        C[4]=a[e];
                                                        C[5]=4;
                                                        S[e]=nil;
                                                    end;
                                                    C=l[f];
                                                    e=S[C];
                                                    if e then
                                                        e[6]=e;
                                                        e[4]=a[C];
                                                        e[5]=4;
                                                        S[C]=nil;
                                                    end;
                                                    e=F[f];
                                                    C=S[e];
                                                    if C then
                                                        C[6]=C;
                                                        C[4]=a[e];
                                                        C[5]=4;
                                                        S[e]=nil;
                                                    end;
                                                end;
                                            else
                                                a[F[f]]=B[f]-a[l[f]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D>=132 then
                                    if D<138 then
                                        if D>=135 then
                                            if D>=136 then
                                                if D==137 then
                                                    f=if a[l[f]]<=a[B[f]]then f else F[f];
                                                else
                                                    a[F[f]]=Q(a[B[f]],l[f]);
                                                end;
                                            else
                                                a[B[f]]=Y;
                                            end;
                                        else
                                            if D>=133 then
                                                if D==134 then
                                                    v=M;
                                                    M,m={[7]=x,[8]=W,[5]=v,[9]=t,[6]=X},B[f];
                                                    t,X=a[m+2]+0,a[m+1]+0;
                                                    x=a[m]-t;
                                                    f=F[f];
                                                else
                                                    local e,C,Ap=B[f],a[l[f]],j[f];
                                                    local Ip,rp=z(C,4294967295),z(Ap,4294967295);
                                                    local C,Ap,Yp,Gp=z(Ip,65535),K(Ip,16),z(rp,65535),K(rp,16);
                                                    rp=z(C*Yp+q(z(C*Gp+Ap*Yp,65535),16),4294967295);
                                                    C=nil;
                                                    repeat
                                                        Ip=rp%4294967296;
                                                        if Ip~=Ip then
                                                            C=0;
                                                            break;
                                                        end;
                                                        C=Ip-Ip%1;
                                                    until true;
                                                    a[e]=C;
                                                end;
                                            else
                                                a[B[f]](j[f],G[f]);
                                            end;
                                        end;
                                    else
                                        if D<141 then
                                            if D<139 then
                                                a[l[f]][j[f]]=B[f];elseif D==140 then
                                                a[B[f]]=a[F[f]]/l[f];
                                            else
                                                a[F[f]]=l[f];
                                            end;
                                        else
                                            if D>=142 then
                                                if D==143 then
                                                    a[F[f]]=a[B[f]]..a[l[f]];
                                                else
                                                    m=b[B[f]];
                                                    a[l[f]]=m[6][m[5]][a[F[f]]];
                                                end;
                                            else
                                                A[l[f]]=a[F[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=126 then
                                        if D>=129 then
                                            if D<130 then
                                                a[l[f]][j[f]]=I[f];
                                            else
                                                if D==131 then
                                                    a[B[f]]=Y;
                                                    a[F[f+1]]=F;
                                                    a[F[f+2]]=u;
                                                    a[F[f+3]]=B;
                                                    f+=3;
                                                else
                                                    a[F[f]]=a[B[f]]%l[f];
                                                end;
                                            end;
                                        else
                                            if D<127 then
                                                m,V,i,p=l[f],F[f],Q(R,z(K(R,14),262143),(z(K(R,28),15))),B[f];
                                                s=p<2097152 and 7 or 14;
                                                L,H=K(p,s),z(p,q(1,s)-1);
                                                u[f]=Q(L,11,(z(K(i,21),127)));
                                                F[f]=Q(V,112,(z(i,127)));
                                                l[f]=Q(m,87,(z(K(i,7),127)));
                                                B[f]=Q(H,50,(z(K(i,14),127)));
                                                f=f-1;
                                            else
                                                if D~=128 then
                                                    f=if a[l[f]]<B[f]then f else F[f];
                                                else
                                                    a[F[f]]=u;
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<123 then
                                            if D<121 then
                                                f=if a[l[f]]<=F[f]then f else B[f];
                                            else
                                                if D==122 then
                                                    if S then
                                                        for e in _,S,nil do
                                                            local C=S[e];
                                                            if C then
                                                                C[6]=C;
                                                                C[4]=a[e];
                                                                C[5]=4;
                                                                S[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for e,C in _,N,nil do
                                                            local Ap=C[4];
                                                            if N then
                                                                C=N[e];
                                                                if C then
                                                                    local Ip,rp=e+Ap,U(Ap);
                                                                    n(a,e,Ip-1,1,rp);
                                                                    C[6]=rp;
                                                                    C[5]=1;
                                                                    N[e]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return I[f],a[l[f]];
                                                else
                                                    m=b[l[f]];
                                                    a[B[f]]=m[6][m[5]];
                                                end;
                                            end;
                                        else
                                            if D<124 then
                                                f=a[l[f]];
                                            else
                                                if D~=125 then
                                                    a[F[f]](a[B[f]],o(a[l[f]],1,a[l[f]].n));
                                                else
                                                    a[F[f]]=G[f]*a[B[f]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=168 then
                                if D>=180 then
                                    if D<186 then
                                        if D>=183 then
                                            if D>=184 then
                                                if D==185 then
                                                    if S then
                                                        local e=F[f];
                                                        local C=S[e];
                                                        if C then
                                                            C[6]=C;
                                                            C[4]=a[e];
                                                            C[5]=4;
                                                            S[e]=nil;
                                                        end;
                                                        e=B[f];
                                                        C=S[e];
                                                        if C then
                                                            C[6]=C;
                                                            C[4]=a[e];
                                                            C[5]=4;
                                                            S[e]=nil;
                                                        end;
                                                    end;
                                                else
                                                    a[F[f]]=I[f]+G[f];
                                                end;
                                            else
                                                a[F[f]]=a[l[f]]>a[B[f]];
                                            end;elseif D>=181 then
                                            if D==182 then
                                                a[F[f]]=b[l[f]][a[B[f]]];
                                            else
                                                a[l[f]]=Z[I[f]][j[f]];
                                            end;
                                        else
                                            a[F[f]]=-a[B[f]];
                                        end;
                                    else
                                        if D<189 then
                                            if D>=187 then
                                                if D==188 then
                                                    a[B[f]]=F[f]*a[l[f]];
                                                else
                                                    a[B[f]]=a[l[f]];
                                                end;
                                            else
                                                if S then
                                                    for e in _,S,nil do
                                                        local C=S[e];
                                                        if C then
                                                            C[6]=C;
                                                            C[4]=a[e];
                                                            C[5]=4;
                                                            S[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for e,C in _,N,nil do
                                                        local Ap=C[4];
                                                        if N then
                                                            C=N[e];
                                                            if C then
                                                                local Ip=U(Ap);
                                                                n(a,e,e+Ap-1,1,Ip);
                                                                C[6]=Ip;
                                                                C[5]=1;
                                                                N[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            end;
                                        else
                                            if D<191 then
                                                if D~=190 then
                                                    m,V,i=l[f],B[f],F[f];
                                                    p=a[m];
                                                    n(a,m+1,m+V,i+1,p);
                                                else
                                                    m,V,i=B[f],F[f],l[f];
                                                    p,s=a[m],m+V;
                                                    L=a[s];
                                                    n(a,m+1,s-1,i+1,p);
                                                    n(L,1,L.n,i+V,p);
                                                end;
                                            else
                                                if D~=192 then
                                                    m=b[F[f]];
                                                    m[6][m[5]][I[f]]=a[l[f]];
                                                else
                                                    f=if a[B[f]]~=F[f]then l[f]else f;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if D<174 then
                                        if D<171 then
                                            if D>=169 then
                                                if D~=170 then
                                                    a[B[f]]=a[l[f]]~=j[f];
                                                else
                                                    a[l[f]]=a[B[f]]..j[f];
                                                end;
                                            else
                                                local e,C,Ap=l[f],F[f],Y[4];
                                                local Ip=Q(Ap[e],102499434);
                                                Ap[e]=Ip;
                                                e,Ap=Y[7],Ip+1;
                                                Ip=c(e,Ap);
                                                local rp,Yp;
                                                if Ip<128 then
                                                    rp,Yp=Ip,Ap+1;
                                                else
                                                    local Gp=c(e,Ap+1);
                                                    if Gp<128 then
                                                        rp,Yp=(Ip-128)*128+Gp,Ap+2;
                                                    else
                                                        local jp=c(e,Ap+2);
                                                        if jp<128 then
                                                            rp,Yp=(Ip-128)*16384+(Gp-128)+jp*128,Ap+3;
                                                        else
                                                            local Bp=c(e,Ap+3);
                                                            rp,Yp=(Ip-128)*128+(Gp-128)*2097152+(jp-128)*16384+Bp%128+(Bp-Bp%128)*2097152,Ap+4;
                                                        end;
                                                    end;
                                                end;
                                                Ip,Ap=C*16843009,Yp+rp;
                                                local Gp=Ap-rp%4;
                                                for rp=Yp,Gp-1,4 do
                                                    O(e,rp,(Q(y(e,rp),Ip)));
                                                end;
                                                for Ip=Gp,Ap-1,1 do
                                                    g(e,Ip,(Q(c(e,Ip),C)));
                                                end;
                                                l[f]=176;
                                                F[f]=110;
                                                B[f]=194;
                                                u[f]=18;
                                            end;
                                        else
                                            if D>=172 then
                                                if D~=173 then
                                                    a[l[f]]=a[F[f]]-a[B[f]];
                                                else
                                                    a[F[f]]=not a[B[f]];
                                                end;
                                            else
                                                f=if F[f]<a[B[f]]then f else l[f];
                                            end;
                                        end;
                                    else
                                        if D>=177 then
                                            if D<178 then
                                                local e,C,Ap=F[f],Q(l[f],(z(Q(T,(z(K(T,29),7))),536870911))),Y[4];
                                                local Ip=Q(Ap[e],102499434);
                                                Ap[e]=Ip;
                                                e,Ap=Y[7],Ip+1;
                                                Ip=c(e,Ap);
                                                local rp,Yp;
                                                if Ip<128 then
                                                    rp,Yp=Ip,Ap+1;
                                                else
                                                    local Gp=c(e,Ap+1);
                                                    if Gp<128 then
                                                        rp,Yp=(Ip-128)*128+Gp,Ap+2;
                                                    else
                                                        local jp=c(e,Ap+2);
                                                        if jp<128 then
                                                            rp,Yp=(Ip-128)*16384+(Gp-128)+jp*128,Ap+3;
                                                        else
                                                            local Bp=c(e,Ap+3);
                                                            rp,Yp=(Ip-128)*128+(Gp-128)*2097152+(jp-128)*16384+Bp%128+(Bp-Bp%128)*2097152,Ap+4;
                                                        end;
                                                    end;
                                                end;
                                                Ap,Ip=C*16843009,Yp+rp;
                                                local Gp=Ip-rp%4;
                                                for rp=Yp,Gp-1,4 do
                                                    O(e,rp,(Q(y(e,rp),Ap)));
                                                end;
                                                for Ap=Gp,Ip-1,1 do
                                                    g(e,Ap,(Q(c(e,Ap),C)));
                                                end;
                                                F[f]=70;
                                                l[f]=166;
                                                B[f]=147;
                                                u[f]=18;elseif D==179 then
                                                a[F[f]]=Q(a[l[f]],I[f]);
                                            else
                                                if S then
                                                    for e in _,S,nil do
                                                        local C=S[e];
                                                        if C then
                                                            C[6]=C;
                                                            C[4]=a[e];
                                                            C[5]=4;
                                                            S[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for e,C in _,N,nil do
                                                        local Ap=C[4];
                                                        if N then
                                                            C=N[e];
                                                            if C then
                                                                local Ip=U(Ap);
                                                                n(a,e,e+Ap-1,1,Ip);
                                                                C[6]=Ip;
                                                                C[5]=1;
                                                                N[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[l[f]];
                                            end;elseif D>=175 then
                                            if D==176 then
                                                a[B[f]]=a[l[f]]//a[F[f]];
                                            else
                                                a[l[f]]=z(a[F[f]],B[f]);
                                            end;
                                        else
                                            a[F[f]]=#a[B[f]];
                                        end;
                                    end;
                                end;
                            else
                                if D<156 then
                                    if D<150 then
                                        if D>=147 then
                                            local e=f;
                                            if D<148 then
                                                up=l[e];
                                                f=B[e]+1;
                                                break;elseif D~=149 then
                                                local C,Ap,Ip=F[e],Q(l[e],(z(Q(R,(z(K(R,29),7))),536870911))),Y[4];
                                                local rp=Q(Ip[C],102499434);
                                                Ip[C]=rp;
                                                Ip,C=Y[7],rp+1;
                                                rp=c(Ip,C);
                                                local Yp,Gp;
                                                if rp<128 then
                                                    Yp,Gp=rp,C+1;
                                                else
                                                    local jp=c(Ip,C+1);
                                                    if jp<128 then
                                                        Yp,Gp=(rp-128)*128+jp,C+2;
                                                    else
                                                        local Bp=c(Ip,C+2);
                                                        if Bp<128 then
                                                            Yp,Gp=(rp-128)*16384+(jp-128)+Bp*128,C+3;
                                                        else
                                                            local Fp=c(Ip,C+3);
                                                            Yp,Gp=(rp-128)*128+(jp-128)*2097152+(Bp-128)*16384+Fp%128+(Fp-Fp%128)*2097152,C+4;
                                                        end;
                                                    end;
                                                end;
                                                rp,C=Ap*16843009,Gp+Yp;
                                                local jp=C-Yp%4;
                                                for Yp=Gp,jp-1,4 do
                                                    O(Ip,Yp,(Q(y(Ip,Yp),rp)));
                                                end;
                                                for rp=jp,C-1,1 do
                                                    g(Ip,rp,(Q(c(Ip,rp),Ap)));
                                                end;
                                                F[e]=196;
                                                l[e]=12;
                                                B[e]=249;
                                                u[e]=18;
                                            else
                                                a[F[e]](G[e]);
                                            end;
                                            f=e;
                                        else
                                            if D<145 then
                                                m,V,i,p=l[f],Q(R,z(K(R,14),262143),(z(K(R,28),15))),B[f],F[f];
                                                s=i<16384 and 7 or(i<2097152 and 14 or 21);
                                                L,H=K(i,s),z(i,q(1,s)-1);
                                                B[f]=Q(H,57,(z(K(V,14),127)));
                                                l[f]=Q(m,52,(z(K(V,7),127)));
                                                F[f]=Q(p,93,(z(V,127)));
                                                u[f]=Q(L,104,(z(K(V,21),127)));
                                                f=f-1;
                                            else
                                                if D==146 then
                                                    a[B[f]]=a[l[f]]%a[F[f]];
                                                else
                                                    a[l[f]]=I[f]+a[F[f]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D>=153 then
                                            if D>=154 then
                                                if D==155 then
                                                    if S then
                                                        for e in _,S,nil do
                                                            local C=S[e];
                                                            if C then
                                                                C[6]=C;
                                                                C[4]=a[e];
                                                                C[5]=4;
                                                                S[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for e,C in _,N,nil do
                                                            local Ap=C[4];
                                                            if N then
                                                                C=N[e];
                                                                if C then
                                                                    local Ip,rp=e+Ap-1,U(Ap);
                                                                    n(a,e,Ip,1,rp);
                                                                    C[6]=rp;
                                                                    C[5]=1;
                                                                    N[e]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return G[f],o(a[F[f]],1,a[F[f]].n);
                                                else
                                                    a[F[f]]=l;
                                                end;
                                            else
                                                a[B[f]]=a[l[f]]*a[F[f]];
                                            end;elseif D<151 then
                                            a[F[f]]=a[B[f]](o(a[l[f]],1,a[l[f]].n));elseif D~=152 then
                                            a[B[f]]=a[l[f]]+a[F[f]];
                                        else
                                            a[F[f]]=F;
                                        end;
                                    end;
                                else
                                    if D<162 then
                                        if D<159 then
                                            if D>=157 then
                                                if D~=158 then
                                                    f=if a[l[f]]<a[B[f]]then f else F[f];
                                                else
                                                    R=a[B[f]];
                                                end;
                                            else
                                                f=if F[f]<=a[B[f]]then f else l[f];
                                            end;
                                        else
                                            if D>=160 then
                                                if D~=161 then
                                                    a[F[f]]=T;
                                                else
                                                    a[B[f]]=F[f]%a[l[f]];
                                                end;
                                            else
                                                v=M;
                                                M,m,V={[7]=x,[8]=W,[5]=v,[9]=t,[6]=X},l[f],E(k);
                                                V(A,a[m],a[m+1],a[m+2]);
                                                W=F[f];
                                                f,x=B[f],V;
                                            end;
                                        end;
                                    else
                                        if D>=165 then
                                            if D<166 then
                                                a[F[f]][a[B[f]]]=a[l[f]];elseif D~=167 then
                                                a[B[f]]=a[F[f]]>l[f];
                                            else
                                                a[l[f]]=a[B[f]]+j[f];
                                            end;
                                        else
                                            if D<163 then
                                                a[l[f]]=I[f];
                                            else
                                                if D==164 then
                                                    a[F[f]][B[f]]=a[l[f]];
                                                else
                                                    m=l[f];
                                                    a[m],a[m+1]=j[f],B[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if D<48 then
                            if D>=24 then
                                if D<36 then
                                    if D<30 then
                                        if D>=27 then
                                            if D<28 then
                                                f=if G[f]<a[B[f]]then f else F[f];
                                            else
                                                if D==29 then
                                                    a[l[f]]=a[F[f]][B[f]];
                                                else
                                                    V,m=(Q(l[f],(z(Q(R,(z(K(R,29),7))),536870911)))),F[f]+1;
                                                    for v=1,B[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        F[m]=Q(F[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        B[m]=Q(B[m],(z(K(V,14),127)));
                                                        u[m]=Q(u[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    u[f]=18;
                                                end;
                                            end;
                                        else
                                            if D>=25 then
                                                if D~=26 then
                                                    Z[I[f]]=a[F[f]];
                                                else
                                                    a[l[f]]=U(B[f]);
                                                end;
                                            else
                                                m=a[F[f]];
                                                a[l[f]]=P(o(m,B[f],m.n));
                                            end;
                                        end;
                                    else
                                        if D>=33 then
                                            if D<34 then
                                                a[B[f]]=a[l[f]]<=a[F[f]];elseif D~=35 then
                                                local v,e,C=B[f],a[l[f]],a[F[f]];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local e,rp,Yp,Gp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                C=z(e*Yp+q(z(e*Gp+rp*Yp,65535),16),4294967295);
                                                Ip=nil;
                                                repeat
                                                    Gp=C%4294967296;
                                                    if Gp~=Gp then
                                                        Ip=0;
                                                        break;
                                                    end;
                                                    Ip=Gp-Gp%1;
                                                until true;
                                                a[v]=Ip;
                                            else
                                                a[l[f]][a[B[f]]]=F[f];
                                            end;
                                        else
                                            if D>=31 then
                                                if D~=32 then
                                                    if S then
                                                        for v in _,S,nil do
                                                            local e=S[v];
                                                            if e then
                                                                e[6]=e;
                                                                e[4]=a[v];
                                                                e[5]=4;
                                                                S[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for v,e in _,N,nil do
                                                            local C=e[4];
                                                            if N then
                                                                e=N[v];
                                                                if e then
                                                                    local Ap,Ip=v+C,U(C);
                                                                    n(a,v,Ap-1,1,Ip);
                                                                    e[6]=Ip;
                                                                    e[5]=1;
                                                                    N[v]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[B[f]](a[l[f]]);
                                                else
                                                    a[B[f]]=a[F[f]]==a[l[f]];
                                                end;
                                            else
                                                m,V,i=F[f],l[f],B[f];
                                                p,s=m+i-1,m+V;
                                                L=a[s];
                                                H=L.n;
                                                h=V+H-1;
                                                L.n=h;
                                                n(L,1,H,V,L);
                                                n(a,m+1,s-1,1,L);
                                                J=P(a[m](o(L,1,L.n)));
                                                n(J,1,i,m,a);
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=42 then
                                        if D<45 then
                                            if D<43 then
                                                a[B[f]]=a[l[f]]-j[f];
                                            else
                                                if D==44 then
                                                    m=l[f];
                                                    a[m],a[m+1]=B[f],a[F[f]];
                                                else
                                                    a[l[f]]=a[B[f]]==j[f];
                                                end;
                                            end;
                                        else
                                            if D>=46 then
                                                if D==47 then
                                                    a[F[f]]=a[B[f]]<=l[f];
                                                else
                                                    x,X,t=M[7],M[6],M[9];
                                                    W,M=M[8],M[5];
                                                end;
                                            else
                                                if S then
                                                    for v in _,S,nil do
                                                        local e=S[v];
                                                        if e then
                                                            e[6]=e;
                                                            e[4]=a[v];
                                                            e[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,e in _,N,nil do
                                                        local C=e[4];
                                                        if N then
                                                            e=N[v];
                                                            if e then
                                                                local Ap=U(C);
                                                                n(a,v,v+C-1,1,Ap);
                                                                e[6]=Ap;
                                                                e[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return I[f];
                                            end;
                                        end;
                                    else
                                        if D<39 then
                                            local v,e,C=m,V,i;
                                            if D<37 then
                                                a[l[f]]=K(a[B[f]],F[f]);elseif D~=38 then
                                                if S then
                                                    for Ap in _,S,nil do
                                                        local Ip=S[Ap];
                                                        if Ip then
                                                            Ip[6]=Ip;
                                                            Ip[4]=a[Ap];
                                                            Ip[5]=4;
                                                            S[Ap]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Ap,Ip in _,N,nil do
                                                        local rp=Ip[4];
                                                        if N then
                                                            Ip=N[Ap];
                                                            if Ip then
                                                                local Yp,Gp=Ap+rp,U(rp);
                                                                n(a,Ap,Yp-1,1,Gp);
                                                                Ip[6]=Gp;
                                                                Ip[5]=1;
                                                                N[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return o(a[B[f]],1,a[B[f]].n);
                                            else
                                                m=l[f];
                                                i=m+B[f];
                                                if S then
                                                    for Ap in _,S,nil do
                                                        local Ip=S[Ap];
                                                        if Ip then
                                                            Ip[6]=Ip;
                                                            Ip[4]=a[Ap];
                                                            Ip[5]=4;
                                                            S[Ap]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Ap,Ip in _,N,nil do
                                                        local rp=Ip[4];
                                                        if N then
                                                            Ip=N[Ap];
                                                            if Ip then
                                                                local Yp,Gp=Ap+rp-1,U(rp);
                                                                n(a,Ap,Yp,1,Gp);
                                                                Ip[6]=Gp;
                                                                Ip[5]=1;
                                                                N[Ap]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[m](o(a,m+1,i));
                                            end;
                                            m,V,i=v,e,C;
                                        else
                                            if D<40 then
                                                m=B[f];
                                                a[m],a[m+1]=l[f],F[f];
                                            else
                                                if D==41 then
                                                    m,V,i=F[f],l[f],B[f];
                                                    p=m+V;
                                                    a[m]=P(a[m](o(a,m+1,p)));
                                                else
                                                    m=b[l[f]];
                                                    m[6][m[5]]=j[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D<12 then
                                    if D<6 then
                                        if D>=3 then
                                            if D>=4 then
                                                if D==5 then
                                                    a[l[f]]=z(a[B[f]],a[F[f]]);
                                                else
                                                    m,V=F[f],a[B[f]];
                                                    a[m+1]=V;
                                                    a[m]=V[G[f]];
                                                end;
                                            else
                                                m=b[F[f]];
                                                m[6][m[5]][a[B[f]]]=l[f];
                                            end;
                                        else
                                            if D<1 then
                                                for v=F[f],l[f],1 do
                                                    a[v]=nil;
                                                end;elseif D==2 then
                                                a[F[f]]=R;
                                            else
                                                a[F[f]]=z(a[B[f]],G[f]);
                                            end;
                                        end;
                                    else
                                        if D<9 then
                                            if D<7 then
                                                b[l[f]][j[f]]=B[f];
                                            else
                                                if D~=8 then
                                                    f=B[f];
                                                else
                                                    a[l[f]](a[B[f]],a[F[f]]);
                                                end;
                                            end;
                                        else
                                            if D>=10 then
                                                if D~=11 then
                                                    V,m=l[f],F[f]+1;
                                                    for v=1,B[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        F[m]=Q(F[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        B[m]=Q(B[m],(z(K(V,14),127)));
                                                        u[m]=Q(u[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    u[f]=18;
                                                else
                                                    m=l[f];
                                                    local v,e,C=x();
                                                    if v then
                                                        a[m]=e;
                                                        a[m+1]=C;
                                                        f=F[f];
                                                    else
                                                        f=B[f];
                                                    end;
                                                    V,i,p=v,e,C;
                                                end;
                                            else
                                                m=l[f];
                                                V,i,p,s=a[m],a[m+1],a[m+2],a[m+3];
                                                a[m]=V(i,p,s);
                                            end;
                                        end;
                                    end;
                                else
                                    if D<18 then
                                        if D<15 then
                                            if D>=13 then
                                                if D~=14 then
                                                    b[B[f]][j[f]]=G[f];
                                                else
                                                    a[l[f]]=z(I[f],a[F[f]]);
                                                end;
                                            else
                                                a[B[f]]=Q(j[f],G[f]);
                                            end;
                                        else
                                            if D>=16 then
                                                if D==17 then
                                                    m=b[F[f]];
                                                    m[6][m[5]]=a[B[f]];
                                                else
                                                    a[F[f]]=Z[I[f]];
                                                end;
                                            else
                                                local v,e,C=l[f],j[f],I[f];
                                                local Ap,Ip=z(e,4294967295),z(C,4294967295);
                                                local C,rp,Yp,Gp=z(Ap,65535),K(Ap,16),z(Ip,65535),K(Ip,16);
                                                e=z(C*Yp+q(z(C*Gp+rp*Yp,65535),16),4294967295);
                                                Ap=nil;
                                                repeat
                                                    Gp=e%4294967296;
                                                    if Gp~=Gp then
                                                        Ap=0;
                                                        break;
                                                    end;
                                                    Ap=Gp-Gp%1;
                                                until true;
                                                a[v]=Ap;
                                            end;
                                        end;
                                    else
                                        if D>=21 then
                                            if D<22 then
                                                a[F[f]]={};
                                            else
                                                if D==23 then
                                                    x+=t;
                                                    m=if t<=0 then x>=X else x<=X;
                                                    if m then
                                                        a[l[f]]=x;
                                                        f=B[f];
                                                    else
                                                        f=F[f];
                                                    end;
                                                else
                                                    f=if a[F[f]]~=G[f]then B[f]else f;
                                                end;
                                            end;
                                        else
                                            if not(D<19)then
                                                if D~=20 then
                                                    a[F[f]]=d(a[B[f]],a[l[f]]);
                                                else
                                                    a[F[f]]=a[l[f]][a[B[f]]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if D>=72 then
                                if D<84 then
                                    if D<78 then
                                        if D>=75 then
                                            if D>=76 then
                                                if D~=77 then
                                                    f=if a[l[f]]then B[f]else F[f];
                                                else
                                                    a[B[f]]=a[l[f]]>=F[f];
                                                end;
                                            else
                                                local v,e,C=F[f],I[f];
                                                local Ap=G[f];
                                                local Ip=Ap[-2];
                                                if Ip then
                                                    local rp=#Ip/3;
                                                    if rp>0 then
                                                        C={};
                                                        local Yp,Gp=S,N;
                                                        for jp=1,rp,1 do
                                                            local rp=(jp-1)*3;
                                                            local Bp,Fp=Ip[rp+3],Ip[rp+2];
                                                            if Bp==2 then
                                                                Yp=Yp or{};
                                                                local Dp=Yp[Fp];
                                                                if Dp then
                                                                 else
                                                                    Dp={[6]=a,[5]=Fp};
                                                                    Yp[Fp]=Dp;
                                                                end;
                                                                C[jp]=Dp;
                                                            else
                                                                if Bp==3 then
                                                                    C[jp]=a[Fp];
                                                                else
                                                                    if Bp==1 then
                                                                        C[jp]=b[Fp];
                                                                    else
                                                                        if Bp==0 then
                                                                            Gp=Gp or{};
                                                                            local Bp=Gp[Fp];
                                                                            if Bp then
                                                                             else
                                                                                Bp={[5]=Fp,[6]=a,[4]=Ip[rp+1]};
                                                                                Gp[Fp]=Bp;
                                                                            end;
                                                                            C[jp]=Bp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        S,N=Yp,Gp;
                                                    else
                                                    end;
                                                else
                                                end;
                                                Ip=Ap[-1];
                                                Ap[Ip]=C;
                                                local C=e(o(Ap,1,Ap[0]));
                                                Ap[Ip]=nil;
                                                a[v]=C;
                                            end;
                                        else
                                            if D<73 then
                                                a[B[f]]=Y;
                                                a[F[f+1]]=F;
                                                a[F[f+2]]=u;
                                                f+=2;
                                            else
                                                if D~=74 then
                                                    a[F[f]]=a[l[f]]==B[f];
                                                else
                                                    a[F[f]]=a[B[f]]*l[f];
                                                end;
                                            end;
                                        end;
                                    else
                                        if D<81 then
                                            if D<79 then
                                                a[l[f]]=d(j[f],a[B[f]]);elseif D~=80 then
                                                if S then
                                                    local v=B[f];
                                                    local e=S[v];
                                                    if e then
                                                        e[6]=e;
                                                        e[4]=a[v];
                                                        e[5]=4;
                                                        S[v]=nil;
                                                    end;
                                                end;
                                            else
                                                a[B[f]]=a[F[f]]<l[f];
                                            end;elseif D<82 then
                                            a[l[f]]=d(B[f],a[F[f]]);elseif D==83 then
                                            if S then
                                                for v in _,S,nil do
                                                    local e=S[v];
                                                    if e then
                                                        e[6]=e;
                                                        e[4]=a[v];
                                                        e[5]=4;
                                                        S[v]=nil;
                                                    end;
                                                end;
                                            end;
                                            if N then
                                                for v,e in _,N,nil do
                                                    local C=e[4];
                                                    if N then
                                                        e=N[v];
                                                        if e then
                                                            local Ap,Ip=v+C-1,U(C);
                                                            n(a,v,Ap,1,Ip);
                                                            e[6]=Ip;
                                                            e[5]=1;
                                                            N[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return a[F[f]]();
                                        else
                                            a[F[f]]=Q(a[l[f]],a[B[f]]);
                                        end;
                                    end;
                                else
                                    if D<90 then
                                        if D<87 then
                                            if D>=85 then
                                                if D~=86 then
                                                    a[B[f]]=A[l[f]];
                                                else
                                                    a[l[f]]=d(a[B[f]],F[f]);
                                                end;
                                            else
                                                a[l[f]]=b[B[f]][j[f]];
                                            end;
                                        else
                                            if D<88 then
                                                a[F[f]]=a[B[f]]();
                                            else
                                                f=if D==89 then if G[f]<=a[F[f]]then f else B[f]else if a[B[f]]then F[f]else l[f];
                                            end;
                                        end;
                                    else
                                        if D<93 then
                                            if D<91 then
                                                a[F[f]]=w(a[B[f]]);
                                            else
                                                if D~=92 then
                                                    f=if a[l[f]]~=a[B[f]]then F[f]else f;
                                                else
                                                    a[F[f]]=a[l[f]][I[f]];
                                                end;
                                            end;
                                        else
                                            if D>=94 then
                                                if D~=95 then
                                                    m=l[f];
                                                    a[m],a[m+1]=F[f],I[f];
                                                else
                                                    m=F[f];
                                                    a[m],a[m+1]=I[f],G[f];
                                                end;
                                            else
                                                m=B[f];
                                                local v,e=x();
                                                if v then
                                                    a[m]=e;
                                                    f=F[f];
                                                else
                                                    f=l[f];
                                                end;
                                                V,i=v,e;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if D>=60 then
                                    if D>=66 then
                                        if D>=69 then
                                            if D<70 then
                                                a[B[f]][l[f]]=j[f];
                                            else
                                                if D~=71 then
                                                    a[B[f]]=d(a[l[f]],j[f]);
                                                else
                                                    m=b[l[f]];
                                                    a[F[f]]=m[6][m[5]][I[f]];
                                                end;
                                            end;
                                        else
                                            if D>=67 then
                                                if D~=68 then
                                                    a[B[f]](a[l[f]],j[f]);
                                                else
                                                    a[B[f]+a[F[f]]]=a[l[f]];
                                                end;
                                            else
                                                a[l[f]][j[f]]=a[B[f]];
                                            end;
                                        end;
                                    else
                                        if D>=63 then
                                            if D>=64 then
                                                if D==65 then
                                                    a[l[f]]=a[B[f]]+F[f];
                                                else
                                                    a[B[f]]=a[l[f]](a[F[f]]);
                                                end;
                                            else
                                                a[B[f]]=a[F[f]]*G[f];
                                            end;
                                        else
                                            if D>=61 then
                                                if D==62 then
                                                    local j,v,e=F[f],B[f],a[l[f]];
                                                    local C,Ap=z(v,4294967295),z(e,4294967295);
                                                    local e,Ip,rp,Yp=z(C,65535),K(C,16),z(Ap,65535),K(Ap,16);
                                                    v=z(e*rp+q(z(e*Yp+Ip*rp,65535),16),4294967295);
                                                    Ap=nil;
                                                    repeat
                                                        e=v%4294967296;
                                                        if e~=e then
                                                            Ap=0;
                                                            break;
                                                        end;
                                                        Ap=e-e%1;
                                                    until true;
                                                    a[j]=Ap;
                                                else
                                                    a[l[f]](a[F[f]]);
                                                end;
                                            else
                                                m=l[f];
                                                a[m],a[m+1]=a[B[f]],a[F[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if D>=54 then
                                        if D<57 then
                                            if D<55 then
                                                a[l[f]]=a[F[f]]//B[f];elseif D~=56 then
                                                a[F[f]]=a[B[f]]/a[l[f]];
                                            else
                                                a[l[f]]=z(F[f],a[B[f]]);
                                            end;elseif D<58 then
                                            local j,v,e=l[f],I[f],a[F[f]];
                                            local C,Ap=z(v,4294967295),z(e,4294967295);
                                            local e,Ip,rp,Yp=z(C,65535),K(C,16),z(Ap,65535),K(Ap,16);
                                            Ap=z(e*rp+q(z(e*Yp+Ip*rp,65535),16),4294967295);
                                            rp=nil;
                                            repeat
                                                v=Ap%4294967296;
                                                if v~=v then
                                                    rp=0;
                                                    break;
                                                end;
                                                rp=v-v%1;
                                            until true;
                                            a[j]=rp;elseif D~=59 then
                                            a[B[f]]=Q(l[f],a[F[f]]);
                                        else
                                            a[l[f]]=b[F[f]];
                                        end;
                                    else
                                        if D<51 then
                                            if D<49 then
                                                if S then
                                                    for j in _,S,nil do
                                                        local v=S[j];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[j];
                                                            v[5]=4;
                                                            S[j]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for j,v in _,N,nil do
                                                        local e=v[4];
                                                        if N then
                                                            v=N[j];
                                                            if v then
                                                                local C=U(e);
                                                                n(a,j,j+e-1,1,C);
                                                                v[6]=C;
                                                                v[5]=1;
                                                                N[j]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[l[f]],a[F[f]];elseif D==50 then
                                                local j,v,e=F[f],a[l[f]],B[f];
                                                local C,Ap=z(v,4294967295),z(e,4294967295);
                                                local v,Ip,rp,Yp=z(C,65535),K(C,16),z(Ap,65535),K(Ap,16);
                                                C=z(v*rp+q(z(v*Yp+Ip*rp,65535),16),4294967295);
                                                e=nil;
                                                repeat
                                                    v=C%4294967296;
                                                    if v~=v then
                                                        e=0;
                                                        break;
                                                    end;
                                                    e=v-v%1;
                                                until true;
                                                a[j]=e;
                                            else
                                                a[F[f]][a[B[f]]]=G[f];
                                            end;
                                        else
                                            if D>=52 then
                                                if D==53 then
                                                    m=F[f];
                                                    a[m],a[m+1]=a[B[f]],l[f];
                                                else
                                                    a[l[f]]=B[f]^a[F[f]];
                                                end;
                                            else
                                                b[B[f]][G[f]]=a[F[f]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            else
            end;
            if up==87 then
                while true do
                    local j=F[f];
                    if j>=89 then
                        if j<134 then
                            if j<111 then
                                if j<100 then
                                    if j>=94 then
                                        if j<97 then
                                            if j>=95 then
                                                if j==96 then
                                                    local D,v,e=u[f],a[B[f]],a[l[f]];
                                                    local C,Ap=z(v,4294967295),z(e,4294967295);
                                                    local v,up,Ip,rp=z(C,65535),K(C,16),z(Ap,65535),K(Ap,16);
                                                    e=z(v*Ip+q(z(v*rp+up*Ip,65535),16),4294967295);
                                                    C=nil;
                                                    repeat
                                                        Ap=e%4294967296;
                                                        if Ap~=Ap then
                                                            C=0;
                                                            break;
                                                        end;
                                                        C=Ap-Ap%1;
                                                    until true;
                                                    a[D]=C;
                                                else
                                                    m,V,i=B[f],l[f],u[f];
                                                    p,s=m+i-1,m+V;
                                                    L=a[s];
                                                    H=L.n;
                                                    h=V+H-1;
                                                    L.n=h;
                                                    n(L,1,H,V,L);
                                                    n(a,m+1,s-1,1,L);
                                                    J=P(a[m](o(L,1,L.n)));
                                                    n(J,1,i,m,a);
                                                end;
                                            else
                                                local D;
                                                local v,J,h=B[f],a[u[f]],G[f];
                                                local e=h[-2];
                                                if e then
                                                    local C=#e/3;
                                                    if C>0 then
                                                        D={};
                                                        local Ap,up=S,N;
                                                        for Ip=1,C,1 do
                                                            local C=(Ip-1)*3;
                                                            local rp,Yp=e[C+3],e[C+2];
                                                            if rp==2 then
                                                                Ap=Ap or{};
                                                                local Gp=Ap[Yp];
                                                                if Gp then
                                                                 else
                                                                    Gp={[6]=a,[5]=Yp};
                                                                    Ap[Yp]=Gp;
                                                                end;
                                                                D[Ip]=Gp;
                                                            else
                                                                if rp==3 then
                                                                    D[Ip]=a[Yp];
                                                                else
                                                                    if rp==1 then
                                                                        D[Ip]=b[Yp];
                                                                    else
                                                                        if rp==0 then
                                                                            up=up or{};
                                                                            local rp=up[Yp];
                                                                            if rp then
                                                                             else
                                                                                rp={[5]=Yp,[6]=a,[4]=e[C+1]};
                                                                                up[Yp]=rp;
                                                                            end;
                                                                            D[Ip]=rp;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        S,N=Ap,up;
                                                    else
                                                    end;
                                                else
                                                end;
                                                e=h[-1];
                                                h[e]=D;
                                                local D=J(o(h,1,h[0]));
                                                h[e]=nil;
                                                a[v]=D;
                                            end;
                                        else
                                            if j>=98 then
                                                if j~=99 then
                                                    a[u[f]]=Q(B[f],a[l[f]]);
                                                else
                                                    f=if a[B[f]]then u[f]else l[f];
                                                end;
                                            else
                                                a[u[f]][l[f]]=a[B[f]];
                                            end;
                                        end;
                                    else
                                        if j<91 then
                                            if j~=90 then
                                                a[u[f]]=a[B[f]]*G[f];
                                            else
                                                a[l[f]]={};
                                            end;elseif j>=92 then
                                            if j==93 then
                                                a[B[f]]=A[r[f]];
                                            else
                                                a[B[f]]=a[u[f]]>=a[l[f]];
                                            end;
                                        else
                                            a[l[f]]=a;
                                        end;
                                    end;
                                else
                                    if j<105 then
                                        if j<102 then
                                            if j~=101 then
                                                a[u[f]]=F;
                                            else
                                                f=if a[B[f]]~=l[f]then u[f]else f;
                                            end;
                                        else
                                            if j<103 then
                                                a[B[f]]=q(a[u[f]],l[f]);
                                            else
                                                if j==104 then
                                                    f=if a[B[f]]<a[u[f]]then f else l[f];
                                                else
                                                    a[u[f]]=a[B[f]](a[l[f]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if j>=108 then
                                            if j<109 then
                                                a[l[f]]=a[B[f]]-a[u[f]];
                                            else
                                                if j==110 then
                                                    f=a[l[f]];
                                                else
                                                    a[u[f]](I[f],a[l[f]]);
                                                end;
                                            end;
                                        else
                                            if j<106 then
                                                local D,v,J=l[f],a[u[f]];
                                                repeat
                                                    local h=v%4294967296;
                                                    if h~=h then
                                                        J=0;
                                                        break;
                                                    end;
                                                    J=h-h%1;
                                                until true;
                                                a[D]=J;
                                            else
                                                if j~=107 then
                                                    m,V=B[f],a[u[f]];
                                                    a[m+1]=V;
                                                    a[m]=V[G[f]];
                                                else
                                                    local D,v,J=u[f],l[f],I[f];
                                                    local h,e=z(v,4294967295),z(J,4294967295);
                                                    local v,J,C,Ap=z(h,65535),K(h,16),z(e,65535),K(e,16);
                                                    e=z(v*C+q(z(v*Ap+J*C,65535),16),4294967295);
                                                    J=nil;
                                                    repeat
                                                        Ap=e%4294967296;
                                                        if Ap~=Ap then
                                                            J=0;
                                                            break;
                                                        end;
                                                        J=Ap-Ap%1;
                                                    until true;
                                                    a[D]=J;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if j>=122 then
                                    if j>=128 then
                                        if j>=131 then
                                            if j>=132 then
                                                if j==133 then
                                                    f=if a[l[f]]~=a[u[f]]then B[f]else f;
                                                else
                                                    m=u[f];
                                                    a[m],a[m+1]=I[f],G[f];
                                                end;
                                            else
                                                a[B[f]]=u[f]+a[l[f]];
                                            end;
                                        else
                                            if j<129 then
                                                a[B[f]]=a[l[f]]*a[u[f]];elseif j~=130 then
                                                a[B[f]]=P(a[l[f]]());
                                            else
                                                a[B[f]][G[f]]=r[f];
                                            end;
                                        end;
                                    else
                                        if j>=125 then
                                            if j<126 then
                                                local D,v,J=l[f],u[f],Y[4];
                                                local h=Q(J[D],102499434);
                                                J[D]=h;
                                                D,J=Y[7],h+1;
                                                h=c(D,J);
                                                local e,C;
                                                if h<128 then
                                                    e,C=h,J+1;
                                                else
                                                    local Ap=c(D,J+1);
                                                    if Ap<128 then
                                                        e,C=(h-128)*128+Ap,J+2;
                                                    else
                                                        local up=c(D,J+2);
                                                        if up<128 then
                                                            e,C=(h-128)*16384+(Ap-128)+up*128,J+3;
                                                        else
                                                            local Ip=c(D,J+3);
                                                            e,C=(h-128)*128+(Ap-128)*2097152+(up-128)*16384+Ip%128+(Ip-Ip%128)*2097152,J+4;
                                                        end;
                                                    end;
                                                end;
                                                h,J=v*16843009,C+e;
                                                local Ap=J-e%4;
                                                for e=C,Ap-1,4 do
                                                    O(D,e,(Q(y(D,e),h)));
                                                end;
                                                for h=Ap,J-1,1 do
                                                    g(D,h,(Q(c(D,h),v)));
                                                end;
                                                l[f]=217;
                                                u[f]=138;
                                                B[f]=17;
                                                F[f]=85;elseif j==127 then
                                                a[B[f]]=a[l[f]]<=r[f];
                                            else
                                                a[B[f]]=a[u[f]]>l[f];
                                            end;elseif j<123 then
                                            a[B[f]]=a[l[f]]-u[f];elseif j~=124 then
                                            a[B[f]]=a[l[f]]//a[u[f]];
                                        else
                                            a[B[f]](o(a[l[f]],1,a[l[f]].n));
                                        end;
                                    end;
                                else
                                    if j<116 then
                                        if j>=113 then
                                            if j>=114 then
                                                if j~=115 then
                                                    a[B[f]]=G[f];
                                                else
                                                    m=l[f];
                                                    a[m],a[m+1]=I[f],a[u[f]];
                                                end;
                                            else
                                                f=if a[l[f]]~=r[f]then B[f]else f;
                                            end;
                                        else
                                            if j~=112 then
                                                a[B[f]][r[f]]=a[l[f]];
                                            else
                                                a[B[f]]=K(a[u[f]],l[f]);
                                            end;
                                        end;
                                    else
                                        if j<119 then
                                            if j<117 then
                                                a[u[f]]=a[l[f]]..I[f];elseif j==118 then
                                                a[u[f]]=U(B[f]);
                                            else
                                                a[l[f]]=a[u[f]]+a[B[f]];
                                            end;
                                        else
                                            if j<120 then
                                                a[B[f]]=a[l[f]]/r[f];
                                            else
                                                if j==121 then
                                                    a[B[f]][u[f]]=l[f];
                                                else
                                                    T=a[B[f]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if j<156 then
                                if j>=145 then
                                    if j>=150 then
                                        if j>=153 then
                                            if j<154 then
                                                A[l[f]]=a[B[f]];
                                            else
                                                if j~=155 then
                                                    f=if B[f]<a[l[f]]then f else u[f];
                                                else
                                                    m=u[f];
                                                    a[m],a[m+1]=l[f],a[B[f]];
                                                end;
                                            end;
                                        else
                                            if j>=151 then
                                                if j~=152 then
                                                    a[B[f]]=P(a[l[f]](o(a[u[f]],1,a[u[f]].n)));
                                                else
                                                    a[B[f]](a[l[f]]);
                                                end;
                                            else
                                                a[l[f]]=B[f]-a[u[f]];
                                            end;
                                        end;
                                    else
                                        if j<147 then
                                            if j~=146 then
                                                a[B[f]]=a[l[f]]();
                                            else
                                                m=B[f];
                                                a[m],a[m+1]=l[f],r[f];
                                            end;
                                        else
                                            if j>=148 then
                                                if j==149 then
                                                    a[B[f]]=Q(a[u[f]],G[f]);
                                                else
                                                    m=B[f];
                                                    local D,v,J=x();
                                                    if D then
                                                        a[m]=v;
                                                        a[m+1]=J;
                                                        f=l[f];
                                                    else
                                                        f=u[f];
                                                    end;
                                                    V,i,p=D,v,J;
                                                end;
                                            else
                                                a[B[f]]=a[u[f]]<a[l[f]];
                                            end;
                                        end;
                                    end;
                                else
                                    if j>=139 then
                                        if j<142 then
                                            if j>=140 then
                                                if j~=141 then
                                                    a[u[f]]=G[f]+a[B[f]];
                                                else
                                                    a[u[f]]=B;
                                                end;
                                            else
                                                x+=t;
                                                m=if t<=0 then x>=X else x<=X;
                                                if m then
                                                    a[l[f]]=x;
                                                    f=B[f];
                                                else
                                                    f=u[f];
                                                end;
                                            end;
                                        else
                                            if j<143 then
                                                f=a[u[f]];
                                            else
                                                if j==144 then
                                                    if S then
                                                        for D in _,S,nil do
                                                            local v=S[D];
                                                            if v then
                                                                v[6]=v;
                                                                v[4]=a[D];
                                                                v[5]=4;
                                                                S[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for D,v in _,N,nil do
                                                            local J=v[4];
                                                            if N then
                                                                v=N[D];
                                                                if v then
                                                                    local h=U(J);
                                                                    n(a,D,D+J-1,1,h);
                                                                    v[6]=h;
                                                                    v[5]=1;
                                                                    N[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return G[f],r[f];
                                                else
                                                    a[l[f]]=a[B[f]+a[u[f]]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if j<136 then
                                            if j~=135 then
                                                f=if a[l[f]]<B[f]then f else u[f];
                                            else
                                                a[l[f]]=a[u[f]]+I[f];
                                            end;
                                        else
                                            if j>=137 then
                                                if j==138 then
                                                    a[l[f]]=w(a[u[f]]);
                                                else
                                                    a[u[f]]=a[B[f]]/l[f];
                                                end;
                                            else
                                                a[u[f]]=a[l[f]]==B[f];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if j<167 then
                                    if j>=161 then
                                        if j>=164 then
                                            if j>=165 then
                                                if j~=166 then
                                                    if S then
                                                        local D=l[f];
                                                        local v=S[D];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[D];
                                                            v[5]=4;
                                                            S[D]=nil;
                                                        end;
                                                    end;
                                                else
                                                    a[u[f]]=Q(a[l[f]],B[f]);
                                                end;
                                            else
                                                a[B[f]]=P(a[u[f]](a[l[f]]));
                                            end;
                                        else
                                            if j<162 then
                                                m=b[u[f]];
                                                a[B[f]]=m[6][m[5]][a[l[f]]];
                                            else
                                                if j==163 then
                                                    a[B[f]+a[l[f]]]=a[u[f]];
                                                else
                                                    a[l[f]]=-a[B[f]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if j>=158 then
                                            if j<159 then
                                                a[u[f]]();elseif j==160 then
                                                local D,v,J=l[f],I[f],a[u[f]];
                                                local h,e=z(v,4294967295),z(J,4294967295);
                                                local J,C,c,O=z(h,65535),K(h,16),z(e,65535),K(e,16);
                                                e=z(J*c+q(z(J*O+C*c,65535),16),4294967295);
                                                J=nil;
                                                repeat
                                                    v=e%4294967296;
                                                    if v~=v then
                                                        J=0;
                                                        break;
                                                    end;
                                                    J=v-v%1;
                                                until true;
                                                a[D]=J;
                                            else
                                                a[l[f]]=I[f]..a[u[f]];
                                            end;
                                        else
                                            if j~=157 then
                                                m,V,i=u[f],B[f],l[f];
                                                p=a[m];
                                                n(a,m+1,m+V,i+1,p);
                                            else
                                                a[u[f]]=R;
                                            end;
                                        end;
                                    end;
                                else
                                    local D,v=V,i;
                                    if j<173 then
                                        if j<170 then
                                            if j<168 then
                                                m=b[l[f]];
                                                m[6][m[5]]=r[f];
                                            else
                                                if j==169 then
                                                    A[G[f]]=a[B[f]];
                                                else
                                                    R=a[B[f]];
                                                end;
                                            end;
                                        else
                                            if j>=171 then
                                                if j==172 then
                                                    a[u[f]]=a[B[f]];
                                                else
                                                    a[B[f]]=u[f];
                                                end;
                                            else
                                                local J;
                                                local h,e,C=u[f],I[f],G[f];
                                                local c=C[-2];
                                                if c then
                                                    local O=#c/3;
                                                    if O>0 then
                                                        J={};
                                                        local y,g=S,N;
                                                        for w=1,O,1 do
                                                            local O=(w-1)*3;
                                                            local Ap,up=c[O+3],c[O+2];
                                                            if Ap==2 then
                                                                y=y or{};
                                                                local Ip=y[up];
                                                                if Ip then
                                                                 else
                                                                    Ip={[6]=a,[5]=up};
                                                                    y[up]=Ip;
                                                                end;
                                                                J[w]=Ip;
                                                            else
                                                                if Ap==3 then
                                                                    J[w]=a[up];
                                                                else
                                                                    if Ap==1 then
                                                                        J[w]=b[up];
                                                                    else
                                                                        if Ap==0 then
                                                                            g=g or{};
                                                                            local Ap=g[up];
                                                                            if Ap then
                                                                             else
                                                                                Ap={[5]=up,[6]=a,[4]=c[O+1]};
                                                                                g[up]=Ap;
                                                                            end;
                                                                            J[w]=Ap;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        S,N=y,g;
                                                    else
                                                    end;
                                                else
                                                end;
                                                c=C[-1];
                                                C[c]=J;
                                                local J=e(o(C,1,C[0]));
                                                C[c]=nil;
                                                a[h]=J;
                                            end;
                                        end;
                                    else
                                        if j<176 then
                                            if j<174 then
                                                m=l[f];
                                                i=m+u[f];
                                                if S then
                                                    for J in _,S,nil do
                                                        local h=S[J];
                                                        if h then
                                                            h[6]=h;
                                                            h[4]=a[J];
                                                            h[5]=4;
                                                            S[J]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for J,h in _,N,nil do
                                                        local e=h[4];
                                                        if N then
                                                            h=N[J];
                                                            if h then
                                                                local C=U(e);
                                                                n(a,J,J+e-1,1,C);
                                                                h[6]=C;
                                                                h[5]=1;
                                                                N[J]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[m](o(a,m+1,i));elseif j==175 then
                                                m=b[u[f]];
                                                m[6][m[5]]=a[B[f]];
                                            else
                                                a[l[f]](r[f]);
                                            end;
                                        else
                                            if j>=177 then
                                                if j==178 then
                                                    a[l[f]]=a[B[f]]>r[f];
                                                else
                                                    a[u[f]]=T;
                                                end;
                                            else
                                                a[B[f]](a[l[f]],a[u[f]]);
                                            end;
                                        end;
                                    end;
                                    V,i=D,v;
                                end;
                            end;
                        end;
                    else
                        if j>=44 then
                            if j<66 then
                                if j>=55 then
                                    if j<60 then
                                        if j>=57 then
                                            if j<58 then
                                                V,m=(Q(l[f],(z(Q(T,(z(K(T,29),7))),536870911)))),u[f]+1;
                                                for D=1,B[f],1 do
                                                    V=z(Q(V,(q(V,13))),536870911);
                                                    V=Q(V,(K(V,13)));
                                                    V=z(Q(V,(q(V,14))),536870911);
                                                    u[m]=Q(u[m],(z(K(V,0),127)));
                                                    l[m]=Q(l[m],(z(K(V,7),127)));
                                                    B[m]=Q(B[m],(z(K(V,14),127)));
                                                    F[m]=Q(F[m],(z(K(V,21),127)));
                                                    m=m+1;
                                                end;
                                                F[f]=85;
                                            else
                                                if j~=59 then
                                                    if S then
                                                        local D=u[f];
                                                        local v=S[D];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[D];
                                                            v[5]=4;
                                                            S[D]=nil;
                                                        end;
                                                        v=B[f];
                                                        D=S[v];
                                                        if D then
                                                            D[6]=D;
                                                            D[4]=a[v];
                                                            D[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                        D=l[f];
                                                        v=S[D];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[D];
                                                            v[5]=4;
                                                            S[D]=nil;
                                                        end;
                                                    end;
                                                else
                                                    local D,v,J=u[f],G[f],I[f];
                                                    local h,e=z(v,4294967295),z(J,4294967295);
                                                    local v,C,c,O=z(h,65535),K(h,16),z(e,65535),K(e,16);
                                                    J=z(v*c+q(z(v*O+C*c,65535),16),4294967295);
                                                    e=nil;
                                                    repeat
                                                        v=J%4294967296;
                                                        if v~=v then
                                                            e=0;
                                                            break;
                                                        end;
                                                        e=v-v%1;
                                                    until true;
                                                    a[D]=e;
                                                end;
                                            end;
                                        else
                                            if j~=56 then
                                                local D,v,J=u[f],B[f],a[l[f]];
                                                local h,e=z(v,4294967295),z(J,4294967295);
                                                local C,c,O,y=z(h,65535),K(h,16),z(e,65535),K(e,16);
                                                e=z(C*O+q(z(C*y+c*O,65535),16),4294967295);
                                                v=nil;
                                                repeat
                                                    J=e%4294967296;
                                                    if J~=J then
                                                        v=0;
                                                        break;
                                                    end;
                                                    v=J-J%1;
                                                until true;
                                                a[D]=v;
                                            else
                                                m,V,i=l[f],B[f],u[f];
                                                p,s=a[m],m+V;
                                                L=a[s];
                                                n(a,m+1,s-1,i+1,p);
                                                n(L,1,L.n,i+V,p);
                                            end;
                                        end;
                                    else
                                        if j>=63 then
                                            if j<64 then
                                                a[l[f]]=a[B[f]]%u[f];
                                            else
                                                if j==65 then
                                                    m,V,i,p=l[f],B[f],Q(T,z(K(T,14),262143),(z(K(T,28),15))),u[f];
                                                    s=m<2097152 and 7 or 14;
                                                    L,H=K(m,s),z(m,q(1,s)-1);
                                                    B[f]=Q(V,75,(z(K(i,14),127)));
                                                    u[f]=Q(p,44,(z(i,127)));
                                                    F[f]=Q(L,111,(z(K(i,21),127)));
                                                    l[f]=Q(H,4,(z(K(i,7),127)));
                                                    f=f-1;
                                                else
                                                    a[l[f]]=I[f]+r[f];
                                                end;
                                            end;
                                        else
                                            if j<61 then
                                                a[B[f]]=#a[l[f]];
                                            else
                                                if j==62 then
                                                    if S then
                                                        for D in _,S,nil do
                                                            local v=S[D];
                                                            if v then
                                                                v[6]=v;
                                                                v[4]=a[D];
                                                                v[5]=4;
                                                                S[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for D,v in _,N,nil do
                                                            local J=v[4];
                                                            if N then
                                                                v=N[D];
                                                                if v then
                                                                    local h,e=D+J,U(J);
                                                                    n(a,D,h-1,1,e);
                                                                    v[6]=e;
                                                                    v[5]=1;
                                                                    N[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return r[f];
                                                else
                                                    m=u[f];
                                                    a[m],a[m+1]=I[f],l[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if j<49 then
                                        if j<46 then
                                            if j==45 then
                                                a[l[f]]=a[B[f]]~=u[f];
                                            else
                                                if S then
                                                    for D in _,S,nil do
                                                        local v=S[D];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[D];
                                                            v[5]=4;
                                                            S[D]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for D,v in _,N,nil do
                                                        local J=v[4];
                                                        if N then
                                                            v=N[D];
                                                            if v then
                                                                local h,e=D+J,U(J);
                                                                n(a,D,h-1,1,e);
                                                                v[6]=e;
                                                                v[5]=1;
                                                                N[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[B[f]],a[u[f]];
                                            end;elseif j>=47 then
                                            if j~=48 then
                                                a[u[f]]=z(G[f],a[B[f]]);
                                            else
                                                a[B[f]]=a[l[f]](o(a[u[f]],1,a[u[f]].n));
                                            end;
                                        else
                                            a[u[f]]=Q(I[f],a[l[f]]);
                                        end;
                                    else
                                        if j<52 then
                                            if j<50 then
                                                if S then
                                                    local D=l[f];
                                                    local v=S[D];
                                                    if v then
                                                        v[6]=v;
                                                        v[4]=a[D];
                                                        v[5]=4;
                                                        S[D]=nil;
                                                    end;
                                                    D=u[f];
                                                    v=S[D];
                                                    if v then
                                                        v[6]=v;
                                                        v[4]=a[D];
                                                        v[5]=4;
                                                        S[D]=nil;
                                                    end;
                                                end;elseif j==51 then
                                                if S then
                                                    for D in _,S,nil do
                                                        local v=S[D];
                                                        if v then
                                                            v[6]=v;
                                                            v[4]=a[D];
                                                            v[5]=4;
                                                            S[D]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for D,v in _,N,nil do
                                                        local J=v[4];
                                                        if N then
                                                            v=N[D];
                                                            if v then
                                                                local h,e=D+J-1,U(J);
                                                                n(a,D,h,1,e);
                                                                v[6]=e;
                                                                v[5]=1;
                                                                N[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                a[l[f]]=A;
                                            end;
                                        else
                                            if j<53 then
                                                a[u[f]]=a[B[f]](G[f]);
                                            else
                                                if j~=54 then
                                                    m=u[f];
                                                    a[m],a[m+1]=a[l[f]],a[B[f]];
                                                else
                                                    A[I[f]]=G[f];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if j<77 then
                                    if j>=71 then
                                        if j>=74 then
                                            if j<75 then
                                                a[B[f]][a[u[f]]]=a[l[f]];elseif j~=76 then
                                                a[B[f]]=not a[l[f]];
                                            else
                                                a[l[f]]=a[B[f]]-r[f];
                                            end;elseif j<72 then
                                            for D=B[f],l[f],1 do
                                                a[D]=nil;
                                            end;elseif j~=73 then
                                            a[u[f]]=l[f]^a[B[f]];
                                        else
                                            a[B[f]]=a[l[f]]~=a[u[f]];
                                        end;
                                    else
                                        if j<68 then
                                            if j==67 then
                                                a[B[f]]=a[u[f]][a[l[f]]];
                                            else
                                                V,m=(Q(l[f],(z(Q(R,(z(K(R,29),7))),536870911)))),u[f]+1;
                                                for D=1,B[f],1 do
                                                    V=z(Q(V,(q(V,13))),536870911);
                                                    V=Q(V,(K(V,13)));
                                                    V=z(Q(V,(q(V,14))),536870911);
                                                    u[m]=Q(u[m],(z(K(V,0),127)));
                                                    l[m]=Q(l[m],(z(K(V,7),127)));
                                                    B[m]=Q(B[m],(z(K(V,14),127)));
                                                    F[m]=Q(F[m],(z(K(V,21),127)));
                                                    m=m+1;
                                                end;
                                                F[f]=85;
                                            end;
                                        else
                                            local D=m;
                                            if j>=69 then
                                                if j~=70 then
                                                    if S then
                                                        for v in _,S,nil do
                                                            local J=S[v];
                                                            if J then
                                                                J[6]=J;
                                                                J[4]=a[v];
                                                                J[5]=4;
                                                                S[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for v,J in _,N,nil do
                                                            local h=J[4];
                                                            if N then
                                                                J=N[v];
                                                                if J then
                                                                    local R=U(h);
                                                                    n(a,v,v+h-1,1,R);
                                                                    J[6]=R;
                                                                    J[5]=1;
                                                                    N[v]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    m=l[f];
                                                    return o(a,m,m+u[f]-1);
                                                else
                                                    a[u[f]]=u;
                                                end;
                                            else
                                                if S then
                                                    for v in _,S,nil do
                                                        local J=S[v];
                                                        if J then
                                                            J[6]=J;
                                                            J[4]=a[v];
                                                            J[5]=4;
                                                            S[v]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for v,J in _,N,nil do
                                                        local h=J[4];
                                                        if N then
                                                            J=N[v];
                                                            if J then
                                                                local R=U(h);
                                                                n(a,v,v+h-1,1,R);
                                                                J[6]=R;
                                                                J[5]=1;
                                                                N[v]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return G[f],a[B[f]];
                                            end;
                                            m=D;
                                        end;
                                    end;
                                else
                                    if j<83 then
                                        if j<80 then
                                            if j>=78 then
                                                if j==79 then
                                                    a[u[f]]=a[l[f]][B[f]];
                                                else
                                                    m,V,i=l[f],B[f],u[f];
                                                    p=m+V;
                                                    a[m]=P(a[m](o(a,m+1,p)));
                                                end;
                                            else
                                                a[u[f]]=a[B[f]]<=a[l[f]];
                                            end;
                                        else
                                            if j<81 then
                                                a[l[f]]=a[B[f]]%a[u[f]];
                                            else
                                                if j==82 then
                                                    a[B[f]]=a[l[f]]..a[u[f]];
                                                else
                                                    V,m=B[f],u[f]+1;
                                                    for D=1,l[f],1 do
                                                        V=z(Q(V,(q(V,13))),536870911);
                                                        V=Q(V,(K(V,13)));
                                                        V=z(Q(V,(q(V,14))),536870911);
                                                        u[m]=Q(u[m],(z(K(V,0),127)));
                                                        l[m]=Q(l[m],(z(K(V,7),127)));
                                                        B[m]=Q(B[m],(z(K(V,14),127)));
                                                        F[m]=Q(F[m],(z(K(V,21),127)));
                                                        m=m+1;
                                                    end;
                                                    F[f]=85;
                                                end;
                                            end;
                                        end;
                                    else
                                        if j>=86 then
                                            if j>=87 then
                                                if j==88 then
                                                    a[B[f]][G[f]]=u[f];
                                                else
                                                    a[B[f]]=Y;
                                                end;
                                            else
                                                f=if a[B[f]]then l[f]else u[f];
                                            end;
                                        else
                                            if j<84 then
                                                a[u[f]]=z(a[B[f]],G[f]);
                                            else
                                                if j~=85 then
                                                    a[B[f]]=Y;
                                                    a[u[f+1]]=F;
                                                    a[u[f+2]]=u;
                                                    a[u[f+3]]=B;
                                                    f+=3;
                                                else
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if j>=22 then
                                if j<33 then
                                    if j>=27 then
                                        if j>=30 then
                                            if j>=31 then
                                                if j~=32 then
                                                    x,X,t,W=M[7],M[6],M[9],M[8];
                                                    M=M[5];
                                                else
                                                    a[u[f]](a[l[f]],I[f]);
                                                end;
                                            else
                                                m,V,i,p=u[f],Q(T,z(K(T,14),262143),(z(K(T,28),15))),B[f],l[f];
                                                s=p<16384 and 7 or(p<2097152 and 14 or 21);
                                                L,H=K(p,s),z(p,q(1,s)-1);
                                                u[f]=Q(m,41,(z(V,127)));
                                                B[f]=Q(i,89,(z(K(V,14),127)));
                                                F[f]=Q(L,58,(z(K(V,21),127)));
                                                l[f]=Q(H,83,(z(K(V,7),127)));
                                                f=f-1;
                                            end;
                                        else
                                            if j<28 then
                                                a[u[f]]=l;elseif j~=29 then
                                                a[B[f]]=Q(G[f],r[f]);
                                            else
                                                a[B[f]]=Z[G[f]];
                                            end;
                                        end;
                                    else
                                        if j>=24 then
                                            if j>=25 then
                                                if j~=26 then
                                                    f=B[f];
                                                else
                                                    a[B[f]]=z(a[l[f]],a[u[f]]);
                                                end;
                                            else
                                                a[B[f]]=Y;
                                                a[u[f+1]]=F;
                                                a[u[f+2]]=u;
                                                f+=2;
                                            end;
                                        else
                                            if j==23 then
                                                if S then
                                                    for Y in _,S,nil do
                                                        local F=S[Y];
                                                        if F then
                                                            F[6]=F;
                                                            F[4]=a[Y];
                                                            F[5]=4;
                                                            S[Y]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for Y,F in _,N,nil do
                                                        local D=F[4];
                                                        if N then
                                                            F=N[Y];
                                                            if F then
                                                                local v,J=Y+D-1,U(D);
                                                                n(a,Y,v,1,J);
                                                                F[6]=J;
                                                                F[5]=1;
                                                                N[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[l[f]](a[B[f]]);
                                            else
                                                a[u[f]]=a[B[f]]+l[f];
                                            end;
                                        end;
                                    end;
                                else
                                    if j>=38 then
                                        if j>=41 then
                                            if j>=42 then
                                                if j==43 then
                                                    a[u[f]](I[f],G[f]);
                                                else
                                                    m,V,i=B[f],u[f],l[f];
                                                    p,s,L=m+i-1,m+V,P(a[m](o(a,m+1,m+V)));
                                                    n(L,1,i,m,a);
                                                end;
                                            else
                                                a[u[f]]=d(a[B[f]],l[f]);
                                            end;
                                        else
                                            if j>=39 then
                                                if j==40 then
                                                    a[l[f]]=a[B[f]][r[f]];
                                                else
                                                    a[u[f]]=a[l[f]]//B[f];
                                                end;
                                            else
                                                a[B[f]]=b[l[f]];
                                            end;
                                        end;
                                    else
                                        if j<35 then
                                            if j==34 then
                                                m=b[B[f]];
                                                a[u[f]]=m[6][m[5]];
                                            else
                                                a[u[f]]=Z[I[f]][G[f]];
                                            end;
                                        else
                                            if j>=36 then
                                                if j~=37 then
                                                    m=l[f];
                                                    local Y,F=x();
                                                    if Y then
                                                        a[m]=F;
                                                        f=u[f];
                                                    else
                                                        f=B[f];
                                                    end;
                                                    V,i=Y,F;
                                                else
                                                    a[u[f]][a[l[f]]]=I[f];
                                                end;
                                            else
                                                a[l[f]]=z(u[f],a[B[f]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if j>=11 then
                                    if j>=16 then
                                        if j>=19 then
                                            if j>=20 then
                                                if j==21 then
                                                    f=if a[B[f]]<=a[u[f]]then f else l[f];
                                                else
                                                    a[l[f]]=Q(a[B[f]],a[u[f]]);
                                                end;
                                            else
                                                a[B[f]]=d(G[f],a[u[f]]);
                                            end;
                                        else
                                            if j<17 then
                                                a[u[f]]=a[B[f]]<=l[f];elseif j~=18 then
                                                a[B[f]]=a[l[f]]==r[f];
                                            else
                                                a[u[f]]=a[B[f]]~=G[f];
                                            end;
                                        end;
                                    else
                                        if j<13 then
                                            if j==12 then
                                                m,V,i=l[f],B[f],u[f];
                                                p=m+V;
                                                s=a[p];
                                                L=s.n;
                                                H=V+L-1;
                                                s.n=H;
                                                n(s,1,L,V,s);
                                                n(a,m+1,p-1,1,s);
                                                a[m]=P(a[m](o(s,1,s.n)));
                                            else
                                                a[u[f]]=d(a[l[f]],a[B[f]]);
                                            end;
                                        else
                                            if j<14 then
                                                a[l[f]]=a[u[f]]*B[f];elseif j==15 then
                                                a[u[f]]=B[f]*a[l[f]];
                                            else
                                                if S then
                                                    for r in _,S,nil do
                                                        local Y=S[r];
                                                        if Y then
                                                            Y[6]=Y;
                                                            Y[4]=a[r];
                                                            Y[5]=4;
                                                            S[r]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if N then
                                                    for r,Y in _,N,nil do
                                                        local G=Y[4];
                                                        if N then
                                                            Y=N[r];
                                                            if Y then
                                                                local F=U(G);
                                                                n(a,r,r+G-1,1,F);
                                                                Y[6]=F;
                                                                Y[5]=1;
                                                                N[r]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return o(a[B[f]],1,a[B[f]].n);
                                            end;
                                        end;
                                    end;
                                else
                                    if j>=5 then
                                        if j<8 then
                                            local r;
                                            if j<6 then
                                                r=M;
                                                M,m={[7]=x,[8]=W,[5]=r,[9]=t,[6]=X},B[f];
                                                t,X=a[m+2]+0,a[m+1]+0;
                                                x=a[m]-t;
                                                f=u[f];
                                            else
                                                if j~=7 then
                                                    if S then
                                                        for Y in _,S,nil do
                                                            local G=S[Y];
                                                            if G then
                                                                G[6]=G;
                                                                G[4]=a[Y];
                                                                G[5]=4;
                                                                S[Y]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if N then
                                                        for Y,G in _,N,nil do
                                                            local F=G[4];
                                                            if N then
                                                                G=N[Y];
                                                                if G then
                                                                    local D,v=Y+F-1,U(F);
                                                                    n(a,Y,D,1,v);
                                                                    G[6]=v;
                                                                    G[5]=1;
                                                                    N[Y]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[B[f]];
                                                else
                                                    r=M;
                                                    M,m,V={[7]=x,[8]=W,[5]=r,[9]=t,[6]=X},B[f],E(k);
                                                    V(A,a[m],a[m+1],a[m+2]);
                                                    W,f=l[f],u[f];
                                                end;
                                                x=V;
                                            end;
                                        else
                                            if j>=9 then
                                                if j~=10 then
                                                    m=l[f];
                                                    a[m],a[m+1]=B[f],u[f];
                                                else
                                                    f=if a[l[f]]<=B[f]then f else u[f];
                                                end;
                                            else
                                                a[B[f]]=z(a[u[f]],l[f]);
                                            end;
                                        end;
                                    else
                                        if j<2 then
                                            if j~=1 then
                                                a[u[f]]=a[B[f]]==a[l[f]];
                                            else
                                                a[u[f]]=a[l[f]]%I[f];
                                            end;elseif j>=3 then
                                            if j~=4 then
                                                a[l[f]]=K(a[B[f]],a[u[f]]);
                                            else
                                                a[l[f]]=A[u[f]];
                                            end;
                                        else
                                            a[l[f]]=d(u[f],a[B[f]]);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    f=f+1;
                end;
            end;
        end;
    end;
end,[66]=buffer.writef64,H=function(A,u,I,r,Y,G,j,B,F)
    if j<=102 then
        if j<=101 then
            local D=A[41](G,B);
            return 128>D and 125 or 129,Y,r,I,D;
        else
            local B=A[41](G,Y+1);
            return 128>B and 53 or 75,Y,r,B,u;
        end;elseif j<=103 then
        return 33,1+Y,r,I,u;
    else
        local A,G=(r-128)*16384,F-128;
        local r=128*I+G+A;
        return 84,Y+3,r,I,u;
    end;
end,kU=function(A,u)
    local I={[1]=u};
    local u,r=A:Mq(I);
    if u==1 then
        return r;
    end;
end,vq=function(A,u,I,r,Y,G,j,B,F,D,v,l,f)
    if Y<=37 then
        if Y<=36 then
            local X,s,J=G[1],G[2],G[4];
            local x,t=X+s,s<=0;
            X,s=x>=J,x<=J;
            J=t and X or not t and s;
            G[1]=x;
            if J then
                return 169,v,j,D,x;
            else
                return 126,v,j,D,l;
            end;
        else
            local G=(B*D+I)%256;
            A[54](F,u,(A[126](G,A[41](l,u+v),f)));
            return 108,v,j,G,l;
        end;elseif Y<=38 then
        local u=16384*(j-128);
        local I=r-128+B*128+u;
        return 130,v+3,I,D,l;
    else
        local u=1+j;
        local I=A[41](l,u);
        return I>=128 and 123 or 158,u,I,D,l;
    end;
end,p=function(A,u,I,r,Y,G,j,B)
    if I<=123 then
        local I=A[41](u,1+Y);
        return 128<=I and 233 or 48,Y,j,I;
    else
        local I=A[41](u,3+Y);
        local A,u,F,D,v=(j-128)*128,(G-128)*2097152,16384*(r-128),I%128,I%128;
        local r=2097152*(I-v);
        I=F+(A+D)+(r+u);
        return 240,4+Y,I,B;
    end;
end,wt=function(A,u,I,r,Y,G,j,B,F,D,v)
    if I<=175 then
        D[Y]=A[126](Y*B,r);
        return 70,u;elseif I<=176 then
        local A,I,r=v[2],v[3],v[5];
        local B,D=A+I,I<=0;
        I,A=B>=r,B<=r;
        r=D and I or not D and A;
        v[2]=B;
        if r then
            return 119,B;
        else
            return 167,u;
        end;
    else
        u[1+Y]=G;
        u[Y+3]=F;
        u[2+Y]=j;
        return 197,u;
    end;
end,n=function(A,u,I,r,Y,G,j,B,F)
    if B<=1 then
        if B<=0 then
            return 120,u[1],F,r,Y,I,j;
        else
            local D,v=A[25](G,F),4+F;
            local l=D/2;
            if D%2~=0 then
                return 176,u,v,l,Y,I,j;
            else
                return 116,u,v,r,l,I,j;
            end;
        end;elseif B<=2 then
        local B=A[41](G,2+F);
        return B<128 and 186 or 139,u,F,r,Y,B,j;
    else
        local A,G,B=u[3],u[1],u[5];
        local D,v=A+G,G<=0;
        G,A=D>=B,D<=B;
        B=v and G or not v and A;
        u[3]=D;
        if B then
            return 160,u,F,r,Y,I,D;
        else
            return 146,u,F,r,Y,I,j;
        end;
    end;
end,Kt=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if r<=71 then
        if r<=70 then
            local f,X,s=I[4],I[3],I[2];
            local J,x=f+X,X<=0;
            f,X=J>=s,J<=s;
            s=x and f or not x and X;
            I[4]=J;
            if s then
                return 175,I,j,Y,v,J;
            else
                return 52,I,j,Y,v,F;
            end;
        else
            local f=D+(Y-128)*128;
            return 27,I,j+2,f,v,F;
        end;elseif r<=72 then
        local r,D=A[85](j),1+0;
        return 57,{D,1-D,j+0,I,nil},j,Y,r,F;
    else
        A[36](l,B,(A[126](A[25](G,j+B),A.qU[v],u)));
        return 118,I,j,Y,A.oU[v],F;
    end;
end,Dt=function(A,u,I,r,Y,G,j,B,F,D,v,l)
    if r<=108 then
        local f,X,s=l[1],l[3],l[5];
        local J,x=f+X,X<=0;
        f,X=J>=s,J<=s;
        s=x and f or not x and X;
        l[1]=J;
        if s then
            return 37,Y,D,J;
        else
            return 33,Y,D,F;
        end;elseif r<=109 then
        local r;
        v[I],r=A[25](B,D),4+D;
        return 57,Y,r,F;
    else
        local I=A[41](G,Y+3);
        local A,r,G,B=(D-128)*128,2097152*(u-128),(j-128)*16384,I%128;
        local u=(I-I%128)*2097152+(r+B+A)+G;
        return 157,Y+4,u,F;
    end;
end,[98]=bit32.rshift},{}):XU(...);