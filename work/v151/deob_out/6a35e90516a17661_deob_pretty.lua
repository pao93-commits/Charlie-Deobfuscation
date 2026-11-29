return setmetatable({Y8={},G8=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if G<=175 then
        if G<=174 then
            local D,o,i=J[82](l,N),N+4,1+0;
            local J=1-i;
            return 217,{D+0,J,e,nil,i},o,1,{},y;
        else
            local J=V+(y-128)*128;
            return 163,e,N+2,C,Z,J;
        end;elseif G<=176 then
        v[Y]=a;
        return 34,e,N,C,Z,y;
    else
        return 221,e[1],N,C,Z,y;
    end;
end,Q=function(J,C,v,y,N,V,a,e)
    if N<=29 then
        if N<=28 then
            local Y=J[95](a,C+1);
            return not(Y>=128)and 56 or 38,v,C,Y,V;
        else
            local Y=J[95](a,C+2);
            return not(128>Y)and 111 or 173,v,C,e,Y;
        end;elseif N<=30 then
        return 212,128*(v-128)+C,y+2,e,V;
    else
        return 84,v,C+1,e,V;
    end;
end,v=function(J,C,v,y,N,V,a,e,Y)
    if C<=106 then
        if C<=105 then
            local G=J[95](Y,2+y);
            return not(G<128)and 8 or 255,y,e,G,N,v;
        else
            local G=J[95](Y,y);
            return not(G>=128)and 35 or 2,y,G,V,N,v;
        end;elseif C<=107 then
        local C=128*(e-128);
        local G=a-128+(16384*V+C);
        return 138,y+3,G,V,N,v;
    else
        local C,a=J[82](Y,y),4+y;
        local J=C/2;
        if not(0~=C%2)then
            return 93,a,e,V,N,J;
        else
            return 197,a,e,V,J,v;
        end;
    end;
end,T=function(J,C,v,y,N,V,a,e,Y)
    if V<=122 then
        if V<=121 then
            local G=J[95](N,v);
            return 128>G and 31 or 119,v,C,G;
        else
            return 78,v+1,C,y;
        end;elseif V<=123 then
        local V=J[95](N,3+v);
        local J,N,G,l,Z=C-128,128*(Y-128),16384*(e-128),V%128*2097152,V%128;
        local e=2097152*(V-Z);
        Z=G+J+N+(l+e);
        return 52,v+4,Z,y;
    else
        return 212,1+a,C,y;
    end;
end,[22]=function(J,C,C,C)
    return function(C,v)
        local v=C[1];
        local y=C[2];
        local N=C[3];
        return function()
            local C,V,a,e,Y,G,l,Z,D,o,i,j,t,W,b=1;
            while true do
                local u,k,n=C<=5;
                if u then
                    local u=C<=2;
                    if u then
                        local u=C<=0;
                        if u then
                            return i;
                        else
                            local u=C<=1;
                            if u then
                                local u;
                                local u,T=v[5][v[4]];
                                local v=y[5][y[4]];
                                local y,T,T,c,z=J[123](u)-v;
                                T,k,n,c,z=N[5][N[4]],0,0,J[5](y),y-y%4;
                                local N,B=z-1,4+0;
                                local h,F=0-B;
                                F,C={N+0,nil,h,B,V},4;
                                V,Y,G,l,Z,D,o,i,j=F,0,0,u,v,y,T,c,z;
                            else
                                local v=J[88](e+o[W],255);
                                o[W],o[v]=o[v],o[W];
                                local y;
                                e,C,y=J[33](o[J[88](o[W]+o[v],255)],16),7,J[88](W+1,255);
                                W,b=y,v+o[y];
                            end;
                        end;elseif C<=3 then
                        local v,y=0,J[88](Y+1,255);
                        local N=J[88](G+o[y],255);
                        o[y],o[N]=o[N],o[y];
                        C,a,e,Y,G=6,v,N,J[33](o[J[88](o[y]+o[N],255)],0),y+1;elseif C<=4 then
                        local v,y,N=V[3],V[4],V[1];
                        local u,T=v+y,y<=0;
                        y,v=u>=N,u<=N;
                        N=T and y or not T and v;
                        V[3]=u;
                        if N then
                            C,t=3,u;
                        else
                            C=8;
                        end;
                    else
                        local v=V[4];
                        C,V=0,v;
                    end;elseif C<=8 then
                    if C<=6 then
                        local v=J[88](G,255);
                        local y=J[88](e+o[v],255);
                        o[v],o[y]=o[y],o[v];
                        local N;
                        G,C,e,N=J[33](o[J[88](o[v]+o[y],255)],8),2,y,J[88](v+1,255);
                        W=N;elseif C<=7 then
                        local v=J[88](b,255);
                        o[W],o[v]=o[v],o[W];
                        local y=J[74](a,Y,G,e,(J[33](o[J[88](o[W]+o[v],255)],24)));
                        J[101](i,t,(J[29](J[82](l,Z+t),y)));
                        C,a,e,Y,G=4,W,v,W,v;
                    else
                        local v=V[5];
                        C,V=10,v;
                    end;elseif C<=9 then
                    k=J[88](Y+1,255);
                    n=J[88](G+o[k],255);
                    o[k],o[n]=o[n],o[k];
                    local v=o[J[88](o[k]+o[n],255)];
                    J[92](i,a,(J[29](J[95](l,Z+a),v)));
                    C,Y,G=11,k,n;elseif C<=10 then
                    local J,v=D-1,1+0;
                    local y=j-v;
                    local N={v,J+0,nil,V,y};
                    C,V=11,N;
                else
                    local J,v,y=V[5],V[1],V[2];
                    local N,e=J+v,v<=0;
                    v,J=N>=y,N<=y;
                    y=e and v or not e and J;
                    V[5]=N;
                    if y then
                        C,a=9,N;
                    else
                        C=5;
                    end;
                end;
            end;
        end;
    end;
end,[46]=UDim2.new,y8=function(J,C,v,y,N,V,a)
    if y<=1 then
        if y<=0 then
            return 2,30,1+a,V,N;
        else
            local e=J[95](C,1+a);
            return 2,not(e<128)and 9 or 32,a,V,e;
        end;elseif y<=2 then
        return 1;
    else
        local J,C=(V-128)*128,N-128;
        local y=16384*v+(C+J);
        return 2,30,a+3,y,N;
    end;
end,[28]=Color3.new,k8=function(J,C,v,y,N,V,a,e,Y,G)
    if v<=191 then
        if v<=190 then
            local l=N+(Y-128)*128;
            return 121,G,C+2,a,V,l;
        else
            local N=J[95](G,C+2);
            if not not(128<=N)then
                return 140,G,C,a,V,N;
            else
                return 70,N,C,a,V,Y;
            end;
        end;elseif v<=192 then
        local J=(V-128)*128+y;
        return 52,G,C+2,a,J,Y;elseif v<=193 then
        return 141,G,a+128*(C-128),2,V,Y;
    else
        return 141,G,128*(C-128)+(a-128+e*16384),3,V,Y;
    end;
end,Z8=function(J,C,v,y,N,V,a,e,Y,G)
    if C<=24 then
        local l=J[95](V,e+1);
        return not(l<128)and 15 or 27,N,y,l,a;elseif C<=25 then
        local J,C,V=v[5],v[3],v[1];
        local e,l=J+C,C<=0;
        C,J=e>=V,e<=V;
        V=l and C or not l and J;
        v[5]=e;
        if V then
            return 20,N,y,Y,e;
        else
            return 28,N,y,Y,a;
        end;
    else
        local J,C=(y-128)*128,G-128;
        local v=J+(16384*Y+C);
        return 18,3+N,v,Y,a;
    end;
end,[120]=string.gsub,[82]=buffer.readu32,X=function(J,C,v,y,N,V,a,e,Y)
    if Y<=115 then
        local Y,G,l=e[4],e[1],e[2];
        local Z,D=Y+G,G<=0;
        G,Y=Z>=l,Z<=l;
        l=D and G or not D and Y;
        e[4]=Z;
        if l then
            return 94,N,C,Z;
        else
            return 220,N,C,v;
        end;
    else
        local e=J[95](V,N+3);
        local J,V,Y,G=C-128,128*(y-128),(a-128)*16384,2097152*(e%128);
        local C=(e-e%128)*2097152+(G+(V+Y))+J;
        return 174,4+N,C,v;
    end;
end,[40]=string.byte,O6=function(J,C,v,y)
    local N=J[124];
    N();
    for J,V,a,e,Y,G,l,Z,D,o in C,v,y do
        N(true,{J,V,a,e,Y,G,l,Z,D,o});
    end;
end,[37]=string.rep,[19]=coroutine.status,[14]=buffer.writeu16,r=function(J,C,v,y,N,V,a,e,Y,G,l)
    if Y<=110 then
        if Y<=109 then
            return 148,v,1+a,N,G,e,V;
        else
            local Z=128*(e-128)+V;
            return 205,v,2+a,N,G,Z,V;
        end;elseif Y<=111 then
        local Y=J[95](l,3+a);
        local l,Z,D,o,i=V-128,128*(C-128),(y-128)*16384,Y%128*2097152,Y%128;
        local C=2097152*(Y-i);
        i=l+D+(Z+C)+o;
        return 163,v,4+a,N,G,e,i;
    else
        local C=N-15233;
        local y,N,Y=J[34](C),J[34](C),1+0;
        local J=1-Y;
        return 34,{v,C+0,Y,nil,J},a,y,N,e,V;
    end;
end,[54]=3.721221135E9,Q8=function(J,C,v,y,N,V,a,e,Y)
    if V<=232 then
        if V<=231 then
            v[a]=Y;
            return 76,N,a,e;
        else
            local v,Y,G=y[5],y[3],y[2];
            local l,Z=v+Y,Y<=0;
            v,Y=l>=G,l<=G;
            G=Z and v or not Z and Y;
            y[5]=l;
            if G then
                return 181,N,a,l;
            else
                return 32,N,a,e;
            end;
        end;elseif V<=233 then
        return 176,N+1,a,e;
    else
        local v=J[95](C,2+N);
        return v<128 and 243 or 44,N,v,e;
    end;
end,[9]=buffer.writef32,[97]=setfenv,l8=function(J,C,v,y)
    local N;
    local V,a,e,Y,G,l,Z,D,o,i,j,t,W,b,u,k,n,T,c,z,B,h,F,x,R,p,O,S,g=J[95],J.Y8,J[101],J.P8,J[82],J.L8,J[29],J[81],J[5703],J[92],J[106],J._,J[88],J[12],J[34],J[65],J[26],J[118],J[5],J[6394],J[59],J[0],J[72],J[105],J[94],J[37],J.l8,34;
    local _;
    local P,K,H,f,A,U,m,s,d,E,L,Q=C,v,y;
    while true do
        if S<=17 then
            if S<=8 then
                if S<=3 then
                    local C,q,w,I,M=J:y8(d,s,S,m,U,H);
                    if C==2 then
                        S,H,U,m=q,w,I,M;elseif C==1 then
                        return P,K;
                    end;elseif S<=5 then
                    S,H,U=J:M8(m,d,H,s,S,U,N);elseif S<=6 then
                    S,A,U=J:E8(f,A,m,s,U);elseif S<=7 then
                    S,U=J:t8(U,g);
                else
                    _=N[4];
                    y={__index=function(C,q)
                        local w,I=144;
                        local M,X,r,J2,C2,v2,y2,N2,V2,a2,e2,Y2,G2,l2=C,q;
                        while true do
                            local Z2,D2,o2,i2;
                            if w<=102 then
                                q=nil;
                                if w<=50 then
                                    if w<=24 then
                                        if w<=11 then
                                            if w<=5 then
                                                if w<=2 then
                                                    if w<=0 then
                                                        C=V(e2,2);
                                                        w,C2=not(C<128)and 58 or 8,C;elseif w<=1 then
                                                        local C,j2,t2=I[2],I[1],I[4];
                                                        local W2,b2=C+j2,j2<=0;
                                                        C,j2=W2>=t2,W2<=t2;
                                                        t2=b2 and C or not b2 and j2;
                                                        I[2]=W2;
                                                        if t2 then
                                                            w,Y2=179,W2;
                                                        else
                                                            w=158;
                                                        end;
                                                    else
                                                        local C=V(y2,2+J2);
                                                        w,N2=not(C>=128)and 164 or 107,C;
                                                    end;elseif w<=3 then
                                                    local C=V(v2,r+1);
                                                    w,C2=not(128<=C)and 59 or 188,C;elseif w<=4 then
                                                    V2(a2,N2,(G2(Y2,e2,J2)));
                                                    local C,j2=a[y2],8;
                                                    e(Y,j2,(Z(G(v2,r+j2),J2,l[C])));
                                                    local j2,j2=a[C],o(D(Y,C2),D(Y,4),(D(Y,8)));
                                                    w,J2=52,j2;
                                                else
                                                    q=0;
                                                    local C=1+0;
                                                    local o={1-C,I,nil,C,v2+0};
                                                    w,I,J2=60,o,q;
                                                end;elseif w<=8 then
                                                if w<=6 then
                                                    local C,o=I[2],V(e2,v2);
                                                    w,I,r=o<128 and 48 or 92,C,o;elseif w<=7 then
                                                    w=N2<=123 and 95 or 130;
                                                else
                                                    local C;
                                                    C,w=(r-128)*128,30;
                                                    r,J2=J2-128+(C+16384*C2),3;
                                                end;elseif w<=9 then
                                                w,v2,J2=38,y2+128*(v2-128),J2+2;elseif w<=10 then
                                                Z2=(V2*r+a2)%256;
                                                i(e2,Y2,(Z(v2,V(y2,Y2+J2),Z2)));
                                                w,r=176,Z2;
                                            else
                                                local C=J2-4294967296;
                                                w,J2=88,C;
                                            end;elseif w<=17 then
                                            if w<=14 then
                                                if w<=12 then
                                                    local C=V(y2,2+J2);
                                                    w,N2=C<128 and 86 or 29,C;elseif w<=13 then
                                                    local C,o,j2,t2=128*(C2-128),y2-128,N2*16384;
                                                    t2,w,J2=j2+o+C,161,J2+3;
                                                    C2=t2;
                                                else
                                                    local C=I[2];
                                                    w,I=125,C;
                                                end;elseif w<=15 then
                                                local C,o,j2,t2,W2=(v2-128)*128,N2-128,16384*y2;
                                                t2,W2,w=C+j2+o,3+J2,81;
                                                v2=t2;elseif w<=16 then
                                                local C,o=a[J2],4;
                                                e(Y,o,(Z(G(v2,r+o),y2,l[C])));
                                                o=a[C];
                                                w,J2=52,j(Y,C2);
                                            else
                                                local C;
                                                v2,w,C=y2+128*(v2-128),5,2+J2;
                                            end;elseif w<=20 then
                                            if w<=18 then
                                                local C=I[4];
                                                w,I,J2=52,C,N2(e2);elseif w<=19 then
                                                w=not(y2~=178)and 122 or 134;
                                            else
                                                local C,o,j,j2=128*(v2-128),y2-128,16384*N2;
                                                j2,w,J2=o+C+j,38,J2+3;
                                                v2=j2;
                                            end;elseif w<=22 then
                                            if w<=21 then
                                                local C,o,j=I[3],I[4],I[5];
                                                local j2,t2=C+o,o<=0;
                                                C,o=j2>=j,j2<=j;
                                                j=t2 and C or not t2 and o;
                                                I[3]=j2;
                                                if j then
                                                    w,C2=181,j2;
                                                else
                                                    w=100;
                                                end;
                                            else
                                                local C,o,j=J2+1,(255+r)%256,0;
                                                e(Y,0,(Z(G(v2,0+C),4294967295,l[o])));
                                                C=a[o];
                                                w,J2=52,G(Y,C2);
                                            end;elseif w<=23 then
                                            w,J2=83,1+J2;
                                        else
                                            local C,C=J2+1;
                                            do
                                            C=true;end;
                                            w=C and 5 or 122;
                                        end;elseif w<=37 then
                                        if w<=30 then
                                            if w<=27 then
                                                if w<=25 then
                                                    w=not(y2<223)and 22 or 94;elseif w<=26 then
                                                    local C=I[2];
                                                    J2[C2]=y2;
                                                    w,I=21,C;
                                                else
                                                    w=not not(6<N2)and 178 or 113;
                                                end;elseif w<=28 then
                                                w,v2,C2=182,(y2-128)*128+v2,2+C2;elseif w<=29 then
                                                local C=V(y2,J2+3);
                                                local o,j,j2,t2,W2,b2=C2-128,(v2-128)*128,(N2-128)*16384,2097152*(C%128),C%128;
                                                b2,w,J2=j+(o+((C-W2)*2097152+t2))+j2,75,J2+4;
                                                C2=b2;elseif not not(r<=0)then
                                                w,J2=52,t;
                                            else
                                                w=57;
                                            end;elseif w<=33 then
                                            if w<=31 then
                                                local C=V(y2,J2+1);
                                                if not(C<128)then
                                                    w,N2=131,C;
                                                else
                                                    w,y2=17,C;
                                                end;elseif w<=32 then
                                                w,J2=38,J2+1;
                                            else
                                                local C=1+J2;
                                                local o=V(v2,C);
                                                w,J2,C2=not(o>=128)and 23 or 200,C,o;
                                            end;elseif w<=35 then
                                            if w<=34 then
                                                local C=V(v2,r+2);
                                                w,y2=not(C<128)and 147 or 168,C;
                                            else
                                                local C,o,o=J2+1,0,(29+213*((r+227)%256))%256;
                                                i(Y,0,(Z(V(v2,C+0),o,227)));
                                                w,J2=52,V(Y,C2);
                                            end;elseif w<=36 then
                                            w,r=103,r+1;
                                        else
                                            local C,o,j,t=(J2-128)*128,C2-128,16384*v2;
                                            t,w,r=C+j+o,114,r+3;
                                            J2=t;
                                        end;elseif w<=43 then
                                        if w<=40 then
                                            if w<=38 then
                                                local C,o,j=W(v2,3),b(v2,2),195;
                                                if not(C~=0)then
                                                    w,v2,y2=162,C,o;
                                                else
                                                    w,v2,y2,N2=96,C,o,j;
                                                end;elseif w<=39 then
                                                local C=V(y2,J2+1);
                                                w,N2=not not(C>=128)and 45 or 189,C;
                                            else
                                                local C,o=(C2-1)*3,V(e2,J2);
                                                w,C2,v2=not(128<=o)and 32 or 135,C,o;
                                            end;elseif w<=41 then
                                            local C=I[1];
                                            w,I=172,C;elseif w<=42 then
                                            w,C2,J2=161,y2+128*(C2-128),J2+2;
                                        else
                                            w=not(N2>105)and 69 or 157;
                                        end;elseif w<=46 then
                                        if w<=44 then
                                            local C=I[1];
                                            w,I=139,C;elseif w<=45 then
                                            local C=V(y2,2+J2);
                                            w,V2=not(128>C)and 91 or 203,C;
                                        else
                                            w,r=156,1+r;
                                        end;elseif w<=48 then
                                        if w<=47 then
                                            w,N2,J2=61,(N2-128)*128+V2,2+J2;
                                        else
                                            w,J2=30,1;
                                        end;elseif w<=49 then
                                        w,C2,J2=75,128*(C2-128)+v2,2+J2;
                                    else
                                        w,J2,r=183,(J2-128)*128+(C2-128+16384*v2),r+3;
                                    end;elseif w<=76 then
                                    if w<=63 then
                                        if w<=56 then
                                            if w<=53 then
                                                if w<=51 then
                                                    w,C2,J2=201,(C2-128)*128+v2,2+J2;elseif w<=52 then
                                                    M[X]=J2;
                                                    w=152;
                                                else
                                                    local C=V(y2,1+r);
                                                    w,C2=not(C>=128)and 140 or 77,C;
                                                end;elseif w<=54 then
                                                local C=V(v2,J2+2);
                                                w,N2=not(128<=C)and 112 or 186,C;elseif w<=55 then
                                                local C=V(e2,2+J2);
                                                w,N2=not(C<128)and 170 or 20,C;
                                            else
                                                w=not(y2==161)and 117 or 180;
                                            end;elseif w<=59 then
                                            if w<=57 then
                                                local C,o=u(r*3),1+0;
                                                local j=1-o;
                                                local t={r+0,o,nil,j,I};
                                                w,I,r=64,t,C;elseif w<=58 then
                                                local C=V(e2,3);
                                                local o,j,t,W,b,j2=r-128,(J2-128)*128,16384*(C2-128),C%128*2097152,C%128;
                                                j2,w=2097152*(C-b),30;
                                                r,J2=j+(t+(W+o+j2)),4;
                                            else
                                                w,J2,r=156,C2+(J2-128)*128,2+r;
                                            end;elseif w<=61 then
                                            if w<=60 then
                                                local C,o,j=I[1],I[4],I[5];
                                                local t,W=C+o,o<=0;
                                                C,o=t>=j,t<=j;
                                                j=W and C or not W and o;
                                                I[1]=t;
                                                if j then
                                                    w,y2=119,t;
                                                else
                                                    w=138;
                                                end;
                                            else
                                                local C=1+N2;
                                                w,N2=96,C;
                                            end;elseif w<=62 then
                                            local C,o,j=I[4],I[3],I[2];
                                            local t,W=C+o,o<=0;
                                            C,o=t>=j,t<=j;
                                            j=W and C or not W and o;
                                            I[4]=t;
                                            if j then
                                                w,l2=169,t;
                                            else
                                                w=44;
                                            end;
                                        else
                                            w=not not(y2<=173)and 127 or 19;
                                        end;elseif w<=69 then
                                        if w<=66 then
                                            if w<=64 then
                                                local C,o,j=I[4],I[2],I[1];
                                                local t,W=C+o,o<=0;
                                                C,o=t>=j,t<=j;
                                                j=W and C or not W and o;
                                                I[4]=t;
                                                if j then
                                                    w,C2=40,t;
                                                else
                                                    w=111;
                                                end;elseif w<=65 then
                                                w=not(y2==k(r,1+N2%C2,2+N2%C2))and 87 or 93;
                                            else
                                                w=not not(2147483648>J2)and 88 or 11;
                                            end;elseif w<=67 then
                                            local C=I[2];
                                            w,I=174,C;elseif w<=68 then
                                            w,r=114,r+1;
                                        else
                                            local C,o,j=1+J2,(r+177)%256,0;
                                            e(Y,0,(Z(2981212593,G(y2,0+C),l[o])));
                                            C=a[o];
                                            w,J2=52,D(Y,v2);
                                        end;elseif w<=72 then
                                        if w<=70 then
                                            local C,o,j=I[5],I[4],I[3];
                                            local t,W=C+o,o<=0;
                                            o,C=t>=j,t<=j;
                                            j=W and o or not W and C;
                                            I[5]=t;
                                            if j then
                                                w,N2=146,t;
                                            else
                                                w=26;
                                            end;elseif w<=71 then
                                            local C,o,j=I[2],I[4],I[3];
                                            local t,W=C+o,o<=0;
                                            C,o=t>=j,t<=j;
                                            j=W and C or not W and o;
                                            I[2]=t;
                                            if j then
                                                w,l2=155,t;
                                            else
                                                w=41;
                                            end;
                                        else
                                            w,r=183,1+r;
                                        end;elseif w<=74 then
                                        if w<=73 then
                                            local C=V(v2,2+J2);
                                            w,N2=not(C>=128)and 13 or 136,C;
                                        else
                                            e(Y,N2,(Z(J2,G(v2,r+N2),l[y2])));
                                            local C,C,o=a[y2],G(Y,C2),G(Y,4);
                                            if not(0==o)then
                                                w,r,J2=66,C,o;
                                            else
                                                w,J2=52,C;
                                            end;
                                        end;elseif w<=75 then
                                        local C=V(y2,J2);
                                        w,v2=not(128>C)and 204 or 202,C;
                                    else
                                        w=not not(y2<=147)and 163 or 56;
                                    end;elseif w<=89 then
                                    if w<=82 then
                                        if w<=79 then
                                            if w<=77 then
                                                local C=V(y2,2+r);
                                                w,v2=C<128 and 37 or 190,C;elseif w<=78 then
                                                local C=V(v2,r+1);
                                                w,C2=not not(C>=128)and 34 or 105,C;
                                            else
                                                local C=V(e2,2+J2);
                                                w,a2=not(C<128)and 129 or 184,C;
                                            end;elseif w<=80 then
                                            w,J2=75,J2+1;elseif w<=81 then
                                            local C,o=u(C2),1+0;
                                            local j={nil,I,1-o,o,C2+0};
                                            w,I,J2=21,j,C;
                                        else
                                            e2(Y2,V2,(l2(J2,G2,a2)));
                                            local C=1;
                                            i(Y,C,(Z(J2,(N2+a2*C2)%256,(V(y2,C+r)))));
                                            w,J2=52,n(Y,v2);
                                        end;elseif w<=85 then
                                        if w<=83 then
                                            local C,o=213,29;
                                            D2=(157+r)%256;
                                            local j,t,W=c(C2),2644352413,C2-C2%4;
                                            local b,n=W-1,4+0;
                                            local j2={I,0-n,b+0,n,nil};
                                            w,I,r,y2,N2,V2,a2,e2,Y2,G2=71,j2,D2,157,T,C,o,j,t,W;elseif w<=84 then
                                            local C,o,j=I[1],I[3],I[4];
                                            local t,W=C+o,o<=0;
                                            o,C=t>=j,t<=j;
                                            j=W and o or not W and C;
                                            I[1]=t;
                                            if j then
                                                w,l2=159,t;
                                            else
                                                w=67;
                                            end;
                                        else
                                            w=N2>=101 and 175 or 205;
                                        end;elseif w<=87 then
                                        if w<=86 then
                                            local C,o,j,t=128*(C2-128),v2-128,16384*N2;
                                            t,w,J2=j+o+C,75,J2+3;
                                            C2=t;
                                        else
                                            local C,o,j=I[2],I[3],I[4];
                                            local t,W=C+o,o<=0;
                                            o,C=t>=j,t<=j;
                                            j=W and o or not W and C;
                                            I[2]=t;
                                            if j then
                                                w,N2=65,t;
                                            else
                                                w=193;
                                            end;
                                        end;elseif w<=88 then
                                        w,J2=52,r+4294967296*J2;
                                    else
                                        local C=V(y2,J2+3);
                                        local o,j,t,W,b=v2-128,128*(N2-128),(V2-128)*16384,2097152*(C%128),C%128;
                                        local n,j2,t2,W2=2097152*(C-b),W+(o+j);
                                        t2,W2,w=j2+(t+n),J2+4,5;
                                        v2=t2;
                                    end;elseif w<=95 then
                                    if w<=92 then
                                        if w<=90 then
                                            local C=J2+1;
                                            local o,j,j=V(y2,C),C+1,J2+2;
                                            C=V(y2,j);
                                            w,r,J2,C2=not(C<128)and 191 or 80,o,j,C;elseif w<=91 then
                                            local C=V(y2,J2+3);
                                            local o,j,t,W,b=C2-128,(N2-128)*128,16384*(V2-128),2097152*(C%128),C%128;
                                            local n,j2,t2=2097152*(C-b),t+j+W;
                                            t2,w,J2=o+(n+j2),165,4+J2;
                                            C2=t2;
                                        else
                                            local C=V(e2,1);
                                            w,J2=not(C>=128)and 149 or 0,C;
                                        end;elseif w<=93 then
                                        q=1+J2;
                                        w,J2=87,q;elseif w<=94 then
                                        local C=J2+1;
                                        local o=V(v2,C);
                                        w,r,J2=not(128<=o)and 36 or 78,C,o;
                                    else
                                        local C,o,o=1+J2,0,(29+(r+75)%256*213)%256;
                                        i(Y,0,(Z(75,V(y2,C+0),o)));
                                        C=-V(Y,v2);
                                        w,J2=52,C;
                                    end;elseif w<=98 then
                                    if w<=96 then
                                        r[1+C2]=N2;
                                        r[C2+3]=v2;
                                        r[C2+2]=y2;
                                        w=64;elseif w<=97 then
                                        w,J2=161,J2+1;
                                    else
                                        local C,o,j,t=(y2-128)*128,N2-128,16384*v2;
                                        t,w,C2=j+C+o,182,C2+3;
                                        v2=t;
                                    end;elseif w<=100 then
                                    if w<=99 then
                                        local C=G(y2,N2+r);
                                        e(Y,N2,(Z(l[C2],J2,C)));
                                        local C,C=a[C2],z(D(Y,v2),(D(Y,4)));
                                        w,J2=52,C;
                                    else
                                        local C=I[2];
                                        w,I=52,C;
                                    end;elseif w<=101 then
                                    local C=V(v2,J2+1);
                                    w,y2=not(128>C)and 73 or 42,C;
                                else
                                    local C,D,o,j=1+J2,(229+r)%256,3857049061,0;
                                    e(Y,j,(Z(G(y2,j+C),o,l[D])));
                                    local t=a[D];
                                    j=4;
                                    w,r,J2,C2,N2=99,C,o,t,j;
                                end;elseif w<=153 then
                                if w<=127 then
                                    if w<=114 then
                                        if w<=108 then
                                            if w<=105 then
                                                if w<=103 then
                                                    local C,D,D=V(v2,r),1+r,c(J2);
                                                    B(D,0,C);
                                                    w,J2=52,D;elseif w<=104 then
                                                    local C,D,o,j,t=128*(v2-128),N2-128,16384*y2;
                                                    j,t,w=o+(C+D),J2+3,5;
                                                    v2=j;
                                                else
                                                    w,J2,r=103,C2+128*(J2-128),2+r;
                                                end;elseif w<=106 then
                                                w=not(131==y2)and 35 or 33;elseif w<=107 then
                                                local C=V(y2,3+J2);
                                                local D,o,j,t,W=C2-128,128*(v2-128),16384*(N2-128),C%128*2097152,C%128;
                                                local b,n,z=(C-W)*2097152,D+o;
                                                z,w,J2=t+(n+(b+j)),201,4+J2;
                                                C2=z;
                                            else
                                                w=not(101>=N2)and 137 or 27;
                                            end;elseif w<=111 then
                                            if w<=109 then
                                                e2(Y2,V2,(l2(a2,J2,G2)));
                                                local C=1;
                                                i(Y,C,(Z(J2,(a2*y2+N2)%256,(V(v2,C+r)))));
                                                w,J2=52,h(Y,C2);elseif w<=110 then
                                                local C=V(e2,1+J2);
                                                w,V2=not not(128<=C)and 79 or 47,C;
                                            else
                                                local C=I[5];
                                                w,I,J2=52,C,r;
                                            end;elseif w<=112 then
                                            local C,D,o,j=(C2-128)*128,y2-128,16384*N2;
                                            j,w,J2=D+(C+o),83,3+J2;
                                            C2=j;elseif w<=113 then
                                            w=not(N2==6)and 115 or 102;
                                        else
                                            w,J2=52,F(y2,r,J2);
                                        end;elseif w<=120 then
                                        if w<=117 then
                                            if w<=115 then
                                                local C=1+J2;
                                                local D=V(y2,C);
                                                w,J2,C2=128>D and 194 or 39,C,D;elseif w<=116 then
                                                local C=V(y2,3+J2);
                                                local D,o,j,t,W=v2-128,128*(N2-128),(V2-128)*16384,C%128*2097152,C%128;
                                                local b,n,z,B=(C-W)*2097152,j+(D+o);
                                                z,B,w=t+(n+b),4+J2,81;
                                                v2=z;
                                            else
                                                local C,D,o=J2+1,213,29;
                                                local j,t=0,(o+(95+r)%256*D)%256;
                                                w,r,J2,y2,N2,V2,a2,e2,Y2,G2,l2=109,C,95,D,o,j,t,i,Y,V(v2,j+C),Z;
                                            end;elseif w<=118 then
                                            w,C2=182,1+C2;elseif w<=119 then
                                            local C,D,o=k(r,y2%C2+1,y2%C2+2),1+y2,1+0;
                                            local j={I,D-o,o,v2+0,nil};
                                            w,I,y2=87,j,C;
                                        else
                                            local C=1+J2;
                                            local D=V(y2,C);
                                            w,r,J2=not(D<128)and 121 or 72,C,D;
                                        end;elseif w<=123 then
                                        if w<=121 then
                                            local C=V(y2,1+r);
                                            w,C2=not(C<128)and 123 or 173,C;elseif w<=122 then
                                            local C,D,o,j=J2+1,(8+r)%256,134744072,0;
                                            local t=G(v2,C+j);
                                            e(Y,j,(Z(l[D],t,o)));
                                            t=a[D];
                                            j=4;
                                            w,r,J2,y2,N2=74,C,o,t,j;
                                        else
                                            local C=V(y2,r+2);
                                            w,v2=not(C<128)and 198 or 50,C;
                                        end;elseif w<=125 then
                                        if w<=124 then
                                            local C,D,o,j=128*(J2-128),C2-128,16384*y2;
                                            j,w,r=D+C+o,156,3+r;
                                            J2=j;
                                        else
                                            local C,D=C2-1,1+0;
                                            local o={D,G2-D,I,C+0,nil};
                                            w,I=1,o;
                                        end;elseif w<=126 then
                                        w=140>=y2 and 106 or 76;
                                    else
                                        local C,D,o,j=1+J2,(198+r)%256,3334915782,0;
                                        local t=G(v2,j+C);
                                        e(Y,j,(Z(l[D],t,o)));
                                        t=a[D];
                                        j=4;
                                        w,r,J2,y2,N2,V2,a2,e2,Y2,G2=4,C,o,t,j,e,Y,G(v2,j+C),l[t],Z;
                                    end;elseif w<=140 then
                                    if w<=133 then
                                        if w<=130 then
                                            if w<=128 then
                                                local C,D,o=J2+1,(219+r)%256,0;
                                                e(Y,0,(Z(G(y2,C+0),3688618971,l[D])));
                                                C=a[D];
                                                w,J2=52,x(Y,v2);elseif w<=129 then
                                                local C=V(e2,3+J2);
                                                local D,o,j,t,W=N2-128,128*(V2-128),(a2-128)*16384,2097152*(C%128),C%128;
                                                local b,k,n=(C-W)*2097152,t+o;
                                                n,w,J2=k+(j+(D+b)),61,J2+4;
                                                N2=n;
                                            else
                                                w=N2>128 and 177 or 128;
                                            end;elseif w<=131 then
                                            local C=V(y2,2+J2);
                                            if not(128>C)then
                                                w,V2=89,C;
                                            else
                                                w,y2=104,C;
                                            end;elseif w<=132 then
                                            w=not(180>=y2)and 151 or 63;
                                        else
                                            w,J2=61,J2+1;
                                        end;elseif w<=136 then
                                        if w<=134 then
                                            local C,D,o,j=1+J2,(101+r)%256,1701143909,0;
                                            local t=G(v2,j+C);
                                            e(Y,j,(Z(l[D],t,o)));
                                            w,r,J2,y2=16,C,D,o;elseif w<=135 then
                                            local C=V(e2,J2+1);
                                            w,y2=not(C<128)and 55 or 9,C;
                                        else
                                            local C=V(v2,3+J2);
                                            local D,o,j,t,W=C2-128,128*(y2-128),16384*(N2-128),C%128*2097152,C%128;
                                            local b,k,n=(C-W)*2097152,j+t;
                                            n,w,J2=k+(b+D+o),161,4+J2;
                                            C2=n;
                                        end;elseif w<=138 then
                                        if w<=137 then
                                            w=not(N2<=120)and 7 or 43;
                                        else
                                            local C=I[2];
                                            w,I=52,C;
                                        end;elseif w<=139 then
                                        local C,D=C2-1,1+0;
                                        local o=G2-D;
                                        local j={C+0,I,D,nil,o};
                                        w,I=160,j;
                                    else
                                        w,J2,r=114,C2+(J2-128)*128,r+2;
                                    end;elseif w<=146 then
                                    if w<=143 then
                                        if w<=141 then
                                            e(e2,l2,(Z(G(v2,l2+J2),l[r],Y2)));
                                            o2=a[r];
                                            w,r=154,o2;elseif w<=142 then
                                            local C=J2+1;
                                            local D=V(y2,C);
                                            w,J2,C2=not(D>=128)and 171 or 150,C,D;
                                        else
                                            local C=V(v2,C2+1);
                                            if not not(128<=C)then
                                                w,N2=145,C;
                                            else
                                                w,v2=28,C;
                                            end;
                                        end;elseif w<=144 then
                                        local C=M[0][X];
                                        local D,o,j=_[C],N,0;
                                        local t=o[7];
                                        local W,b=V(t,D),D+1;
                                        if not not(W>130)then
                                            w,r,J2,C2,v2,y2=199,C,D,j,t,W;
                                        else
                                            w,r,J2,C2,v2,y2,N2=108,C,D,o,j,t,W;
                                        end;elseif w<=145 then
                                        local C=V(v2,C2+2);
                                        if not(C>=128)then
                                            w,v2=98,C;
                                        else
                                            w,V2=148,C;
                                        end;
                                    else
                                        y2[N2]=Z(r,N2*C2);
                                        w=70;
                                    end;elseif w<=149 then
                                    if w<=147 then
                                        local C=V(v2,3+r);
                                        local D,o,j,t,W,b=J2-128,(C2-128)*128,(y2-128)*16384,C%128*2097152,C%128;
                                        b,w,r=(C-W)*2097152+t+o+(D+j),103,r+4;
                                        J2=b;elseif w<=148 then
                                        local C=V(v2,3+C2);
                                        local D,o,j,t,W=y2-128,(N2-128)*128,16384*(V2-128),C%128*2097152,C%128;
                                        local b,k,n=(C-W)*2097152,t+(o+j);
                                        n,w,C2=k+(D+b),182,4+C2;
                                        v2=n;
                                    else
                                        w,r,J2=30,(r-128)*128+J2,2;
                                    end;elseif w<=151 then
                                    if w<=150 then
                                        local C=V(y2,1+J2);
                                        w,v2=128>C and 51 or 2,C;
                                    else
                                        w=y2<=202 and 192 or 25;
                                    end;elseif w<=152 then
                                    return J2;
                                else
                                    D2=(a2+V2*r)%256;
                                    i(e2,C2,(Z(y2,V(v2,J2+C2),D2)));
                                    w,r=167,D2;
                                end;elseif w<=179 then
                                if w<=166 then
                                    if w<=159 then
                                        if w<=156 then
                                            if w<=154 then
                                                local C,D,o=I[5],I[1],I[4];
                                                local j,t=C+D,D<=0;
                                                C,D=j>=o,j<=o;
                                                o=t and C or not t and D;
                                                I[5]=j;
                                                if o then
                                                    w,l2=141,j;
                                                else
                                                    w=14;
                                                end;elseif w<=155 then
                                                local C=G(v2,J2+l2);
                                                e(e2,l2,(Z(Y2,l[r],C)));
                                                D2=a[r];
                                                w,r=71,D2;
                                            else
                                                local C=c(J2);
                                                R(C,0,v2,r,J2);
                                                local D=r+J2;
                                                w,J2=52,C;
                                            end;elseif w<=157 then
                                            w=not not(N2>119)and 90 or 142;elseif w<=158 then
                                            local C,D,o=I[3],N2(e2),C2+J2;
                                            local j=V(v2,o);
                                            if not(128<=j)then
                                                w,I,r,J2,C2,v2=118,C,D,p,o,j;
                                            else
                                                w,I,r,J2,C2,y2=143,C,D,p,o,j;
                                            end;
                                        else
                                            local C=G(y2,l2+J2);
                                            e(e2,l2,(Z(l[r],C,Y2)));
                                            Z2=a[r];
                                            w,r=84,Z2;
                                        end;elseif w<=162 then
                                        if w<=160 then
                                            local C,D,o=I[5],I[3],I[1];
                                            local j,t=C+D,D<=0;
                                            C,D=j>=o,j<=o;
                                            o=t and C or not t and D;
                                            I[5]=j;
                                            if o then
                                                w,C2=185,j;
                                            else
                                                w=6;
                                            end;elseif w<=161 then
                                            local C,D=213,29;
                                            o2=(157+r)%256;
                                            local o,j,t=c(C2),2644352413,C2-C2%4;
                                            local W,b=t-1,4+0;
                                            local k=0-b;
                                            local n={b,I,nil,W+0,k};
                                            w,I,r,y2,N2,V2,a2,e2,Y2,G2=154,n,o2,157,T,C,D,o,j,t;
                                        else
                                            local C=V(e2,J2);
                                            w,N2=not(128<=C)and 133 or 110,C;
                                        end;elseif w<=164 then
                                        if w<=163 then
                                            local C=J2+1;
                                            local D=V(v2,C);
                                            w,J2,C2=not(128>D)and 101 or 97,C,D;
                                        else
                                            local C,D,o,j=(C2-128)*128,v2-128,16384*N2;
                                            j,w,J2=o+C+D,201,J2+3;
                                            C2=j;
                                        end;elseif w<=165 then
                                        local C,D=213,29;
                                        i2=(146+r)%256;
                                        local o,j,t=c(C2),2459079314,C2-C2%4;
                                        local W,b=t-1,4+0;
                                        local k=0-b;
                                        local n={I,W+0,b,k,nil};
                                        w,I,r,N2,V2,a2,e2,Y2,G2=62,n,i2,146,C,D,o,j,t;
                                    else
                                        w,C2,J2=83,y2+(C2-128)*128,J2+2;
                                    end;elseif w<=172 then
                                    if w<=169 then
                                        if w<=167 then
                                            local C,D,o=I[3],I[2],I[1];
                                            local j,t=C+D,D<=0;
                                            D,C=j>=o,j<=o;
                                            o=t and D or not t and C;
                                            I[3]=j;
                                            if o then
                                                w,C2=153,j;
                                            else
                                                w=18;
                                            end;elseif w<=168 then
                                            w,J2,r=103,128*(J2-128)+(C2-128+y2*16384),r+3;
                                        else
                                            local C=G(y2,J2+l2);
                                            e(e2,l2,(Z(l[r],C,Y2)));
                                            i2=a[r];
                                            w,r=62,i2;
                                        end;elseif w<=170 then
                                        local C=V(e2,3+J2);
                                        local a,e,G,l,D,o=v2-128,(y2-128)*128,16384*(N2-128),C%128*2097152,C%128;
                                        o,w,J2=2097152*(C-D)+(l+a)+(G+e),38,4+J2;
                                        v2=o;elseif w<=171 then
                                        w,J2=201,J2+1;
                                    else
                                        local C,a=C2-1,1+0;
                                        local e=G2-a;
                                        local G={C+0,a,e,I,nil};
                                        w,I=167,G;
                                    end;elseif w<=175 then
                                    if w<=173 then
                                        w,J2,r=183,C2+(J2-128)*128,2+r;elseif w<=174 then
                                        local C,a=C2-1,1+0;
                                        local e=G2-a;
                                        local G={C+0,nil,I,e,a};
                                        w,I=176,G;
                                    else
                                        local C,a,e=1+J2,213,29;
                                        local G,l=0,((r+122)%256*a+e)%256;
                                        w,r,J2,C2,N2,V2,a2,e2,Y2,G2,l2=82,C,122,a,e,G,l,i,Y,V(y2,G+C),Z;
                                    end;elseif w<=177 then
                                    if w<=176 then
                                        local C,a,e=I[4],I[5],I[1];
                                        local G,l=C+a,a<=0;
                                        a,C=G>=e,G<=e;
                                        e=l and a or not l and C;
                                        I[4]=G;
                                        if e then
                                            w,Y2=10,G;
                                        else
                                            w=187;
                                        end;
                                    else
                                        local C=O(J,C2,r,129);
                                        w,J2=52,C;
                                    end;elseif w<=178 then
                                    w=N2<=61 and 120 or 85;
                                else
                                    o2=(a2+r*V2)%256;
                                    i(e2,Y2,(Z(y2,o2,(V(v2,Y2+J2)))));
                                    w,r=1,o2;
                                end;elseif w<=192 then
                                if w<=185 then
                                    if w<=182 then
                                        if w<=180 then
                                            local C,a,a=J2+1,0,(29+213*((137+r)%256))%256;
                                            i(Y,0,(Z(a,V(v2,C+0),137)));
                                            C=not(46==V(Y,C2));
                                            w,J2=52,C;elseif w<=181 then
                                            local C,a=u(v2),1+0;
                                            local e=1-a;
                                            local Y={nil,I,v2+0,a,e};
                                            w,I,y2=70,Y,C;
                                        else
                                            local C=J2(r,v2,C2);
                                            w,J2=52,C;
                                        end;elseif w<=183 then
                                        local C=u(J2,V(y2,r),r+1);
                                        w,J2=52,C;elseif w<=184 then
                                        local C,a,e,Y=(N2-128)*128,V2-128,16384*a2;
                                        Y,w,J2=a+e+C,61,J2+3;
                                        N2=Y;
                                    else
                                        i2=(a2+V2*r)%256;
                                        i(e2,C2,(Z(i2,N2,(V(y2,J2+C2)))));
                                        w,r=160,i2;
                                    end;elseif w<=188 then
                                    if w<=186 then
                                        local C=V(v2,J2+3);
                                        local a,e,Y,G,l=C2-128,(y2-128)*128,16384*(N2-128),C%128*2097152,C-C%128;
                                        local C,Z,D=2097152*l+Y,e+G;
                                        D,w,J2=a+(C+Z),83,J2+4;
                                        C2=D;elseif w<=187 then
                                        local C,a,e=I[3],N2(e2),C2+J2;
                                        local Y=V(y2,e);
                                        w,I,r,J2,v2=not not(Y>=128)and 31 or 24,C,a,e,Y;
                                    else
                                        local C=V(v2,r+2);
                                        w,y2=not(128>C)and 195 or 124,C;
                                    end;elseif w<=190 then
                                    if w<=189 then
                                        w,C2,J2=165,N2+128*(C2-128),2+J2;
                                    else
                                        local C=V(y2,3+r);
                                        local a,e,Y,G,l=J2-128,128*(C2-128),16384*(v2-128),C%128*2097152,C%128;
                                        local Z,D,o=2097152*(C-l),a+Y+e;
                                        o,w,r=D+(Z+G),114,4+r;
                                        J2=o;
                                    end;elseif w<=191 then
                                    local C=V(y2,1+J2);
                                    w,v2=not(128<=C)and 49 or 12,C;
                                else
                                    local C=1+J2;
                                    local a=V(v2,C);
                                    w,r,J2=not(a<128)and 3 or 46,C,a;
                                end;elseif w<=198 then
                                if w<=195 then
                                    if w<=193 then
                                        local C=I[1];
                                        w,I=60,C;elseif w<=194 then
                                        w,J2=165,1+J2;
                                    else
                                        local C=V(v2,3+r);
                                        local a,e,Y,G,l=J2-128,128*(C2-128),16384*(y2-128),C%128*2097152,C%128;
                                        local Z,D,o=2097152*(C-l),a+e+G;
                                        o,w,r=D+(Y+Z),156,4+r;
                                        J2=o;
                                    end;elseif w<=196 then
                                    local C;
                                    v2,w,C=128*(v2-128)+y2,81,J2+2;elseif w<=197 then
                                    local C=V(y2,2+J2);
                                    if C<128 then
                                        w,y2=15,C;
                                    else
                                        w,V2=116,C;
                                    end;
                                else
                                    local C=V(y2,3+r);
                                    local a,e,Y,G,l=J2-128,128*(C2-128),16384*(v2-128),2097152*(C%128),C%128;
                                    local Z,D=2097152*(C-l);
                                    D,w,r=G+(a+e+Z+Y),183,4+r;
                                    J2=D;
                                end;elseif w<=201 then
                                if w<=199 then
                                    w=y2<=161 and 126 or 132;elseif w<=200 then
                                    local C=V(v2,J2+1);
                                    w,y2=not not(C>=128)and 54 or 166,C;
                                else
                                    local C,a=213,29;
                                    Z2=(r+157)%256;
                                    local e,Y,G=c(C2),2644352413,C2-C2%4;
                                    local l,Z=G-1,4+0;
                                    local D={0-Z,I,Z,l+0,nil};
                                    w,I,r,v2,N2,V2,a2,e2,Y2,G2=84,D,Z2,157,T,C,a,e,Y,G;
                                end;elseif w<=203 then
                                if w<=202 then
                                    local C,C=1+J2;
                                    do
                                    C=true;end;
                                    w=C and 81 or 46;
                                else
                                    local C,a,e,Y=128*(C2-128),N2-128,V2*16384;
                                    Y,w,J2=a+(e+C),165,3+J2;
                                    C2=Y;
                                end;elseif w<=204 then
                                local C=V(y2,J2+1);
                                if not(C>=128)then
                                    w,y2=196,C;
                                else
                                    w,N2=197,C;
                                end;
                            else
                                local C=1+J2;
                                local a=V(y2,C);
                                w,r,J2=128>a and 68 or 53,C,a;
                            end;
                        end;
                    end};
                    N[5]=y;
                    S,H=14,y;
                end;elseif S<=12 then
                S,H,A,U,m,s=J:m8(s,N,E,H,S,A,U,d,m);
            else
                S,g,H,E=J:o8(S,L,A,f,U,E,d,H,g,m);
            end;elseif S<=26 then
            if S<=21 then
                S,g,K,A,m,s,d,E,L=J:c8(Q,K,m,s,f,L,H,S,g,U,A,E,d);elseif S<=23 then
                S,K,s=J:i8(U,m,H,s,K,f,A,S,d);
            else
                S,A,U,s,Q=J:Z8(S,g,U,A,d,Q,H,s,m);
            end;elseif S<=30 then
            S,g,H,m=J:S8(E,d,g,S,H,s,m);elseif S<=32 then
            S,P,K,H,U=J:v8(m,H,d,P,U,K,S);elseif S<=33 then
            S,m=J:r8(A,f);elseif S<=34 then
            S,f,A,U=J:F8(P,K);
        else
            v=g[4];
            N=P;
            S,g,K=N[6]and 11 or 21,v,5;
        end;
    end;
end,[53]=UDim.new,D8=function(J,C)
    return J[62](C,1,C.n);
end,[121]=coroutine.create,[1]=function(J,C,v,y,N,V,a,e,e,e,e,Y,G,l,l)
    local l,Z,D,o,i,j,t,W,b,u,k,n,T,c,z,B,h=J[10],J[34],J[29],J[88],J[76],J[62],J[25],J[33],J[12],J[95],J[101],J[82],J[92],J[97],J[36],J[43],J.O6;
    return function(F,x,x)
        local x,R,p,O,S,g,_,P,K,H,f,A,U,m,s,d,E=l,Z,D,o,i,j,t,W,b,u,k,n,T,c,z,B,h;
        return function(...)
            local l,Z,D=2774386616;
            local o,i,j=353127405;
            local t,W=3556594701;
            local b,u,k=3085636963;
            local n,T=2501307406;
            local c,z,B=x(),a==248,R(N);
            local N,h,x,L;
            if z then
                h,x,L=V,C,a;
                while true do
                    local Q=e[h];
                    if Q>=46 then
                        if Q>=69 then
                            if Q>=81 then
                                if Q>=87 then
                                    if Q>=90 then
                                        if Q<91 then
                                            B[Y[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[Y[h]]=B[x];
                                            x=x-1;
                                        else
                                            if Q~=92 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]+D;
                                            else
                                                D=x-1;
                                                N=B[D];
                                                B[D]=B[x];
                                                B[x]=N;
                                            end;
                                        end;
                                    else
                                        if Q>=88 then
                                            if Q~=89 then
                                                D,N,W=B[x],B[x-1],B[x-2];
                                                x-=3;
                                                W[N]=D;
                                            else
                                                D,N=p(Y[h],(O(p(86,h,e[h]),127))),B[x];
                                                x-=1;
                                                W=x-D;
                                                Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                                _(Z,1,N,W,B);
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]==D;
                                        end;
                                    end;
                                else
                                    if Q>=84 then
                                        if Q<85 then
                                            D,N=p(Y[h],113),B[x];
                                            x-=1;
                                            W=x-D;
                                            B[W]=S(B[W](g(B,W+1,x)));
                                            x=W;
                                        else
                                            if Q==86 then
                                                if not B[x]then
                                                    x-=1;
                                                    h=p(Y[h],(O(p(L,e[h]),127)));
                                                else
                                                end;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]..D;
                                            end;
                                        end;
                                    else
                                        if Q<82 then
                                            D,N,W=Y[h]+1,Y[h+1],Y[h+2];
                                            for q=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                Y[D]=p(Y[D],(O(K(N,0),127)));
                                                e[D]=p(e[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            e[h]=48;
                                            h=h+2;
                                        else
                                            if Q==83 then
                                                D,N,W=Y[h]+1,p(Y[h+1],(O(p(o,(O(K(o,29),7))),536870911))),Y[h+2];
                                                for q=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    Y[D]=p(Y[D],(O(K(N,0),127)));
                                                    e[D]=p(e[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                e[h]=48;
                                                h=h+2;
                                            else
                                                D,N,W=Y[h]+1,p(Y[h+1],(O(p(l,(O(K(l,29),7))),536870911))),Y[h+2];
                                                for q=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    Y[D]=p(Y[D],(O(K(N,0),127)));
                                                    e[D]=p(e[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                e[h]=48;
                                                h=h+2;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Q<75 then
                                    if Q>=72 then
                                        if Q>=73 then
                                            if Q~=74 then
                                                x+=1;
                                                B[x]=c[v[h]];
                                            else
                                                B[Y[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[Y[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[Y[h]]=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]~=D;
                                        end;
                                    else
                                        if Q>=70 then
                                            if Q==71 then
                                                l=B[x];
                                                x=x-1;
                                            else
                                                x+=1;
                                                B[x]=p(Y[h],(O(p(h,e[h]),127)));
                                            end;
                                        else
                                            x+=1;
                                            B[x]=t;
                                        end;
                                    end;
                                else
                                    if Q>=78 then
                                        if Q>=79 then
                                            if Q~=80 then
                                                L=B[x];
                                                x-=1;
                                                h=p(Y[h],(O(p(e[h],96),127)))+1;
                                                break;
                                            else
                                                x+=1;
                                                B[x]=B[Y[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[Y[h]];
                                            end;
                                        else
                                            b=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if Q<76 then
                                            o=B[x];
                                            x=x-1;
                                        else
                                            if Q~=77 then
                                                B[x]=not B[x];
                                            else
                                                x+=1;
                                                B[x]=F[p(Y[h],(O(e[h],127)))];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if Q>=57 then
                                if Q>=63 then
                                    if Q>=66 then
                                        if Q>=67 then
                                            if Q~=68 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]/D;
                                            else
                                                x+=1;
                                                B[x]=B[p(Y[h],(O(e[h],127)))];
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<=D;
                                        end;
                                    else
                                        if Q<64 then
                                            D=p(Y[h],6);
                                            N=x-D+1;
                                            _(B,N,x,C+1,B);
                                            x=C+D;
                                        else
                                            if Q==65 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]>D;
                                            else
                                                x+=1;
                                                B[x]=b;
                                            end;
                                        end;
                                    end;
                                else
                                    if Q>=60 then
                                        if Q>=61 then
                                            if Q==62 then
                                                D,N,W=x-1,x-2,B[x];
                                                Z,u=B[D],B[N];
                                                B[x]=u;
                                                B[D]=W;
                                                B[N]=Z;
                                            else
                                                h=if not B[x]then p(Y[h],(O(p(e[h],78),127)))else h;
                                            end;
                                        else
                                            D={...};
                                            _(D,1,p(Y[h],(O(p(h,e[h],31),127))),1,B);
                                        end;
                                    else
                                        if Q<58 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]%D;
                                        else
                                            if Q==59 then
                                                x+=1;
                                                B[x]=B[Y[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[Y[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[Y[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[Y[h]];
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]-D;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Q<51 then
                                    if Q<48 then
                                        if Q==47 then
                                            x+=1;
                                            B[x]=e;
                                        else
                                            if not B[x]then
                                                h=p(Y[h],(O(p(85,L),127)));
                                            else
                                                x=x-1;
                                            end;
                                        end;
                                    else
                                        if Q>=49 then
                                            if Q~=50 then
                                                if B[x]then
                                                    x-=1;
                                                    h=p(Y[h],(O(p(e[h],L,110),127)));
                                                else
                                                end;
                                            else
                                                D=p(Y[h],(O(p(l,(O(K(l,29),7))),536870911)));
                                                local q,w,I=K(D,8),O(D,255),y[4];
                                                local M=p(I[q],338268471);
                                                I[q]=M;
                                                q,I=y[7],M+1;
                                                M=H(q,I);
                                                local X,r;
                                                if M<128 then
                                                    X,r=M,I+1;
                                                else
                                                    local J2=H(q,I+1);
                                                    if J2<128 then
                                                        X,r=(M-128)*128+J2,I+2;
                                                    else
                                                        local C2=H(q,I+2);
                                                        if C2<128 then
                                                            X,r=(M-128)*128+(J2-128)+C2*16384,I+3;
                                                        else
                                                            local v2=H(q,I+3);
                                                            X,r=M-128+(J2-128)*128+(C2-128)*16384+v2%128*2097152+(v2-v2%128)*2097152,I+4;
                                                        end;
                                                    end;
                                                end;
                                                M,I=w*16843009,r+X;
                                                local J2=I-X%4;
                                                for X=r,J2-1,4 do
                                                    f(q,X,(p(A(q,X),M)));
                                                end;
                                                for M=J2,I-1,1 do
                                                    U(q,M,(p(H(q,M),w)));
                                                end;
                                                Y[h]=178;
                                                e[h]=48;
                                            end;
                                        else
                                        end;
                                    end;
                                else
                                    if Q<54 then
                                        if Q<52 then
                                            D,N=p(Y[h],(O(p(e[h],h,L),127))),B[x];
                                            x-=1;
                                            W,Z=x-D,B[x];
                                            u=Z.n;
                                            j=D-1+u;
                                            Z.n=j;
                                            _(Z,1,u,D,Z);
                                            _(B,W+1,x-1,1,Z);
                                            T,x=S(B[W](g(Z,1,Z.n))),W+N-1;
                                            _(T,1,N,W,B);
                                        else
                                            if Q~=53 then
                                                x+=1;
                                                B[x]={};
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]<D;
                                            end;
                                        end;
                                    else
                                        if Q<55 then
                                            x+=1;
                                            B[x]=v[h];
                                        else
                                            if Q==56 then
                                                D,N=Y[h],p(l,O(K(l,14),262143),(O(K(l,28),15)));
                                                W=D<2097152 and 7 or 14;
                                                Z,u=K(D,W),O(D,P(1,W)-1);
                                                e[h]=p(Z,111,(O(K(N,7),127)));
                                                Y[h]=p(u,93,(O(N,127)));
                                                h=h-1;
                                            else
                                                D=B[x-Y[h]];
                                                x+=1;
                                                B[x]=D;
                                                h+=1;
                                                D=B[x-Y[h]];
                                                x+=1;
                                                B[x]=D;
                                                h+=1;
                                                D=B[x-Y[h]];
                                                x+=1;
                                                B[x]=D;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if Q>=23 then
                            if Q>=34 then
                                if Q>=40 then
                                    if Q>=43 then
                                        if Q<44 then
                                            D,N=p(Y[h],36),B[x];
                                            x-=1;
                                            W=B[x-N];
                                            _(B,x-N+1,x,D+1,W);
                                            x=x-N;
                                        else
                                            if Q~=45 then
                                                local q,w=v[h];
                                                if q then
                                                    local I=#q/3;
                                                    if I>0 then
                                                        w={};
                                                        local M,X=i,k;
                                                        for r=1,I,1 do
                                                            local I=(r-1)*3;
                                                            local J2,C2=q[I+3],q[I+2];
                                                            if J2==1 then
                                                                M=if not M then{}else M;
                                                                local v2=M[C2];
                                                                if not v2 then
                                                                    v2={[4]=C2,[5]=B};
                                                                    M[C2]=v2;
                                                                else
                                                                end;
                                                                w[r]=v2;
                                                            else
                                                                if J2==2 then
                                                                    w[r]=B[C2];
                                                                else
                                                                    if J2==3 then
                                                                        w[r]=F[C2];
                                                                    else
                                                                        if J2==0 then
                                                                            X=if not X then{}else X;
                                                                            local J2=X[C2];
                                                                            if not J2 then
                                                                                J2={[5]=B,[4]=C2,[6]=q[I+1]};
                                                                                X[C2]=J2;
                                                                            else
                                                                            end;
                                                                            w[r]=J2;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        i,k=M,X;
                                                    else
                                                    end;
                                                else
                                                end;
                                                N=B[x](w,nil,nil);
                                                m(N,c);
                                                B[x]=N;
                                                D=w;
                                            else
                                                D,N,W=B[x],B[x-1],B[x-2];
                                                x-=2;
                                                W[N]=D;
                                            end;
                                        end;
                                    else
                                        if Q>=41 then
                                            if Q~=42 then
                                                x+=1;
                                                B[x]=Y[h];
                                            else
                                                h=if B[x]then p(Y[h],(O(p(L,8),127)))else h;
                                            end;
                                        else
                                            B[Y[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[Y[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[Y[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[Y[h]]=B[x];
                                            x=x-1;
                                        end;
                                    end;
                                else
                                    if Q>=37 then
                                        if Q>=38 then
                                            if Q==39 then
                                                D=B[x];
                                                h,x=D,x-1;
                                            else
                                                D,x=B[x],C+1;
                                                B[C+1]=D;
                                            end;
                                        else
                                            D=F[p(Y[h],(O(p(L,e[h]),127)))];
                                            x+=1;
                                            B[x]=D[5][D[4]];
                                        end;
                                    else
                                        if Q>=35 then
                                            if Q==36 then
                                                B[p(Y[h],(O(p(e[h],h,8),127)))]=B[x];
                                                x=x-1;
                                            else
                                                D=B[x-p(Y[h],(O(p(L,h),127)))];
                                                x+=1;
                                                B[x]=D;
                                            end;
                                        else
                                            if B[x]then
                                                h=p(Y[h],14);
                                            else
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if Q>=28 then
                                    if Q>=31 then
                                        if Q<32 then
                                            x+=1;
                                            B[x]=Y;
                                        else
                                            if Q==33 then
                                                x+=1;
                                                B[x]=l;
                                            else
                                                B[x-p(Y[h],(O(p(e[h],L,82),127)))]=B[x];
                                                x-=1;
                                            end;
                                        end;
                                    else
                                        if Q>=29 then
                                            if Q~=30 then
                                                if i then
                                                    for q in s,i,nil do
                                                        if i then
                                                            local w=i[q];
                                                            if w then
                                                                w[5]=w;
                                                                w[6]=B[q];
                                                                w[4]=6;
                                                                i[q]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if k then
                                                    for q,w in s,k,nil do
                                                        local I=w[6];
                                                        if k then
                                                            local w=k[q];
                                                            if w then
                                                                local M=R(I);
                                                                _(B,q,q+I-1,1,M);
                                                                w[5]=M;
                                                                w[4]=1;
                                                                k[q]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                D=p(Y[h],(O(p(59,e[h],L),127)));
                                                if D==0 then
                                                    return;
                                                end;
                                                return g(B,x-D+1,x);
                                            else
                                                D=B[x];
                                                x-=1;
                                                local q,w=O(B[x],4294967295),O(D,4294967295);
                                                local I,M,X,r=O(q,65535),K(q,16),O(w,65535),K(w,16);
                                                w=O(I*X+P(O(I*r+M*X,65535),16),4294967295);
                                                I=nil;
                                                repeat
                                                    q=w%4294967296;
                                                    if q~=q then
                                                        I=0;
                                                        break;
                                                    end;
                                                    I=q-q%1;
                                                until true;
                                                B[x]=I;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]>=D;
                                        end;
                                    end;
                                else
                                    if Q<25 then
                                        if Q==24 then
                                            x+=1;
                                            B[x]=B[Y[h]];
                                            h+=1;
                                            x+=1;
                                            B[x]=B[Y[h]];
                                            h+=1;
                                            x+=1;
                                            B[x]=B[Y[h]];
                                        else
                                            h,x=if not B[x]then p(Y[h],(O(p(L,e[h]),127)))else h,x-1;
                                        end;
                                    else
                                        if Q<26 then
                                            D,N,W=x-1,x-2,B[x];
                                            Z,u=B[D],B[N];
                                            B[x]=Z;
                                            B[D]=u;
                                            B[N]=W;
                                        else
                                            if Q==27 then
                                                B[x]=#B[x];
                                            else
                                                D,N=F[p(Y[h],51)],B[x];
                                                x-=1;
                                                D[5][D[4]]=N;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if Q>=11 then
                                if Q>=17 then
                                    if Q>=20 then
                                        if Q>=21 then
                                            if Q~=22 then
                                                x+=1;
                                                B[x]=n;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]^D;
                                            end;
                                        else
                                            D=B[x];
                                            x+=1;
                                            B[x]=D;
                                        end;
                                    else
                                        if Q>=18 then
                                            if Q==19 then
                                                h,x=if B[x]then p(Y[h],(O(p(e[h],L),127)))else h,x-1;
                                            else
                                                h=p(Y[h],(O(L,127)));
                                            end;
                                        else
                                            D,N=p(Y[h],(O(p(101,h),127))),B[x];
                                            x-=1;
                                            W,Z=x-D,B[x];
                                            u=Z.n;
                                            j=D-1+u;
                                            Z.n=j;
                                            _(Z,1,u,D,Z);
                                            _(B,W+1,x-1,1,Z);
                                            B[W]=S(B[W](g(Z,1,Z.n)));
                                            x=W;
                                        end;
                                    end;
                                else
                                    if Q>=14 then
                                        if Q<15 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]*D;
                                        else
                                            if Q~=16 then
                                                D=Y[h];
                                                local q,w,I=K(D,8),O(D,255),y[4];
                                                local M=p(I[q],338268471);
                                                I[q]=M;
                                                q,I=y[7],M+1;
                                                M=H(q,I);
                                                local X,r;
                                                if M<128 then
                                                    X,r=M,I+1;
                                                else
                                                    local J2=H(q,I+1);
                                                    if J2<128 then
                                                        X,r=(M-128)*128+J2,I+2;
                                                    else
                                                        local C2=H(q,I+2);
                                                        if C2<128 then
                                                            X,r=(M-128)*128+(J2-128)+C2*16384,I+3;
                                                        else
                                                            local v2=H(q,I+3);
                                                            X,r=M-128+(J2-128)*128+(C2-128)*16384+v2%128*2097152+(v2-v2%128)*2097152,I+4;
                                                        end;
                                                    end;
                                                end;
                                                I,M=w*16843009,r+X;
                                                local J2=M-X%4;
                                                for X=r,J2-1,4 do
                                                    f(q,X,(p(A(q,X),I)));
                                                end;
                                                for I=J2,M-1,1 do
                                                    U(q,I,(p(H(q,I),w)));
                                                end;
                                                Y[h]=60;
                                                e[h]=48;
                                            else
                                                x+=1;
                                                B[x]=y;
                                            end;
                                        end;
                                    else
                                        if Q>=12 then
                                            if Q~=13 then
                                                D,N=p(l,O(K(l,14),262143),(O(K(l,28),15))),Y[h];
                                                W=N<16384 and 7 or(N<2097152 and 14 or 21);
                                                Z,u=O(N,P(1,W)-1),K(N,W);
                                                Y[h]=p(Z,62,(O(D,127)));
                                                e[h]=p(u,19,(O(K(D,7),127)));
                                                h=h-1;
                                            else
                                                x+=1;
                                                B[x]=nil;
                                            end;
                                        else
                                            D,N=B[x],B[x-1];
                                            B[x-1]=N[D];
                                            B[x]=N;
                                        end;
                                    end;
                                end;
                            else
                                if Q<5 then
                                    if Q<2 then
                                        if Q~=1 then
                                            D=x-p(Y[h],(O(p(e[h],h),127)));
                                            N=B[D];
                                            B[D]=B[x];
                                            B[x]=N;
                                        else
                                            x=x-p(Y[h],(O(p(63,L),127)));
                                        end;
                                    else
                                        if Q<3 then
                                            n=B[x];
                                            x=x-1;
                                        else
                                            if Q~=4 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]//D;
                                            else
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if Q<8 then
                                        if Q>=6 then
                                            if Q==7 then
                                                x+=1;
                                                B[x]=J[p(Y[h],(O(p(h,111),127)))];
                                            else
                                                local q,w=B[x];
                                                repeat
                                                    local I=q%4294967296;
                                                    if I~=I then
                                                        w=0;
                                                        break;
                                                    end;
                                                    w=I-I%1;
                                                until true;
                                                B[x]=w;
                                            end;
                                        else
                                            x+=1;
                                            B[x]=o;
                                        end;
                                    else
                                        if Q>=9 then
                                            if Q==10 then
                                                D,N,W=Y[h]+1,p(Y[h+1],(O(p(t,(O(K(t,29),7))),536870911))),Y[h+2];
                                                for Q=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    Y[D]=p(Y[D],(O(K(N,0),127)));
                                                    e[D]=p(e[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                e[h]=48;
                                                h=h+2;
                                            else
                                                t=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x][D];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            else
                x,h,L=C,V,a;
            end;
            if L==121 then
                while true do
                    z=Y[h];
                    if z<45 then
                        if z<22 then
                            if z<11 then
                                if z<5 then
                                    if z>=2 then
                                        local V=h;
                                        if z>=3 then
                                            if z~=4 then
                                                L=B[x];
                                                x-=1;
                                                h=p(e[V],(O(Y[V],127)))+1;
                                                break;
                                            else
                                                B[x-p(e[V],(O(p(66,V),127)))]=B[x];
                                                x-=1;
                                            end;
                                        else
                                        end;
                                    else
                                        if z~=1 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<D;
                                        else
                                            D,N=e[h],p(l,O(K(l,14),262143),(O(K(l,28),15)));
                                            W=D<2097152 and 7 or 14;
                                            Z,u=K(D,W),O(D,P(1,W)-1);
                                            Y[h]=p(Z,112,(O(K(N,7),127)));
                                            e[h]=p(u,94,(O(N,127)));
                                            h=h-1;
                                        end;
                                    end;
                                else
                                    if z>=8 then
                                        if z>=9 then
                                            if z==10 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]^D;
                                            else
                                                D,N=B[x],B[x-1];
                                                B[x-1]=N[D];
                                                B[x]=N;
                                            end;
                                        else
                                            if i then
                                                for V in s,i,nil do
                                                    if i then
                                                        local a=i[V];
                                                        if a then
                                                            a[5]=a;
                                                            a[6]=B[V];
                                                            a[4]=6;
                                                            i[V]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if k then
                                                for V,a in s,k,nil do
                                                    local Q=a[6];
                                                    if k then
                                                        local a=k[V];
                                                        if a then
                                                            local q=R(Q);
                                                            _(B,V,V+Q-1,1,q);
                                                            a[5]=q;
                                                            a[4]=1;
                                                            k[V]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            D=p(e[h],(O(p(90,h,L),127)));
                                            if D==0 then
                                                return;
                                            end;
                                            return g(B,x-D+1,x);
                                        end;
                                    else
                                        if z<6 then
                                            h=if not B[x]then p(e[h],(O(p(L,85),127)))else h;
                                        else
                                            if z==7 then
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]-D;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<16 then
                                    if z<13 then
                                        if z==12 then
                                            x+=1;
                                            B[x]=G[h];
                                        else
                                            x+=1;
                                            B[x]={};
                                        end;
                                    else
                                        if z<14 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x][D];
                                        else
                                            if z~=15 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]~=D;
                                            else
                                                local V,a=B[x];
                                                repeat
                                                    local Q=V%4294967296;
                                                    if Q~=Q then
                                                        a=0;
                                                        break;
                                                    end;
                                                    a=Q-Q%1;
                                                until true;
                                                B[x]=a;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=19 then
                                        if z>=20 then
                                            if z~=21 then
                                                x+=1;
                                                B[x]=t;
                                            else
                                                D=B[x];
                                                x-=1;
                                                local V,a=O(B[x],4294967295),O(D,4294967295);
                                                local Q,q,w,I=O(V,65535),K(V,16),O(a,65535),K(a,16);
                                                a=O(Q*w+P(O(Q*I+q*w,65535),16),4294967295);
                                                w=nil;
                                                repeat
                                                    V=a%4294967296;
                                                    if V~=V then
                                                        w=0;
                                                        break;
                                                    end;
                                                    w=V-V%1;
                                                until true;
                                                B[x]=w;
                                            end;
                                        else
                                            D=p(e[h],(O(p(L,h,Y[h]),127)));
                                            N=x-D+1;
                                            _(B,N,x,C+1,B);
                                            x=C+D;
                                        end;
                                    else
                                        if z<17 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]/D;
                                        else
                                            if z==18 then
                                                D,N=p(e[h],(O(p(Y[h],94),127))),B[x];
                                                x-=1;
                                                W,Z=x-D,B[x];
                                                u=Z.n;
                                                j=D-1+u;
                                                Z.n=j;
                                                _(Z,1,u,D,Z);
                                                _(B,W+1,x-1,1,Z);
                                                T,x=S(B[W](g(Z,1,Z.n))),W+N-1;
                                                _(T,1,N,W,B);
                                            else
                                                x+=1;
                                                B[x]=B;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=33 then
                                if z<39 then
                                    if z>=36 then
                                        if z<37 then
                                            h,x=if B[x]then p(e[h],(O(p(Y[h],51),127)))else h,x-1;
                                        else
                                            if z==38 then
                                                if B[x]then
                                                    h=p(e[h],(O(p(Y[h],27),127)));
                                                else
                                                    x=x-1;
                                                end;
                                            else
                                                x+=1;
                                                B[x]=b;
                                            end;
                                        end;
                                    else
                                        if z>=34 then
                                            if z~=35 then
                                                x+=1;
                                                B[x]=y;
                                            else
                                                x+=1;
                                                B[x]=nil;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<=D;
                                        end;
                                    end;
                                else
                                    if z<42 then
                                        if z<40 then
                                            x+=1;
                                            B[x]=l;
                                        else
                                            if z~=41 then
                                                D,N,W=e[h]+1,e[h+1],e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=2;
                                                h=h+2;
                                            else
                                                B[p(e[h],(O(p(125,Y[h],h),127)))]=B[x];
                                                x=x-1;
                                            end;
                                        end;
                                    else
                                        if z>=43 then
                                            if z~=44 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]>=D;
                                            else
                                                t=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]..D;
                                        end;
                                    end;
                                end;
                            else
                                if z<27 then
                                    if z<24 then
                                        if z~=23 then
                                            D,N,W=B[x],B[x-1],B[x-2];
                                            x-=2;
                                            W[N]=D;
                                        else
                                            h=if B[x]then p(e[h],(O(p(L,Y[h]),127)))else h;
                                        end;
                                    else
                                        if z<25 then
                                            x+=1;
                                            B[x]=e;
                                        else
                                            if z~=26 then
                                                D=F[p(e[h],(O(p(121,L,h),127)))];
                                                x+=1;
                                                B[x]=D[5][D[4]];
                                            else
                                                x+=1;
                                                B[x]=o;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<30 then
                                        if z>=28 then
                                            if z==29 then
                                                D,N,W,Z,u=B[x-4],B[x-3],B[x-2],B[x-1],B[x];
                                                local V,a=D();
                                                if V then
                                                    B[x-2]=W;
                                                    if u~=0 then
                                                        for Q=1,Z,1 do
                                                            B[u+Q-1]=a[Q];
                                                        end;
                                                    else
                                                        _(a,1,Z,x+1,B);
                                                        x+=Z;
                                                    end;
                                                    h=p(e[h],(O(p(125,Y[h]),127)));
                                                else
                                                    x=x-5;
                                                end;
                                                j,T=V,a;
                                            else
                                                x+=1;
                                                B[x]=J[p(e[h],(O(p(L,72),127)))];
                                            end;
                                        else
                                            x+=1;
                                            B[x]=F[p(e[h],(O(Y[h],127)))];
                                        end;
                                    else
                                        if z<31 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]+D;
                                        else
                                            if z==32 then
                                                x=x-p(e[h],44);
                                            else
                                                D=p(e[h],(O(p(l,(O(K(l,29),7))),536870911)));
                                                local V,a,Q=K(D,8),O(D,255),y[4];
                                                local q=p(Q[V],338268471);
                                                Q[V]=q;
                                                Q,V=y[7],q+1;
                                                q=H(Q,V);
                                                local w,I;
                                                if q<128 then
                                                    w,I=q,V+1;
                                                else
                                                    local M=H(Q,V+1);
                                                    if M<128 then
                                                        w,I=(q-128)*128+M,V+2;
                                                    else
                                                        local X=H(Q,V+2);
                                                        if X<128 then
                                                            w,I=(q-128)*128+(M-128)+X*16384,V+3;
                                                        else
                                                            local r=H(Q,V+3);
                                                            w,I=q-128+(M-128)*128+(X-128)*16384+r%128*2097152+(r-r%128)*2097152,V+4;
                                                        end;
                                                    end;
                                                end;
                                                q,V=a*16843009,I+w;
                                                local M=V-w%4;
                                                for w=I,M-1,4 do
                                                    f(Q,w,(p(A(Q,w),q)));
                                                end;
                                                for q=M,V-1,1 do
                                                    U(Q,q,(p(H(Q,q),a)));
                                                end;
                                                e[h]=211;
                                                Y[h]=2;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z<67 then
                            if z<56 then
                                if z>=50 then
                                    if z<53 then
                                        if z>=51 then
                                            if z~=52 then
                                                D=x-p(e[h],(O(h,127)));
                                                N=B[D];
                                                B[D]=B[x];
                                                B[x]=N;
                                            else
                                                n=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            B[x]=#B[x];
                                        end;
                                    else
                                        if z<54 then
                                            D=e[h];
                                            local V,a,Q=K(D,8),O(D,255),y[4];
                                            local q=p(Q[V],338268471);
                                            Q[V]=q;
                                            Q,V=y[7],q+1;
                                            q=H(Q,V);
                                            local w,I;
                                            if q<128 then
                                                w,I=q,V+1;
                                            else
                                                local M=H(Q,V+1);
                                                if M<128 then
                                                    w,I=(q-128)*128+M,V+2;
                                                else
                                                    local X=H(Q,V+2);
                                                    if X<128 then
                                                        w,I=(q-128)*128+(M-128)+X*16384,V+3;
                                                    else
                                                        local r=H(Q,V+3);
                                                        w,I=q-128+(M-128)*128+(X-128)*16384+r%128*2097152+(r-r%128)*2097152,V+4;
                                                    end;
                                                end;
                                            end;
                                            V,q=a*16843009,I+w;
                                            local M=q-w%4;
                                            for w=I,M-1,4 do
                                                f(Q,w,(p(A(Q,w),V)));
                                            end;
                                            for V=M,q-1,1 do
                                                U(Q,V,(p(H(Q,V),a)));
                                            end;
                                            e[h]=33;
                                            Y[h]=2;
                                        else
                                            if z~=55 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]==D;
                                            else
                                                local V=p(e[h],(O(Y[h],127)));
                                                if i then
                                                    local a=i[V];
                                                    if a then
                                                        a[5]=a;
                                                        a[6]=B[V];
                                                        a[4]=6;
                                                        i[V]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<47 then
                                        if z~=46 then
                                            D,N=p(e[h],(O(p(104,h),127))),B[x];
                                            x-=1;
                                            W=x-D;
                                            Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                            _(Z,1,N,W,B);
                                        else
                                            D=B[x];
                                            h,x=D,x-1;
                                        end;
                                    else
                                        if z>=48 then
                                            if z~=49 then
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(t,(O(K(t,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=2;
                                                h=h+2;
                                            else
                                                local V;
                                                local a=G[h];
                                                if a then
                                                    local Q=#a/3;
                                                    if Q>0 then
                                                        V={};
                                                        local q,w=i,k;
                                                        for I=1,Q,1 do
                                                            local Q=(I-1)*3;
                                                            local M,X=a[Q+3],a[Q+2];
                                                            if M==1 then
                                                                q=if not q then{}else q;
                                                                local r=q[X];
                                                                if not r then
                                                                    r={[4]=X,[5]=B};
                                                                    q[X]=r;
                                                                else
                                                                end;
                                                                V[I]=r;
                                                            else
                                                                if M==2 then
                                                                    V[I]=B[X];
                                                                else
                                                                    if M==3 then
                                                                        V[I]=F[X];
                                                                    else
                                                                        if M==0 then
                                                                            w=if not w then{}else w;
                                                                            local M=w[X];
                                                                            if not M then
                                                                                M={[5]=B,[4]=X,[6]=a[Q+1]};
                                                                                w[X]=M;
                                                                            else
                                                                            end;
                                                                            V[I]=M;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        i,k=q,w;
                                                    else
                                                    end;
                                                else
                                                end;
                                                N=B[x](V,nil,nil);
                                                m(N,c);
                                                B[x]=N;
                                                D=V;
                                            end;
                                        else
                                            D=B[x];
                                            x+=1;
                                            B[x]=D;
                                        end;
                                    end;
                                end;
                            else
                                if z<61 then
                                    if z<58 then
                                        if z~=57 then
                                            D,N=F[p(e[h],(O(p(112,L,Y[h]),127)))],B[x];
                                            x-=1;
                                            D[5][D[4]]=N;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]*D;
                                        end;
                                    else
                                        if z<59 then
                                            l=B[x];
                                            x=x-1;
                                        else
                                            if z==60 then
                                                h=p(e[h],7);
                                            else
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(l,(O(K(l,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=2;
                                                h=h+2;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<64 then
                                        if z<62 then
                                            x+=1;
                                            B[x]=p(e[h],(O(p(61,Y[h],h),127)));
                                        else
                                            if z~=63 then
                                                b=B[x];
                                                x=x-1;
                                            else
                                                D=B[x-p(e[h],(O(h,127)))];
                                                x+=1;
                                                B[x]=D;
                                            end;
                                        end;
                                    else
                                        if z>=65 then
                                            if z~=66 then
                                                B[x]=not B[x];
                                            else
                                                o=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            x+=1;
                                            B[x]=Y;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<78 then
                                if z>=72 then
                                    if z<75 then
                                        if z<73 then
                                            x+=1;
                                            B[x]=n;
                                        else
                                            if z==74 then
                                                x+=1;
                                                B[x]=B[p(e[h],116)];
                                            else
                                                D,N=p(e[h],(O(Y[h],127))),B[x];
                                                x-=1;
                                                W=B[x-N];
                                                _(B,x-N+1,x,D+1,W);
                                                x=x-N;
                                            end;
                                        end;
                                    else
                                        if z<76 then
                                            D=x-1;
                                            N=B[D];
                                            B[D]=B[x];
                                            B[x]=N;
                                        else
                                            if z~=77 then
                                                if not B[x]then
                                                    h=p(e[h],(O(p(94,Y[h]),127)));
                                                else
                                                    x=x-1;
                                                end;
                                            else
                                                D,N=e[h],p(l,O(K(l,14),262143),(O(K(l,28),15)));
                                                W=D<16384 and 7 or(D<2097152 and 14 or 21);
                                                Z,u=K(D,W),O(D,P(1,W)-1);
                                                Y[h]=p(Z,69,(O(K(N,7),127)));
                                                e[h]=p(u,11,(O(N,127)));
                                                h=h-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<69 then
                                        if z==68 then
                                            x+=1;
                                            B[x]=e[h];
                                        else
                                            if not B[x]then
                                                x-=1;
                                                h=p(e[h],(O(L,127)));
                                            else
                                            end;
                                        end;
                                    else
                                        if z<70 then
                                            h,x=if not B[x]then p(e[h],17)else h,x-1;
                                        else
                                            if z==71 then
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]//D;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<84 then
                                    if z<81 then
                                        if z>=79 then
                                            if z==80 then
                                                D,N,W=B[x],B[x-1],B[x-2];
                                                x-=3;
                                                W[N]=D;
                                            else
                                                D,N=p(e[h],(O(p(L,46),127))),B[x];
                                                x-=1;
                                                W=x-D;
                                                B[W]=S(B[W](g(B,W+1,x)));
                                                x=W;
                                            end;
                                        else
                                            D=p(e[h],(O(p(97,Y[h],h),127)));
                                            N={n=D};
                                            _(B,x-D+1,x,1,N);
                                            x=x-D+1;
                                            B[x]=N;
                                        end;
                                    else
                                        if z<82 then
                                            x+=1;
                                            B[x]=c[G[h]];
                                        else
                                            if z~=83 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]>D;
                                            else
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(o,(O(K(o,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=2;
                                                h=h+2;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<87 then
                                        if z<85 then
                                            D,N,W,Z,u=B[x],B[x-1],B[x-2],B[x-3],d(E);
                                            u(J,Z,W,N);
                                            W,N=nil,nil;
                                            local V;
                                            V,u=u,x-3;
                                            B[u]=V;
                                            B[u+1]=W;
                                            B[u+2]=N;
                                            B[u+3]=D;
                                            B[u+4]=p(e[h],(O(p(h,Y[h]),127)));
                                            x,Z=u+4,u;
                                        else
                                            if z==86 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]%D;
                                            else
                                                if B[x]then
                                                    x-=1;
                                                    h=p(e[h],(O(p(23,L),127)));
                                                else
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=88 then
                                            if z==89 then
                                                x=x-1;
                                            else
                                                D,x=B[x],C+1;
                                                B[C+1]=D;
                                            end;
                                        else
                                            D,N,W=x-1,x-2,B[x];
                                            Z,u=B[D],B[N];
                                            B[x]=Z;
                                            B[D]=u;
                                            B[N]=W;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            else
            end;
            if L==250 then
                while true do
                    z=Y[h];
                    if z>=42 then
                        if z<63 then
                            if z<52 then
                                if z>=47 then
                                    if z>=49 then
                                        if z>=50 then
                                            if z~=51 then
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            else
                                                B[p(e[h],(O(L,127)))+B[x-1]]=B[x];
                                                x=x-2;
                                            end;
                                        else
                                            D,N,W=e[h]+1,p(e[h+1],(O(p(o,(O(K(o,29),7))),536870911))),e[h+2];
                                            for V=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                e[D]=p(e[D],(O(K(N,0),127)));
                                                Y[D]=p(Y[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            Y[h]=57;
                                            h=h+2;
                                        end;
                                    else
                                        if z~=48 then
                                            D,N=p(e[h],(O(p(12,L),127))),B[x];
                                            x-=1;
                                            W=x-D;
                                            Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                            _(Z,1,N,W,B);
                                        else
                                            D,N,W=B[x],B[x-1],B[x-2];
                                            x-=3;
                                            W[N]=D;
                                        end;
                                    end;
                                else
                                    if z>=44 then
                                        if z<45 then
                                            x+=1;
                                            B[x]=b;
                                        else
                                            if z==46 then
                                                x+=1;
                                                B[x]=o;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]%D;
                                            end;
                                        end;
                                    else
                                        if z~=43 then
                                            x+=1;
                                            B[x]=c[G[h]];
                                        else
                                            x+=1;
                                            B[x]=G[h];
                                        end;
                                    end;
                                end;
                            else
                                if z<57 then
                                    if z<54 then
                                        if z~=53 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]>=D;
                                        else
                                            D,N,W=B[x],B[x-1],B[x-2];
                                            x-=2;
                                            W[N]=D;
                                        end;
                                    else
                                        if z<55 then
                                            if B[x]then
                                                h=p(e[h],(O(p(Y[h],L),127)));
                                            else
                                                x=x-1;
                                            end;
                                        else
                                            if z~=56 then
                                                D,N=p(l,O(K(l,14),262143),(O(K(l,28),15))),e[h];
                                                W=N<16384 and 7 or(N<2097152 and 14 or 21);
                                                Z,u=O(N,P(1,W)-1),K(N,W);
                                                e[h]=p(Z,107,(O(D,127)));
                                                Y[h]=p(u,55,(O(K(D,7),127)));
                                                h=h-1;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]..D;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<60 then
                                        if z<58 then
                                         else
                                            if z~=59 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]<=D;
                                            else
                                                x+=1;
                                                B[x]=y;
                                            end;
                                        end;
                                    else
                                        if z>=61 then
                                            if z==62 then
                                                D=F[p(e[h],(O(p(h,L),127)))];
                                                x+=1;
                                                B[x]=D[5][D[4]];
                                            else
                                                B[p(e[h],(O(h,127)))]=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            if B[x]then
                                                x-=1;
                                                h=p(e[h],(O(L,127)));
                                            else
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=74 then
                                if z<79 then
                                    if z>=76 then
                                        if z>=77 then
                                            if z~=78 then
                                                B[x-p(e[h],(O(p(Y[h],105),127)))]=B[x];
                                                x=x-1;
                                            else
                                                D=B[x-p(e[h],(O(p(L,Y[h]),127)))];
                                                x+=1;
                                                B[x]=D;
                                            end;
                                        else
                                            D=e[h];
                                            local V,a,Q=K(D,8),O(D,255),y[4];
                                            local q=p(Q[V],338268471);
                                            Q[V]=q;
                                            Q,V=y[7],q+1;
                                            q=H(Q,V);
                                            local w,I;
                                            if q<128 then
                                                w,I=q,V+1;
                                            else
                                                local M=H(Q,V+1);
                                                if M<128 then
                                                    w,I=(q-128)*128+M,V+2;
                                                else
                                                    local X=H(Q,V+2);
                                                    if X<128 then
                                                        w,I=(q-128)*128+(M-128)+X*16384,V+3;
                                                    else
                                                        local r=H(Q,V+3);
                                                        w,I=q-128+(M-128)*128+(X-128)*16384+r%128*2097152+(r-r%128)*2097152,V+4;
                                                    end;
                                                end;
                                            end;
                                            V,q=a*16843009,I+w;
                                            local M=q-w%4;
                                            for w=I,M-1,4 do
                                                f(Q,w,(p(A(Q,w),V)));
                                            end;
                                            for V=M,q-1,1 do
                                                U(Q,V,(p(H(Q,V),a)));
                                            end;
                                            e[h]=78;
                                            Y[h]=57;
                                        end;
                                    else
                                        if z~=75 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]/D;
                                        else
                                            x=x-p(e[h],(O(p(28,h,L),127)));
                                        end;
                                    end;
                                else
                                    if z<82 then
                                        if z<80 then
                                            D=p(e[h],(O(p(t,(O(K(t,29),7))),536870911)));
                                            local V,a,Q=K(D,8),O(D,255),y[4];
                                            local q=p(Q[V],338268471);
                                            Q[V]=q;
                                            V,Q=y[7],q+1;
                                            q=H(V,Q);
                                            local w,I;
                                            if q<128 then
                                                w,I=q,Q+1;
                                            else
                                                local M=H(V,Q+1);
                                                if M<128 then
                                                    w,I=(q-128)*128+M,Q+2;
                                                else
                                                    local X=H(V,Q+2);
                                                    if X<128 then
                                                        w,I=(q-128)*128+(M-128)+X*16384,Q+3;
                                                    else
                                                        local r=H(V,Q+3);
                                                        w,I=q-128+(M-128)*128+(X-128)*16384+r%128*2097152+(r-r%128)*2097152,Q+4;
                                                    end;
                                                end;
                                            end;
                                            Q,q=a*16843009,I+w;
                                            local M=q-w%4;
                                            for w=I,M-1,4 do
                                                f(V,w,(p(A(V,w),Q)));
                                            end;
                                            for Q=M,q-1,1 do
                                                U(V,Q,(p(H(V,Q),a)));
                                            end;
                                            e[h]=241;
                                            Y[h]=57;
                                        else
                                            if z==81 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]//D;
                                            else
                                                D=B[x];
                                                x-=1;
                                                for V=p(e[h],(O(p(Y[h],L),127))),p(e[h],(O(p(Y[h],L),127)))+D-1,1 do
                                                    B[V]=nil;
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=83 then
                                            if z==84 then
                                                x+=1;
                                                B[x]=l;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]+D;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]-D;
                                        end;
                                    end;
                                end;
                            else
                                if z<68 then
                                    if z<65 then
                                        if z~=64 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]*D;
                                        else
                                            D,N=p(e[h],(O(p(Y[h],L,h),127))),B[x];
                                            x-=1;
                                            W,Z=x-D,B[x];
                                            u=Z.n;
                                            j=D-1+u;
                                            Z.n=j;
                                            _(Z,1,u,D,Z);
                                            _(B,W+1,x-1,1,Z);
                                            T,x=S(B[W](g(Z,1,Z.n))),W+N-1;
                                            _(T,1,N,W,B);
                                        end;
                                    else
                                        if z<66 then
                                            D,N,W=e[h]+1,p(e[h+1],(O(p(l,(O(K(l,29),7))),536870911))),e[h+2];
                                            for V=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                e[D]=p(e[D],(O(K(N,0),127)));
                                                Y[D]=p(Y[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            Y[h]=57;
                                            h=h+2;
                                        else
                                            if z~=67 then
                                                x+=1;
                                                B[x]=t;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]<D;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<71 then
                                        if z<69 then
                                            x+=1;
                                            B[x]=nil;
                                        else
                                            if z==70 then
                                                t=B[x];
                                                x=x-1;
                                            else
                                                x+=1;
                                                B[x]=e;
                                            end;
                                        end;
                                    else
                                        if z>=72 then
                                            if z~=73 then
                                                D=B[x];
                                                x-=1;
                                                local V,a=O(B[x],4294967295),O(D,4294967295);
                                                local Q,q,w,I=O(V,65535),K(V,16),O(a,65535),K(a,16);
                                                V=O(Q*w+P(O(Q*I+q*w,65535),16),4294967295);
                                                Q=nil;
                                                repeat
                                                    I=V%4294967296;
                                                    if I~=I then
                                                        Q=0;
                                                        break;
                                                    end;
                                                    Q=I-I%1;
                                                until true;
                                                B[x]=Q;
                                            else
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(t,(O(K(t,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=57;
                                                h=h+2;
                                            end;
                                        else
                                            B[x]=#B[x];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z<21 then
                            if z<10 then
                                if z>=5 then
                                    if z>=7 then
                                        if z>=8 then
                                            if z~=9 then
                                                D,N=p(e[h],2),B[x];
                                                x-=1;
                                                W=x-D;
                                                B[W]=S(B[W](g(B,W+1,x)));
                                                x=W;
                                            else
                                                D,N=B[x],B[x-1];
                                                B[x-1]=N[D];
                                                B[x]=N;
                                            end;
                                        else
                                            h=if not B[x]then p(e[h],(O(p(L,92,Y[h]),127)))else h;
                                        end;
                                    else
                                        if z==6 then
                                            if not B[x]then
                                                x-=1;
                                                h=p(e[h],(O(L,127)));
                                            else
                                            end;
                                        else
                                            x+=1;
                                            B[x]=F[p(e[h],(O(p(L,56,Y[h]),127)))];
                                        end;
                                    end;
                                else
                                    if z<2 then
                                        if z~=1 then
                                            o=B[x];
                                            x=x-1;
                                        else
                                            D=B[x];
                                            x+=1;
                                            B[x]=D;
                                        end;
                                    else
                                        if z>=3 then
                                            if z==4 then
                                                local V,a=G[h];
                                                if V then
                                                    local Q=#V/3;
                                                    if Q>0 then
                                                        a={};
                                                        local q,w=i,k;
                                                        for I=1,Q,1 do
                                                            local Q=(I-1)*3;
                                                            local M,X=V[Q+3],V[Q+2];
                                                            if M==1 then
                                                                q=if not q then{}else q;
                                                                local r=q[X];
                                                                if not r then
                                                                    r={[4]=X,[5]=B};
                                                                    q[X]=r;
                                                                else
                                                                end;
                                                                a[I]=r;
                                                            else
                                                                if M==2 then
                                                                    a[I]=B[X];
                                                                else
                                                                    if M==3 then
                                                                        a[I]=F[X];
                                                                    else
                                                                        if M==0 then
                                                                            w=if not w then{}else w;
                                                                            local M=w[X];
                                                                            if not M then
                                                                                M={[5]=B,[4]=X,[6]=V[Q+1]};
                                                                                w[X]=M;
                                                                            else
                                                                            end;
                                                                            a[I]=M;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        i,k=q,w;
                                                    else
                                                    end;
                                                else
                                                end;
                                                N=B[x](a,nil,nil);
                                                m(N,c);
                                                B[x]=N;
                                                D=a;
                                            else
                                                x=x-1;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]~=D;
                                        end;
                                    end;
                                end;
                            else
                                if z>=15 then
                                    if z>=18 then
                                        if z<19 then
                                            D=x-1;
                                            N=B[D];
                                            B[D]=B[x];
                                            B[x]=N;
                                        else
                                            if z~=20 then
                                                B[x]=not B[x];
                                            else
                                                x+=1;
                                                B[x]=n;
                                            end;
                                        end;
                                    else
                                        if z>=16 then
                                            if z==17 then
                                                D,N,W=e[h]+1,e[h+1],e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=57;
                                                h=h+2;
                                            else
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            D=p(e[h],(O(p(L,h),127)));
                                            N=x-D+1;
                                            _(B,N,x,C+1,B);
                                            x=C+D;
                                        end;
                                    end;
                                else
                                    if z<12 then
                                        if z==11 then
                                            h,x=if not B[x]then p(e[h],(O(Y[h],127)))else h,x-1;
                                        else
                                            b=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z>=13 then
                                            if z==14 then
                                                B[x-1]=B[p(e[h],(O(p(Y[h],h),127)))+B[x]];
                                                x=x-1;
                                            else
                                                D,N=F[p(e[h],(O(L,127)))],B[x];
                                                x-=1;
                                                D[5][D[4]]=N;
                                            end;
                                        else
                                            D,N=e[h],p(l,O(K(l,14),262143),(O(K(l,28),15)));
                                            W=D<2097152 and 7 or 14;
                                            Z,u=O(D,P(1,W)-1),K(D,W);
                                            e[h]=p(Z,55,(O(N,127)));
                                            Y[h]=p(u,119,(O(K(N,7),127)));
                                            h=h-1;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<31 then
                                if z>=26 then
                                    if z<28 then
                                        if z~=27 then
                                            D,x=B[x],C+1;
                                            B[C+1]=D;
                                        else
                                            x+=1;
                                            B[x]=Y;
                                        end;
                                    else
                                        if z<29 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]==D;
                                        else
                                            if z==30 then
                                                local V,a=B[x];
                                                repeat
                                                    local Q=V%4294967296;
                                                    if Q~=Q then
                                                        a=0;
                                                        break;
                                                    end;
                                                    a=Q-Q%1;
                                                until true;
                                                B[x]=a;
                                            else
                                                h=if B[x]then p(e[h],(O(p(35,L,Y[h]),127)))else h;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<23 then
                                        if z~=22 then
                                            x+=1;
                                            B[x]=B[p(e[h],(O(p(Y[h],82,L),127)))];
                                        else
                                            x+=1;
                                            B[x]=e[h];
                                        end;
                                    else
                                        if z>=24 then
                                            local V=h;
                                            if z~=25 then
                                                L=B[x];
                                                x-=1;
                                                h=p(e[V],1)+1;
                                                break;
                                            else
                                                n=B[x];
                                                x-=1;
                                            end;
                                        else
                                            h=p(e[h],(O(p(Y[h],L),127)));
                                        end;
                                    end;
                                end;
                            else
                                if z<36 then
                                    if z<33 then
                                        if z==32 then
                                            x+=1;
                                            B[x]={};
                                        else
                                            h,x=if B[x]then p(e[h],(O(p(L,21,Y[h]),127)))else h,x-1;
                                        end;
                                    else
                                        if z<34 then
                                            D,N=p(e[h],(O(p(39,L,Y[h]),127))),B[x];
                                            x-=1;
                                            W=B[x-N];
                                            _(B,x-N+1,x,D+1,W);
                                            x=x-N;
                                        else
                                            if z~=35 then
                                                if i then
                                                    for V in s,i,nil do
                                                        if i then
                                                            local a=i[V];
                                                            if a then
                                                                a[5]=a;
                                                                a[6]=B[V];
                                                                a[4]=6;
                                                                i[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if k then
                                                    for V,a in s,k,nil do
                                                        local Q=a[6];
                                                        if k then
                                                            local a=k[V];
                                                            if a then
                                                                local q=R(Q);
                                                                _(B,V,V+Q-1,1,q);
                                                                a[5]=q;
                                                                a[4]=1;
                                                                k[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                D=p(e[h],(O(p(122,Y[h]),127)));
                                                if D==0 then
                                                    return;
                                                end;
                                                return g(B,x-D+1,x);elseif not B[x]then
                                                h=p(e[h],(O(L,127)));
                                            else
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<39 then
                                        if z<37 then
                                            D=B[x];
                                            h,x=D,x-1;
                                        else
                                            if z~=38 then
                                                x+=1;
                                                B[x]=p(e[h],(O(p(Y[h],L,h),127)));
                                            else
                                                l=B[x];
                                                x=x-1;
                                            end;
                                        end;
                                    else
                                        if z<40 then
                                            D,N,W=x-1,x-2,B[x];
                                            Z,u=B[D],B[N];
                                            B[x]=Z;
                                            B[D]=u;
                                            B[N]=W;
                                        else
                                            if z==41 then
                                                x+=1;
                                                B[x]=J[p(e[h],(O(p(h,Y[h],L),127)))];
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x][D];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            else
            end;
            if L==249 then
                while true do
                    z=Y[h];
                    if z>=40 then
                        if z<60 then
                            if z<50 then
                                if z<45 then
                                    if z<42 then
                                        if z==41 then
                                            D,N=p(e[h],66),B[x];
                                            x-=1;
                                            W=x-D;
                                            B[W]=S(B[W](g(B,W+1,x)));
                                            x=W;
                                        else
                                            B[p(e[h],(O(h,127)))]=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z<43 then
                                            x+=1;
                                            B[x]=y;
                                        else
                                            if z==44 then
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(t,(O(K(t,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=9;
                                                h=h+2;
                                            else
                                                x+=1;
                                                B[x]=B[p(e[h],(O(p(h,68,Y[h]),127)))];
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=47 then
                                        if z>=48 then
                                            if z==49 then
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(o,(O(K(o,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=9;
                                                h=h+2;
                                            else
                                                D,N=e[h],p(t,O(K(t,14),262143),(O(K(t,28),15)));
                                                W=D<2097152 and 7 or 14;
                                                Z,u=O(D,P(1,W)-1),K(D,W);
                                                Y[h]=p(u,82,(O(K(N,7),127)));
                                                e[h]=p(Z,53,(O(N,127)));
                                                h=h-1;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<=D;
                                        end;
                                    else
                                        if z~=46 then
                                            x+=1;
                                            B[x]=p(e[h],(O(p(Y[h],28),127)));
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]>D;
                                        end;
                                    end;
                                end;
                            else
                                if z<55 then
                                    if z>=52 then
                                        if z<53 then
                                            x-=1;
                                        else
                                            if z~=54 then
                                                x+=1;
                                                B[x]=o;
                                            else
                                                x+=1;
                                                B[x]=nil;
                                            end;
                                        end;
                                    else
                                        if z~=51 then
                                            x=x-p(e[h],(O(p(h,26),127)));
                                        else
                                            o=B[x];
                                            x=x-1;
                                        end;
                                    end;
                                else
                                    if z<57 then
                                        if z~=56 then
                                            x+=1;
                                            B[x]=F[p(e[h],(O(p(27,h,L),127)))];
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]..D;
                                        end;
                                    else
                                        if z>=58 then
                                            if z~=59 then
                                                B[x]=#B[x];
                                            else
                                                x+=1;
                                                B[x]=t;
                                            end;
                                        else
                                            D,N=p(e[h],(O(h,127))),B[x];
                                            x-=1;
                                            W=x-D;
                                            Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                            _(Z,1,N,W,B);
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<70 then
                                if z>=65 then
                                    if z<67 then
                                        if z~=66 then
                                            h,x=if B[x]then p(e[h],25)else h,x-1;
                                        else
                                            D,N=p(t,O(K(t,14),262143),(O(K(t,28),15))),e[h];
                                            W=N<16384 and 7 or(N<2097152 and 14 or 21);
                                            Z,u=K(N,W),O(N,P(1,W)-1);
                                            e[h]=p(u,5,(O(D,127)));
                                            Y[h]=p(Z,92,(O(K(D,7),127)));
                                            h=h-1;
                                        end;
                                    else
                                        local V=h;
                                        if z>=68 then
                                            if z==69 then
                                                L=B[x];
                                                x-=1;
                                                h=p(e[V],(O(p(Y[V],69),127)))+1;
                                                break;
                                            else
                                                x+=1;
                                                B[x]=J[p(e[V],17)];
                                            end;
                                        else
                                            D,x=B[x],C+1;
                                            B[C+1]=D;
                                        end;
                                    end;
                                else
                                    if z>=62 then
                                        if z>=63 then
                                            if z==64 then
                                                local V,a=B[x];
                                                repeat
                                                    local Q=V%4294967296;
                                                    if Q~=Q then
                                                        a=0;
                                                        break;
                                                    end;
                                                    a=Q-Q%1;
                                                until true;
                                                B[x]=a;
                                            else
                                                D,N,W,Z,u=B[x],B[x-1],B[x-2],B[x-3],d(E);
                                                u(J,Z,W,N);
                                                local V;
                                                V,u,N,W=u,x-3,nil,nil;
                                                B[u]=V;
                                                B[u+1]=W;
                                                B[u+2]=N;
                                                B[u+3]=D;
                                                B[u+4]=p(e[h],(O(p(h,L),127)));
                                                x,Z=u+4,u;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]/D;
                                        end;
                                    else
                                        if z~=61 then
                                            D=F[p(e[h],(O(p(108,h),127)))];
                                            x+=1;
                                            B[x]=D[5][D[4]];
                                        else
                                            if not B[x]then
                                                h=p(e[h],(O(p(L,Y[h],105),127)));
                                            else
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<75 then
                                    if z<72 then
                                        if z==71 then
                                            D,N,W=x-1,x-2,B[x];
                                            Z,u=B[D],B[N];
                                            B[x]=Z;
                                            B[D]=u;
                                            B[N]=W;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<D;
                                        end;
                                    else
                                        if z>=73 then
                                            if z==74 then
                                                D,N=p(e[h],(O(p(h,L),127))),B[x];
                                                x-=1;
                                                W,Z=x-D,B[x];
                                                u=Z.n;
                                                j=D-1+u;
                                                Z.n=j;
                                                _(Z,1,u,D,Z);
                                                _(B,W+1,x-1,1,Z);
                                                T,x=S(B[W](g(Z,1,Z.n))),W+N-1;
                                                _(T,1,N,W,B);
                                            else
                                                h,x=if not B[x]then p(e[h],113)else h,x-1;
                                            end;
                                        else
                                            D,N,W,Z,u=B[x-4],B[x-3],B[x-2],B[x-1],B[x];
                                            local V,a=D();
                                            if V then
                                                B[x-2]=W;
                                                if u~=0 then
                                                    for d=1,Z,1 do
                                                        B[u+d-1]=a[d];
                                                    end;
                                                else
                                                    _(a,1,Z,x+1,B);
                                                    x+=Z;
                                                end;
                                                h=p(e[h],(O(L,127)));
                                            else
                                                x=x-5;
                                            end;
                                            j,T=V,a;
                                        end;
                                    end;
                                else
                                    if z>=77 then
                                        if z>=78 then
                                            if z~=79 then
                                                x+=1;
                                                B[x]=n;
                                            else
                                                D=B[x-p(e[h],(O(p(52,h,Y[h]),127)))];
                                                x+=1;
                                                B[x]=D;
                                            end;
                                        else
                                            B[x-p(e[h],(O(p(127,L,h),127)))]=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z==76 then
                                            D=e[h];
                                            local V,a,d=K(D,8),O(D,255),y[4];
                                            local E=p(d[V],338268471);
                                            d[V]=E;
                                            d,V=y[7],E+1;
                                            E=H(d,V);
                                            local Q,q;
                                            if E<128 then
                                                Q,q=E,V+1;
                                            else
                                                local w=H(d,V+1);
                                                if w<128 then
                                                    Q,q=(E-128)*128+w,V+2;
                                                else
                                                    local I=H(d,V+2);
                                                    if I<128 then
                                                        Q,q=(E-128)*128+(w-128)+I*16384,V+3;
                                                    else
                                                        local M=H(d,V+3);
                                                        Q,q=E-128+(w-128)*128+(I-128)*16384+M%128*2097152+(M-M%128)*2097152,V+4;
                                                    end;
                                                end;
                                            end;
                                            V,E=a*16843009,q+Q;
                                            local w=E-Q%4;
                                            for Q=q,w-1,4 do
                                                f(d,Q,(p(A(d,Q),V)));
                                            end;
                                            for V=w,E-1,1 do
                                                U(d,V,(p(H(d,V),a)));
                                            end;
                                            e[h]=201;
                                            Y[h]=9;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]==D;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z<20 then
                            if z>=10 then
                                if z<15 then
                                    if z>=12 then
                                        if z<13 then
                                            D=B[x];
                                            h,x=D,x-1;
                                        else
                                            if z==14 then
                                                x+=1;
                                                B[x]=G[h];
                                            else
                                                x+=1;
                                                B[x]=e[h];
                                            end;
                                        end;
                                    else
                                        if z==11 then
                                            l=B[x];
                                            x=x-1;
                                        else
                                            D,N,W=e[h]+1,e[h+1],e[h+2];
                                            for V=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                e[D]=p(e[D],(O(K(N,0),127)));
                                                Y[D]=p(Y[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            Y[h]=9;
                                            h=h+2;
                                        end;
                                    end;
                                else
                                    if z<17 then
                                        if z==16 then
                                            x+=1;
                                            B[x]={};
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x][D];
                                        end;
                                    else
                                        if z>=18 then
                                            if z==19 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]%D;
                                            else
                                                local V;
                                                local a=G[h];
                                                if a then
                                                    local d=#a/3;
                                                    if d>0 then
                                                        V={};
                                                        local E,Q=i,k;
                                                        for q=1,d,1 do
                                                            local d=(q-1)*3;
                                                            local w,I=a[d+3],a[d+2];
                                                            if w==1 then
                                                                E=if not E then{}else E;
                                                                local M=E[I];
                                                                if not M then
                                                                    M={[4]=I,[5]=B};
                                                                    E[I]=M;
                                                                else
                                                                end;
                                                                V[q]=M;
                                                            else
                                                                if w==2 then
                                                                    V[q]=B[I];
                                                                else
                                                                    if w==3 then
                                                                        V[q]=F[I];
                                                                    else
                                                                        if w==0 then
                                                                            Q=if not Q then{}else Q;
                                                                            local w=Q[I];
                                                                            if not w then
                                                                                w={[5]=B,[4]=I,[6]=a[d+1]};
                                                                                Q[I]=w;
                                                                            else
                                                                            end;
                                                                            V[q]=w;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        i,k=E,Q;
                                                    else
                                                    end;
                                                else
                                                end;
                                                N=B[x](V,nil,nil);
                                                m(N,c);
                                                B[x]=N;
                                                D=V;
                                            end;
                                        else
                                            if B[x]then
                                                x-=1;
                                                h=p(e[h],26);
                                            else
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=5 then
                                    if z<7 then
                                        if z==6 then
                                            D=x-1;
                                            N=B[D];
                                            B[D]=B[x];
                                            B[x]=N;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]~=D;
                                        end;
                                    else
                                        if z<8 then
                                            D=B[x];
                                            x+=1;
                                            B[x]=D;
                                        else
                                            h=if z~=9 then if B[x]then p(e[h],101)else h else h;
                                        end;
                                    end;
                                else
                                    if z<2 then
                                        if z~=1 then
                                            if not B[x]then
                                                x-=1;
                                                h=p(e[h],(O(Y[h],127)));
                                            else
                                            end;
                                        else
                                            b=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z>=3 then
                                            if z~=4 then
                                                D=B[x];
                                                x-=1;
                                                local V,a=O(B[x],4294967295),O(D,4294967295);
                                                local d,E,Q,q=O(V,65535),K(V,16),O(a,65535),K(a,16);
                                                a=O(d*Q+P(O(d*q+E*Q,65535),16),4294967295);
                                                q=nil;
                                                repeat
                                                    d=a%4294967296;
                                                    if d~=d then
                                                        q=0;
                                                        break;
                                                    end;
                                                    q=d-d%1;
                                                until true;
                                                B[x]=q;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]>=D;
                                            end;
                                        else
                                            B[x]=not B[x];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<30 then
                                if z<25 then
                                    if z>=22 then
                                        if z>=23 then
                                            if z==24 then
                                                x+=1;
                                                B[x]=c[G[h]];
                                            else
                                                t=B[x];
                                                x=x-1;
                                            end;
                                        else
                                            x+=1;
                                            B[x]=Y;
                                        end;
                                    else
                                        if z~=21 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]*D;
                                        else
                                            D=p(e[h],(O(p(o,(O(K(o,29),7))),536870911)));
                                            local V,a,d=K(D,8),O(D,255),y[4];
                                            local E=p(d[V],338268471);
                                            d[V]=E;
                                            d,V=y[7],E+1;
                                            E=H(d,V);
                                            local Q,q;
                                            if E<128 then
                                                Q,q=E,V+1;
                                            else
                                                local w=H(d,V+1);
                                                if w<128 then
                                                    Q,q=(E-128)*128+w,V+2;
                                                else
                                                    local I=H(d,V+2);
                                                    if I<128 then
                                                        Q,q=(E-128)*128+(w-128)+I*16384,V+3;
                                                    else
                                                        local M=H(d,V+3);
                                                        Q,q=E-128+(w-128)*128+(I-128)*16384+M%128*2097152+(M-M%128)*2097152,V+4;
                                                    end;
                                                end;
                                            end;
                                            V,E=a*16843009,q+Q;
                                            local w=E-Q%4;
                                            for Q=q,w-1,4 do
                                                f(d,Q,(p(A(d,Q),V)));
                                            end;
                                            for V=w,E-1,1 do
                                                U(d,V,(p(H(d,V),a)));
                                            end;
                                            e[h]=84;
                                            Y[h]=9;
                                        end;
                                    end;
                                else
                                    if z>=27 then
                                        if z<28 then
                                            x+=1;
                                            B[x]=l;
                                        else
                                            if z~=29 then
                                                if i then
                                                    for V in s,i,nil do
                                                        if i then
                                                            local a=i[V];
                                                            if a then
                                                                a[5]=a;
                                                                a[6]=B[V];
                                                                a[4]=6;
                                                                i[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if k then
                                                    for V,a in s,k,nil do
                                                        local d=a[6];
                                                        if k then
                                                            local a=k[V];
                                                            if a then
                                                                local E,Q=V+d-1,R(d);
                                                                _(B,V,E,1,Q);
                                                                a[5]=Q;
                                                                a[4]=1;
                                                                k[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                D=p(e[h],(O(h,127)));
                                                if D==0 then
                                                    return;
                                                end;
                                                return g(B,x-D+1,x);
                                            else
                                                x+=1;
                                                B[x]=b;
                                            end;
                                        end;
                                    else
                                        if z~=26 then
                                            D,N=p(e[h],(O(p(h,Y[h],127),127))),B[x];
                                            x-=1;
                                            W=B[x-N];
                                            _(B,x-N+1,x,D+1,W);
                                            x=x-N;
                                        else
                                            D=p(e[h],(O(p(126,L),127)));
                                            N=x-D+1;
                                            _(B,N,x,C+1,B);
                                            x=C+D;
                                        end;
                                    end;
                                end;
                            else
                                if z>=35 then
                                    if z<37 then
                                        if z==36 then
                                            h=if not B[x]then p(e[h],(O(p(L,120),127)))else h;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]-D;
                                        end;
                                    else
                                        if z>=38 then
                                            if z==39 then
                                                n=B[x];
                                                x=x-1;
                                            else
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(l,(O(K(l,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=9;
                                                h=h+2;
                                            end;
                                        else
                                            x+=1;
                                            B[x]=e;
                                        end;
                                    end;
                                else
                                    if z<32 then
                                        if z~=31 then
                                            h=p(e[h],(O(p(L,85,Y[h]),127)));
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]//D;
                                        end;
                                    else
                                        if z<33 then
                                            D,N,W=B[x],B[x-1],B[x-2];
                                            x-=3;
                                            W[N]=D;
                                        else
                                            if z~=34 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]+D;
                                            else
                                                D,N=B[x],B[x-1];
                                                B[x-1]=N[D];
                                                B[x]=N;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            else
            end;
            if L==118 then
                while true do
                    z=Y[h];
                    if z<43 then
                        if z<21 then
                            if z<10 then
                                if z>=5 then
                                    if z<7 then
                                        if z~=6 then
                                            if B[x]then
                                                h=p(e[h],(O(p(L,123,Y[h]),127)));
                                            else
                                                x=x-1;
                                            end;
                                        else
                                            D,N=p(t,O(K(t,14),262143),(O(K(t,28),15))),e[h];
                                            W=N<2097152 and 7 or 14;
                                            Z,u=O(N,P(1,W)-1),K(N,W);
                                            Y[h]=p(u,45,(O(K(D,7),127)));
                                            e[h]=p(Z,118,(O(D,127)));
                                            h=h-1;
                                        end;
                                    else
                                        if z>=8 then
                                            if z~=9 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]/D;
                                            else
                                                D=p(e[h],(O(L,127)));
                                                N=x-D+1;
                                                _(B,N,x,C+1,B);
                                                x=C+D;
                                            end;
                                        else
                                            D,N=p(e[h],(O(p(Y[h],L,49),127))),B[x];
                                            x-=1;
                                            W=x-D;
                                            Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                            _(Z,1,N,W,B);
                                        end;
                                    end;
                                else
                                    if z>=2 then
                                        if z>=3 then
                                            if z==4 then
                                                D,N,W=e[h]+1,p(e[h+1],(O(p(o,(O(K(o,29),7))),536870911))),e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=43;
                                                h=h+2;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]==D;
                                            end;
                                        else
                                            x+=1;
                                            B[x]=F[p(e[h],(O(p(h,21),127)))];
                                        end;
                                    else
                                        if z==1 then
                                            x=x-1;
                                        else
                                            x+=1;
                                            B[x]=B[e[h]];
                                            h+=1;
                                            x+=1;
                                            B[x]=B[e[h]];
                                        end;
                                    end;
                                end;
                            else
                                if z>=15 then
                                    if z<18 then
                                        if z<16 then
                                            D,N=p(e[h],(O(p(Y[h],h),127))),B[x];
                                            x-=1;
                                            W=B[x-N];
                                            _(B,x-N+1,x,D+1,W);
                                            x=x-N;
                                        else
                                            if z~=17 then
                                                D=e[h];
                                                local V,a,d=K(D,8),O(D,255),y[4];
                                                local E=p(d[V],338268471);
                                                d[V]=E;
                                                V,d=y[7],E+1;
                                                E=H(V,d);
                                                local Q,q;
                                                if E<128 then
                                                    Q,q=E,d+1;
                                                else
                                                    local w=H(V,d+1);
                                                    if w<128 then
                                                        Q,q=(E-128)*128+w,d+2;
                                                    else
                                                        local I=H(V,d+2);
                                                        if I<128 then
                                                            Q,q=(E-128)*128+(w-128)+I*16384,d+3;
                                                        else
                                                            local M=H(V,d+3);
                                                            Q,q=E-128+(w-128)*128+(I-128)*16384+M%128*2097152+(M-M%128)*2097152,d+4;
                                                        end;
                                                    end;
                                                end;
                                                d,E=a*16843009,q+Q;
                                                local w=E-Q%4;
                                                for Q=q,w-1,4 do
                                                    f(V,Q,(p(A(V,Q),d)));
                                                end;
                                                for d=w,E-1,1 do
                                                    U(V,d,(p(H(V,d),a)));
                                                end;
                                                e[h]=250;
                                                Y[h]=43;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x][D];
                                            end;
                                        end;
                                    else
                                        if z<19 then
                                            B[x]=-B[x];
                                        else
                                            if z~=20 then
                                                x+=1;
                                                B[x]=o;
                                            else
                                                n=B[x];
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=12 then
                                        if z>=13 then
                                            if z~=14 then
                                                x+=1;
                                                B[x]=n;
                                            else
                                                D,N,W=B[x],B[x-1],B[x-2];
                                                x-=3;
                                                W[N]=D;
                                            end;
                                        else
                                            D,N,W=e[h]+1,p(e[h+1],(O(p(l,(O(K(l,29),7))),536870911))),e[h+2];
                                            for V=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                e[D]=p(e[D],(O(K(N,0),127)));
                                                Y[D]=p(Y[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            Y[h]=43;
                                            h=h+2;
                                        end;
                                    else
                                        if z~=11 then
                                            D=p(e[h],(O(p(o,(O(K(o,29),7))),536870911)));
                                            local V,a,n=K(D,8),O(D,255),y[4];
                                            local d=p(n[V],338268471);
                                            n[V]=d;
                                            V,n=y[7],d+1;
                                            d=H(V,n);
                                            local E,Q;
                                            if d<128 then
                                                E,Q=d,n+1;
                                            else
                                                local q=H(V,n+1);
                                                if q<128 then
                                                    E,Q=(d-128)*128+q,n+2;
                                                else
                                                    local w=H(V,n+2);
                                                    if w<128 then
                                                        E,Q=(d-128)*128+(q-128)+w*16384,n+3;
                                                    else
                                                        local I=H(V,n+3);
                                                        E,Q=d-128+(q-128)*128+(w-128)*16384+I%128*2097152+(I-I%128)*2097152,n+4;
                                                    end;
                                                end;
                                            end;
                                            d,n=a*16843009,Q+E;
                                            local q=n-E%4;
                                            for E=Q,q-1,4 do
                                                f(V,E,(p(A(V,E),d)));
                                            end;
                                            for d=q,n-1,1 do
                                                U(V,d,(p(H(V,d),a)));
                                            end;
                                            e[h]=26;
                                            Y[h]=43;
                                        else
                                            x+=1;
                                            B[x]=J[p(e[h],(O(Y[h],127)))];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<32 then
                                if z>=26 then
                                    if z>=29 then
                                        if z<30 then
                                            x+=1;
                                            B[x]=e;
                                        else
                                            if z==31 then
                                                B[x]=#B[x];
                                            else
                                                if i then
                                                    for V in s,i,nil do
                                                        if i then
                                                            local a=i[V];
                                                            if a then
                                                                a[5]=a;
                                                                a[6]=B[V];
                                                                a[4]=6;
                                                                i[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if k then
                                                    for V,a in s,k,nil do
                                                        local n=a[6];
                                                        if k then
                                                            local a=k[V];
                                                            if a then
                                                                local d,E=V+n,R(n);
                                                                _(B,V,d-1,1,E);
                                                                a[5]=E;
                                                                a[4]=1;
                                                                k[V]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                D=p(e[h],(O(p(106,L),127)));
                                                if D==0 then
                                                    return;
                                                end;
                                                return g(B,x-D+1,x);
                                            end;
                                        end;
                                    else
                                        if z>=27 then
                                            if z==28 then
                                                h,x=if not B[x]then p(e[h],(O(Y[h],127)))else h,x-1;
                                            else
                                                local V,a=B[x];
                                                repeat
                                                    local n=V%4294967296;
                                                    if n~=n then
                                                        a=0;
                                                        break;
                                                    end;
                                                    a=n-n%1;
                                                until true;
                                                B[x]=a;
                                            end;
                                        else
                                            D,N=p(e[h],(O(p(L,Y[h],h),127))),B[x];
                                            x-=1;
                                            W,Z=x-D,B[x];
                                            u=Z.n;
                                            j=D-1+u;
                                            Z.n=j;
                                            _(Z,1,u,D,Z);
                                            _(B,W+1,x-1,1,Z);
                                            T,x=S(B[W](g(Z,1,Z.n))),W+N-1;
                                            _(T,1,N,W,B);
                                        end;
                                    end;
                                else
                                    if z>=23 then
                                        if z>=24 then
                                            if z~=25 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]//D;
                                            else
                                                h,x=if B[x]then p(e[h],(O(p(73,Y[h],L),127)))else h,x-1;
                                            end;
                                        else
                                            t=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z==22 then
                                            x+=1;
                                            B[x]=t;
                                        else
                                            D=p(e[h],(O(p(l,(O(K(l,29),7))),536870911)));
                                            local V,a,j=K(D,8),O(D,255),y[4];
                                            local n=p(j[V],338268471);
                                            j[V]=n;
                                            V,j=y[7],n+1;
                                            n=H(V,j);
                                            local T,d;
                                            if n<128 then
                                                T,d=n,j+1;
                                            else
                                                local E=H(V,j+1);
                                                if E<128 then
                                                    T,d=(n-128)*128+E,j+2;
                                                else
                                                    local Q=H(V,j+2);
                                                    if Q<128 then
                                                        T,d=(n-128)*128+(E-128)+Q*16384,j+3;
                                                    else
                                                        local q=H(V,j+3);
                                                        T,d=n-128+(E-128)*128+(Q-128)*16384+q%128*2097152+(q-q%128)*2097152,j+4;
                                                    end;
                                                end;
                                            end;
                                            j,n=a*16843009,d+T;
                                            local E=n-T%4;
                                            for T=d,E-1,4 do
                                                f(V,T,(p(A(V,T),j)));
                                            end;
                                            for j=E,n-1,1 do
                                                U(V,j,(p(H(V,j),a)));
                                            end;
                                            e[h]=148;
                                            Y[h]=43;
                                        end;
                                    end;
                                end;
                            else
                                if z>=37 then
                                    if z>=40 then
                                        if z<41 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]-D;
                                        else
                                            if z==42 then
                                                x+=1;
                                                B[x]=Y;
                                            else
                                                D=x-1;
                                                N=B[D];
                                                B[D]=B[x];
                                                B[x]=N;
                                            end;
                                        end;
                                    else
                                        if z<38 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]%D;
                                        else
                                            if z~=39 then
                                                D=B[x];
                                                h,x=D,x-1;
                                            else
                                                D,N=p(e[h],(O(h,127))),B[x];
                                                x-=1;
                                                W=x-D;
                                                B[W]=S(B[W](g(B,W+1,x)));
                                                x=W;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<34 then
                                        if z~=33 then
                                            x=x-p(e[h],(O(p(h,L,Y[h]),127)));
                                        else
                                            h=if not B[x]then p(e[h],(O(p(Y[h],L,62),127)))else h;
                                        end;
                                    else
                                        if z<35 then
                                            if not B[x]then
                                                h=p(e[h],(O(p(99,L),127)));
                                            else
                                                x=x-1;
                                            end;
                                        else
                                            if z==36 then
                                                local V;
                                                local a=G[h];
                                                if a then
                                                    local j=#a/3;
                                                    if j>0 then
                                                        V={};
                                                        local n,T=i,k;
                                                        for d=1,j,1 do
                                                            local j=(d-1)*3;
                                                            local E,Q=a[j+3],a[j+2];
                                                            if E==1 then
                                                                n=if not n then{}else n;
                                                                local q=n[Q];
                                                                if not q then
                                                                    q={[4]=Q,[5]=B};
                                                                    n[Q]=q;
                                                                else
                                                                end;
                                                                V[d]=q;
                                                            else
                                                                if E==2 then
                                                                    V[d]=B[Q];
                                                                else
                                                                    if E==3 then
                                                                        V[d]=F[Q];
                                                                    else
                                                                        if E==0 then
                                                                            T=if not T then{}else T;
                                                                            local E=T[Q];
                                                                            if not E then
                                                                                E={[5]=B,[4]=Q,[6]=a[j+1]};
                                                                                T[Q]=E;
                                                                            else
                                                                            end;
                                                                            V[d]=E;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        i,k=n,T;
                                                    else
                                                    end;
                                                else
                                                end;
                                                N=B[x](V,nil,nil);
                                                m(N,c);
                                                B[x]=N;
                                                D=V;
                                            else
                                                D=p(e[h],(O(p(t,(O(K(t,29),7))),536870911)));
                                                local V,a,j=K(D,8),O(D,255),y[4];
                                                local n=p(j[V],338268471);
                                                j[V]=n;
                                                j,V=y[7],n+1;
                                                n=H(j,V);
                                                local T,d;
                                                if n<128 then
                                                    T,d=n,V+1;
                                                else
                                                    local E=H(j,V+1);
                                                    if E<128 then
                                                        T,d=(n-128)*128+E,V+2;
                                                    else
                                                        local Q=H(j,V+2);
                                                        if Q<128 then
                                                            T,d=(n-128)*128+(E-128)+Q*16384,V+3;
                                                        else
                                                            local q=H(j,V+3);
                                                            T,d=n-128+(E-128)*128+(Q-128)*16384+q%128*2097152+(q-q%128)*2097152,V+4;
                                                        end;
                                                    end;
                                                end;
                                                n,V=a*16843009,d+T;
                                                local E=V-T%4;
                                                for T=d,E-1,4 do
                                                    f(j,T,(p(A(j,T),n)));
                                                end;
                                                for n=E,V-1,1 do
                                                    U(j,n,(p(H(j,n),a)));
                                                end;
                                                e[h]=88;
                                                Y[h]=43;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z<65 then
                            if z>=54 then
                                if z>=59 then
                                    if z>=62 then
                                        if z<63 then
                                            x+=1;
                                            B[x]=y;
                                        else
                                            if z~=64 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]*D;
                                            else
                                                b=B[x];
                                                x=x-1;
                                            end;
                                        end;
                                    else
                                        if z<60 then
                                            if not B[x]then
                                                x-=1;
                                                h=p(e[h],(O(L,127)));
                                            else
                                            end;
                                        else
                                            if z==61 then
                                                h=if B[x]then p(e[h],(O(p(32,Y[h]),127)))else h;
                                            else
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<56 then
                                        if z~=55 then
                                            D,N,W=e[h]+1,p(e[h+1],(O(p(t,(O(K(t,29),7))),536870911))),e[h+2];
                                            for V=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                e[D]=p(e[D],(O(K(N,0),127)));
                                                Y[D]=p(Y[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            Y[h]=43;
                                            h=h+2;
                                        else
                                            if B[x]then
                                                x-=1;
                                                h=p(e[h],(O(Y[h],127)));
                                            else
                                            end;
                                        end;
                                    else
                                        if z>=57 then
                                            if z~=58 then
                                                B[e[h]]=B[x];
                                                x-=1;
                                                h+=1;
                                                B[e[h]]=B[x];
                                                x=x-1;
                                            else
                                                D,N=p(t,O(K(t,14),262143),(O(K(t,28),15))),e[h];
                                                W=N<16384 and 7 or(N<2097152 and 14 or 21);
                                                Z,u=O(N,P(1,W)-1),K(N,W);
                                                Y[h]=p(u,69,(O(K(D,7),127)));
                                                e[h]=p(Z,89,(O(D,127)));
                                                h=h-1;
                                            end;
                                        else
                                            L=B[x];
                                            x-=1;
                                            h=p(e[h],(O(p(77,Y[h]),127)))+1;
                                            break;
                                        end;
                                    end;
                                end;
                            else
                                if z>=48 then
                                    if z<51 then
                                        if z>=49 then
                                            if z~=50 then
                                                x+=1;
                                                B[x]=l;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]..D;
                                            end;
                                        else
                                            D,N=B[x],B[x-1];
                                            B[x-1]=N[D];
                                            B[x]=N;
                                        end;
                                    else
                                        if z<52 then
                                            B[p(e[h],97)]=B[x];
                                            x=x-1;
                                        else
                                            if z==53 then
                                                D,N,W=x-1,x-2,B[x];
                                                Z,u=B[D],B[N];
                                                B[x]=Z;
                                                B[D]=u;
                                                B[N]=W;
                                            else
                                                x+=1;
                                                B[x]=B[p(e[h],(O(p(L,Y[h]),127)))];
                                            end;
                                        end;
                                    end;
                                else
                                    if z<45 then
                                        if z~=44 then
                                         else
                                            B[e[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[e[h]]=B[x];
                                            x-=1;
                                            h+=1;
                                            B[e[h]]=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z>=46 then
                                            if z==47 then
                                                D=B[x-p(e[h],(O(p(L,Y[h],h),127)))];
                                                x+=1;
                                                B[x]=D;
                                            else
                                                D=F[p(e[h],(O(p(L,Y[h],h),127)))];
                                                x+=1;
                                                B[x]=D[5][D[4]];
                                            end;
                                        else
                                            B[x-p(e[h],(O(Y[h],127)))]=B[x];
                                            x=x-1;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=76 then
                                if z<81 then
                                    if z>=78 then
                                        if z<79 then
                                            x+=1;
                                            B[x]=b;
                                        else
                                            if z==80 then
                                                x+=1;
                                                B[x]=B[e[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[e[h]];
                                                h+=1;
                                                x+=1;
                                                B[x]=B[e[h]];
                                            else
                                                D,N,W=e[h]+1,e[h+1],e[h+2];
                                                for V=1,W,1 do
                                                    N=O(p(N,(P(N,13))),536870911);
                                                    N=p(N,(K(N,13)));
                                                    N=O(p(N,(P(N,14))),536870911);
                                                    e[D]=p(e[D],(O(K(N,0),127)));
                                                    Y[D]=p(Y[D],(O(K(N,7),127)));
                                                    D=D+1;
                                                end;
                                                Y[h]=43;
                                                h=h+2;
                                            end;
                                        end;
                                    else
                                        if z==77 then
                                            D=B[x];
                                            x+=1;
                                            B[x]=D;
                                        else
                                            x+=1;
                                            B[x]={};
                                        end;
                                    end;
                                else
                                    if z<84 then
                                        if z>=82 then
                                            if z==83 then
                                                x+=1;
                                                B[x]=e[h];
                                            else
                                                x+=1;
                                                B[x]=G[h];
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]<=D;
                                        end;
                                    else
                                        if z<85 then
                                            l=B[x];
                                            x=x-1;
                                        else
                                            if z~=86 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]<D;
                                            else
                                                x+=1;
                                                B[x]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=70 then
                                    if z<73 then
                                        if z>=71 then
                                            if z==72 then
                                                x+=1;
                                                B[x]=c[G[h]];
                                            else
                                                x+=1;
                                                B[x]=p(e[h],(O(p(Y[h],L),127)));
                                            end;
                                        else
                                            D,x=B[x],C+1;
                                            B[C+1]=D;
                                        end;
                                    else
                                        if z>=74 then
                                            if z~=75 then
                                                h=p(e[h],(O(p(L,23,Y[h]),127)));
                                            else
                                                D=B[x];
                                                x-=1;
                                                local C,V=O(B[x],4294967295),O(D,4294967295);
                                                local a,G,j,b=O(C,65535),K(C,16),O(V,65535),K(V,16);
                                                C=O(a*j+P(O(a*b+G*j,65535),16),4294967295);
                                                V=nil;
                                                repeat
                                                    G=C%4294967296;
                                                    if G~=G then
                                                        V=0;
                                                        break;
                                                    end;
                                                    V=G-G%1;
                                                until true;
                                                B[x]=V;
                                            end;
                                        else
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]+D;
                                        end;
                                    end;
                                else
                                    if z<67 then
                                        if z~=66 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]>D;
                                        else
                                            o=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        if z>=68 then
                                            if z==69 then
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]~=D;
                                            else
                                                D=B[x];
                                                x-=1;
                                                B[x]=B[x]>=D;
                                            end;
                                        else
                                            B[x]=not B[x];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            else
            end;
            if L==211 then
                while true do
                    z=e[h];
                    if z<19 then
                        if z>=9 then
                            if z<14 then
                                if z<11 then
                                    if z==10 then
                                        x+=1;
                                        B[x]=J[p(Y[h],17)];
                                    else
                                        B[p(Y[h],(O(p(e[h],L,9),127)))]=B[x];
                                        x-=1;
                                    end;
                                else
                                    if z>=12 then
                                        if z~=13 then
                                            h=p(Y[h],(O(p(e[h],54,L),127)));
                                        else
                                            D,N,W=x-1,x-2,B[x];
                                            Z,u=B[D],B[N];
                                            B[x]=Z;
                                            B[D]=u;
                                            B[N]=W;
                                        end;
                                    else
                                        local J,C=B[x];
                                        repeat
                                            local V=J%4294967296;
                                            if V~=V then
                                                C=0;
                                                break;
                                            end;
                                            C=V-V%1;
                                        until true;
                                        B[x]=C;
                                    end;
                                end;
                            else
                                if z>=16 then
                                    if z>=17 then
                                        if z~=18 then
                                            if i then
                                                for J in s,i,nil do
                                                    if i then
                                                        local C=i[J];
                                                        if C then
                                                            C[5]=C;
                                                            C[6]=B[J];
                                                            C[4]=6;
                                                            i[J]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if k then
                                                for J,C in s,k,nil do
                                                    local V=C[6];
                                                    if k then
                                                        local C=k[J];
                                                        if C then
                                                            local a=R(V);
                                                            _(B,J,J+V-1,1,a);
                                                            C[5]=a;
                                                            C[4]=1;
                                                            k[J]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            D=p(Y[h],(O(p(h,e[h]),127)));
                                            W,Z=x-D+1,B[x];
                                            u=Z.n;
                                            Z.n=D+u-1;
                                            _(Z,1,u,D,Z);
                                            _(B,W,x-1,1,Z);
                                            return g(Z,1,Z.n);
                                        else
                                            x-=p(Y[h],(O(p(h,18),127)));
                                        end;
                                    else
                                        local J;
                                        local C=v[h];
                                        if C then
                                            local V=#C/3;
                                            if V>0 then
                                                J={};
                                                local a,G=i,k;
                                                for j=1,V,1 do
                                                    local V=(j-1)*3;
                                                    local b,n=C[V+3],C[V+2];
                                                    if b==1 then
                                                        a=if not a then{}else a;
                                                        local T=a[n];
                                                        if not T then
                                                            T={[4]=n,[5]=B};
                                                            a[n]=T;
                                                        else
                                                        end;
                                                        J[j]=T;
                                                    else
                                                        if b==2 then
                                                            J[j]=B[n];
                                                        else
                                                            if b==3 then
                                                                J[j]=F[n];
                                                            else
                                                                if b==0 then
                                                                    G=if not G then{}else G;
                                                                    local b=G[n];
                                                                    if not b then
                                                                        b={[5]=B,[4]=n,[6]=C[V+1]};
                                                                        G[n]=b;
                                                                    else
                                                                    end;
                                                                    J[j]=b;
                                                                else
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                i,k=a,G;
                                            else
                                            end;
                                        else
                                        end;
                                        N=B[x](J,nil,nil);
                                        m(N,c);
                                        B[x]=N;
                                        D=J;
                                    end;
                                else
                                    if z~=15 then
                                        if i then
                                            for J in s,i,nil do
                                                if i then
                                                    local C=i[J];
                                                    if C then
                                                        C[5]=C;
                                                        C[6]=B[J];
                                                        C[4]=6;
                                                        i[J]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        if k then
                                            for J,C in s,k,nil do
                                                local V=C[6];
                                                if k then
                                                    local C=k[J];
                                                    if C then
                                                        local a,G=J+V,R(V);
                                                        _(B,J,a-1,1,G);
                                                        C[5]=G;
                                                        C[4]=1;
                                                        k[J]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        D=p(Y[h],(O(L,127)));
                                        if D==0 then
                                            return;
                                        end;
                                        return g(B,x-D+1,x);
                                    else
                                        D=B[x];
                                        x+=1;
                                        B[x]=D;
                                    end;
                                end;
                            end;
                        else
                            if z>=4 then
                                if z>=6 then
                                    if z>=7 then
                                        if z==8 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]-D;
                                        else
                                            D=F[p(Y[h],(O(h,127)))];
                                            x+=1;
                                            B[x]=D[5][D[4]];
                                        end;
                                    else
                                        x+=1;
                                        B[x]=y;
                                    end;
                                else
                                    if z~=5 then
                                        D,N=Y[h],p(t,O(K(t,14),262143),(O(K(t,28),15)));
                                        W=D<16384 and 7 or(D<2097152 and 14 or 21);
                                        Z,u=O(D,P(1,W)-1),K(D,W);
                                        e[h]=p(u,30,(O(K(N,7),127)));
                                        Y[h]=p(Z,118,(O(N,127)));
                                        h=h-1;
                                    else
                                        x+=1;
                                        B[x]=l;
                                    end;
                                end;
                            else
                                if z<2 then
                                    if z==1 then
                                     else
                                        t=B[x];
                                        x=x-1;
                                    end;
                                else
                                    if z==3 then
                                        D,N,W=Y[h]+1,p(Y[h+1],(O(p(l,(O(K(l,29),7))),536870911))),Y[h+2];
                                        for J=1,W,1 do
                                            N=O(p(N,(P(N,13))),536870911);
                                            N=p(N,(K(N,13)));
                                            N=O(p(N,(P(N,14))),536870911);
                                            Y[D]=p(Y[D],(O(K(N,0),127)));
                                            e[D]=p(e[D],(O(K(N,7),127)));
                                            D=D+1;
                                        end;
                                        e[h]=1;
                                        h=h+2;
                                    else
                                        D=B[x];
                                        h,x=D,x-1;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if z>=29 then
                            if z<34 then
                                if z<31 then
                                    if z==30 then
                                        D,N,W=Y[h]+1,p(Y[h+1],(O(p(o,(O(K(o,29),7))),536870911))),Y[h+2];
                                        for J=1,W,1 do
                                            N=O(p(N,(P(N,13))),536870911);
                                            N=p(N,(K(N,13)));
                                            N=O(p(N,(P(N,14))),536870911);
                                            Y[D]=p(Y[D],(O(K(N,0),127)));
                                            e[D]=p(e[D],(O(K(N,7),127)));
                                            D=D+1;
                                        end;
                                        e[h]=1;
                                        h=h+2;
                                    else
                                        D=B[x];
                                        x-=1;
                                        local J,C=O(B[x],4294967295),O(D,4294967295);
                                        local V,a,G,o=O(J,65535),K(J,16),O(C,65535),K(C,16);
                                        C=O(V*G+P(O(V*o+a*G,65535),16),4294967295);
                                        V=nil;
                                        repeat
                                            o=C%4294967296;
                                            if o~=o then
                                                V=0;
                                                break;
                                            end;
                                            V=o-o%1;
                                        until true;
                                        B[x]=V;
                                    end;
                                else
                                    if z<32 then
                                        D,N=p(Y[h],(O(e[h],127))),B[x];
                                        x-=1;
                                        W=x-D;
                                        Z,x=S(B[W](g(B,W+1,x))),W+N-1;
                                        _(Z,1,N,W,B);
                                    else
                                        if z==33 then
                                            x+=1;
                                            B[x]=B[p(Y[h],(O(p(61,L),127)))];
                                        else
                                            x+=1;
                                            B[x]=v[h];
                                        end;
                                    end;
                                end;
                            else
                                if z<36 then
                                    if z==35 then
                                        x+=1;
                                        B[x]=Y[h];
                                    else
                                        h,x=if not B[x]then p(Y[h],(O(p(L,e[h]),127)))else h,x-1;
                                    end;
                                else
                                    if z>=37 then
                                        if z~=38 then
                                            D=B[x];
                                            x-=1;
                                            B[x]=B[x]+D;
                                        else
                                            l=B[x];
                                            x=x-1;
                                        end;
                                    else
                                        D=B[x];
                                        x-=1;
                                        B[x]=B[x]//D;
                                    end;
                                end;
                            end;
                        else
                            if z<24 then
                                if z<21 then
                                    if z~=20 then
                                        x+=1;
                                        B[x]=p(Y[h],(O(e[h],127)));
                                    else
                                        D,N,W=Y[h]+1,Y[h+1],Y[h+2];
                                        for J=1,W,1 do
                                            N=O(p(N,(P(N,13))),536870911);
                                            N=p(N,(K(N,13)));
                                            N=O(p(N,(P(N,14))),536870911);
                                            Y[D]=p(Y[D],(O(K(N,0),127)));
                                            e[D]=p(e[D],(O(K(N,7),127)));
                                            D=D+1;
                                        end;
                                        e[h]=1;
                                        h=h+2;
                                    end;
                                else
                                    if z>=22 then
                                        if z==23 then
                                            x+=1;
                                            B[x]=e;
                                        else
                                            x-=1;
                                        end;
                                    else
                                        x+=1;
                                        B[x]=nil;
                                    end;
                                end;
                            else
                                if z<26 then
                                    if z==25 then
                                        D=Y[h];
                                        local J,C,v=K(D,8),O(D,255),y[4];
                                        local V=p(v[J],338268471);
                                        v[J]=V;
                                        J,v=y[7],V+1;
                                        V=H(J,v);
                                        local y,a;
                                        if V<128 then
                                            y,a=V,v+1;
                                        else
                                            local G=H(J,v+1);
                                            if G<128 then
                                                y,a=(V-128)*128+G,v+2;
                                            else
                                                local l=H(J,v+2);
                                                if l<128 then
                                                    y,a=(V-128)*128+(G-128)+l*16384,v+3;
                                                else
                                                    local Z=H(J,v+3);
                                                    y,a=V-128+(G-128)*128+(l-128)*16384+Z%128*2097152+(Z-Z%128)*2097152,v+4;
                                                end;
                                            end;
                                        end;
                                        V,v=C*16843009,a+y;
                                        local G=v-y%4;
                                        for y=a,G-1,4 do
                                            f(J,y,(p(A(J,y),V)));
                                        end;
                                        for y=G,v-1,1 do
                                            U(J,y,(p(H(J,y),C)));
                                        end;
                                        Y[h]=149;
                                        e[h]=1;
                                    else
                                        D=B[x-p(Y[h],(O(p(118,h),127)))];
                                        x+=1;
                                        B[x]=D;
                                    end;
                                else
                                    if z>=27 then
                                        if z~=28 then
                                            x+=1;
                                            B[x]=Y;
                                        else
                                            D,N,W=Y[h]+1,p(Y[h+1],(O(p(t,(O(K(t,29),7))),536870911))),Y[h+2];
                                            for J=1,W,1 do
                                                N=O(p(N,(P(N,13))),536870911);
                                                N=p(N,(K(N,13)));
                                                N=O(p(N,(P(N,14))),536870911);
                                                Y[D]=p(Y[D],(O(K(N,0),127)));
                                                e[D]=p(e[D],(O(K(N,7),127)));
                                                D=D+1;
                                            end;
                                            e[h]=1;
                                            h=h+2;
                                        end;
                                    else
                                        x+=1;
                                        B[x]=t;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    h=h+1;
                end;
            end;
        end;
    end;
end,[50]=buffer.writei16,[4]=coroutine.resume,[56]=function(J,C,C,C,C,C)
    return function(C,v)
        local v=C[1];
        return function(C,y)
            local N=C[13];
            for N=1,y,2 do
                for y=1,32,4 do
                    local V,a=y-1;
                    local a,e=J:K6(v,V),y+1-1;
                    N,V=J:K6(v,e),y+2-1;
                    local Y,G=J:K6(v,V),y+3-1;
                    local V,l,Z,D=J:K6(v,G),C[a],C[N],C[Y];
                    e=C[V];
                    l=(l+Z)%4294967296;
                    y=J[29](e,l);
                    e=J[74](J[33](y,16),(J[12](y,16)))%4294967296;
                    D=(D+e)%4294967296;
                    y=J[29](Z,D);
                    Z=J[74](J[33](y,12),(J[12](y,20)))%4294967296;
                    l=J[88](l+Z,4294967295);
                    y=J[29](e,l);
                    e=J[74](J[33](y,8),(J[12](y,24)))%4294967296;
                    D=(D+e)%4294967296;
                    y=J[29](Z,D);
                    Z=J[74](J[33](y,7),(J[12](y,25)))%4294967296;
                    C[a]=l;
                    C[N]=Z;
                    C[Y]=D;
                    C[V]=e;
                end;
            end;
        end;
    end;
end,t=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if N<=82 then
        if N<=81 then
            return 150,Z,y,l,J[95](G,2+l),a,V,C;
        else
            local D=J[95](G,l+2);
            return D<128 and 48 or 92,Z,y,l,Y,a,V,D;
        end;elseif N<=83 then
        local N=(y-128)*128;
        return 251,Z,l-128+16384*e+N,3+v,Y,a,V,C;
    else
        local v=a-15233;
        local N,V,a=J[34](v),J[34](v),1+0;
        return 15,{1-a,nil,v+0,Z,a},y,l,Y,N,V,C;
    end;
end,P8=buffer.create(16),t8=function(J,J,C)
    local v,y,N=C[1],C[5],C[2];
    local V,a=v+y,y<=0;
    v,y=V>=N,V<=N;
    N=a and v or not a and y;
    C[1]=V;
    if N then
        return 22,V;
    else
        return 35,J;
    end;
end,V=function(J,C,v,y,N,V,a,e,Y,G)
    if Y<=13 then
        if Y<=12 then
            local l=128*(G-128)+V;
            return 138,2+v,C,l,a,N;
        else
            return 141,v,1,G,a,N;
        end;elseif Y<=14 then
        local V=J[95](y,1+v);
        return 128>V and 246 or 82,v,C,G,V,N;
    else
        local J,y,V=e[1],e[5],e[3];
        local Y,l=J+y,y<=0;
        J,y=Y>=V,Y<=V;
        V=l and J or not l and y;
        e[1]=Y;
        if V then
            return 40,v,C,G,a,Y;
        else
            return 88,v,C,G,a,N;
        end;
    end;
end,E8=function(J,C,v,y,N,V)
    local a=J[95](C,3+v);
    local J,C,e,Y,G=V-128,(y-128)*128,16384*(N-128),2097152*(a%128),a%128;
    y=2097152*(a-G);
    N=C+(e+(Y+J))+y;
    return 18,4+v,N;
end,f8=function(J,C,v,y,N,V,a,e)
    if e<=187 then
        if e<=186 then
            local Y=J[95](C,v+1);
            return not not(Y>=128)and 127 or 134,v,a,Y,V;
        else
            local Y=J[95](C,1+v);
            return not(Y<128)and 29 or 175,v,a,N,Y;
        end;elseif e<=188 then
        local J=128*(a-128)+y;
        return 101,v+2,J,N,V;
    else
        return 164,1+v,a,N,V;
    end;
end,[67]=bit32.rrotate,w8=function(J,C,v,y,N,V,a,e,Y)
    if y<=204 then
        if y<=203 then
            return 52,N,1+a,V,Y,v;
        else
            local G,l=(Y-128)*128,v-128;
            local Z=G+(16384*C+l);
            return 205,N,a+3,V,Z,v;
        end;elseif y<=205 then
        local C=Y-15233;
        local y,G,l=J[34](C),J[34](C),1+0;
        return 98,{1-l,nil,C+0,l,N},a,V,y,G;
    else
        local C=J[95](e,a+1);
        return not(C>=128)and 26 or 234,N,a,C,Y,v;
    end;
end,[95]=buffer.readu8,a=function(J,C,v,y,N,V,a,e,Y)
    if V<=135 then
        if V<=134 then
            local G=N+128*(v-128);
            return 97,y,e+2,C,a,G;
        else
            return 73,y+128*(Y-128),2+e,C,a,v;
        end;elseif V<=136 then
        local N=J[95](y,1);
        return not not(128<=N)and 21 or 193,y,e,N,a,v;
    else
        local N=J[95](y,1+e);
        return not not(128<=N)and 230 or 18,y,e,C,N,v;
    end;
end,g8=function(J,C,v,y,N,V,a,e,Y,G)
    if G<=183 then
        if G<=182 then
            local l=128*(v-128)+Y;
            return 46,N,2+a,l,Y,C;
        else
            local l=J[95](e,a);
            return not(l<128)and 147 or 233,N,a,v,l,C;
        end;elseif G<=184 then
        local G=J[95](e,3+y);
        local l,Z,D,o,i=N-128,128*(a-128),16384*(V-128),G%128*2097152,2097152*(G-G%128);
        return 33,o+D+(i+l+Z),y+4,v,Y,C;
    else
        local C=J[95](e,a);
        return not not(128<=C)and 132 or 225,N,a,v,Y,C;
    end;
end,[34]=table.create,W8=function(J,C,v,y,N,V)
    if V<=22 then
        local V=v-42870;
        local a=J[34](V);
        C[4]=a;
        local J=1+0;
        return 23,{nil,1-J,J,V+0,N},a,y;
    else
        local J,C,V=N[2],N[3],N[4];
        local a,e=J+C,C<=0;
        C,J=a>=V,a<=V;
        V=e and C or not e and J;
        N[2]=a;
        if V then
            return 19,N,v,a;
        else
            return 9,N,v,y;
        end;
    end;
end,[72]=buffer.readstring,[116]=coroutine.running,o=function(J,C,v,y,N,V,a)
    if V<=89 then
        local V=J[95](y,N+3);
        local J,y,e,Y,G=C-128,(a-128)*128,(v-128)*16384,V%128*2097152,V%128;
        local v=2097152*(V-G);
        V=Y+(e+y)+(v+J);
        return 160,N+4,V;
    else
        return not(N==0)and 252 or 250,N,C;
    end;
end,n=function(J,C,v,y,N,V,a,e,Y,G,l)
    if v<=147 then
        if v<=146 then
            local Z,D,o=(G-128)*128,C-128,16384*N;
            local C=D+Z+o;
            return 160,a,3+l,C,V,e,Y;
        else
            local C=J[95](y,1+l);
            return not(C>=128)and 223 or 39,a,l,G,C,e,Y;
        end;elseif v<=148 then
        local C=e-15233;
        local v,N,Z=J[34](C),J[34](C),1+0;
        local D=1-Z;
        return 232,{a,C+0,Z,nil,D},l,G,V,v,N;
    else
        local C=J[95](y,l);
        return not(128>C)and 206 or 53,a,l,C,V,e,Y;
    end;
end,C8=function(J,C,v,y,N,V,a,e,Y,G,...)
    if Y<=28 then
        if Y<=27 then
            return 29,v,a,1+N,G,V,y,C;
        else
            local l=v[1];
            J.K=...;
            local Z,D=J.K,J[11];
            local o=J[95](Z,D);
            return o<128 and 27 or 17,l,Z,D,{},o,y,C;
        end;elseif Y<=29 then
        local l,Z=J[95](a,N),N+1;
        G[6]=l~=0;
        l=J[95](a,Z);
        return not not(l>=128)and 21 or 24,v,a,Z,G,V,l,C;elseif Y<=30 then
        local Y=J[95](a,2+N);
        return not(Y<128)and 15 or 18,v,a,N,G,V,y,Y;
    else
        y[C]=e;
        return 23,v,a,N,G,V,y,C;
    end;
end,[108]=function(J,C,v,y,N,V,a,e,e,Y,G,l,Z,D,o)
    local i,j,t,W,b,u,k,n,T,c,z,B,h,F,x,R,p=J[10],J[111],J[34],J[29],J[95],J[101],J[82],J[92],J[12],J[88],J[33],J[76],J[62],J[25],J[97],J[36],J.g6;
    local function O(S,g,g)
        local g,_,P,K,H,f,A,U,m,s,d,E,L,Q,q,w,I=i,j,t,W,b,u,k,n,T,c,z,B,h,F,x,R,p;
        local function i(...)
            local j,t=e;
            local e,W,b=o,66194000,3568877548;
            local o=g();
            local u;
            local k=P;
            local n,T,c,z,B,h,F,x,R,p,g,P,M,X=k(D),L,w,Q,K,H,f,A,U,m,s,d,E,q;
            local D,K,H,f,A=_(function(...)
                local _,U,m,s,d,E,L;
                local Q,q,w=e==193;
                if Q then
                    while true do
                        local r=Y[j];
                        local J2=r>=28;
                        if J2 then
                            local J2=r<42;
                            if J2 then
                                local J2=r>=35;
                                if J2 then
                                    local J2=r>=38;
                                    if J2 then
                                        local J2=r>=40;
                                        if J2 then
                                            local J2=r~=41;
                                            if J2 then
                                                n[N[j]]=n[v[j]]-n[V[j]];
                                            else
                                                n[V[j]]=n[N[j]][y[j]];
                                            end;
                                        else
                                            local J2=r~=39;
                                            if J2 then
                                                local J2,C2,v2=N[j],V[j],C[4];
                                                local y2=B(v2[J2],338268471);
                                                v2[J2]=y2;
                                                v2,J2=C[7],y2+1;
                                                y2=h(v2,J2);
                                                local N2,V2;
                                                if y2<128 then
                                                    N2,V2=y2,J2+1;
                                                else
                                                    local a2=h(v2,J2+1);
                                                    if a2<128 then
                                                        N2,V2=(y2-128)*128+a2,J2+2;
                                                    else
                                                        local e2=h(v2,J2+2);
                                                        if e2<128 then
                                                            N2,V2=(y2-128)*128+(a2-128)+e2*16384,J2+3;
                                                        else
                                                            local Y2=h(v2,J2+3);
                                                            N2,V2=y2-128+(a2-128)*128+(e2-128)*16384+Y2%128*2097152+(Y2-Y2%128)*2097152,J2+4;
                                                        end;
                                                    end;
                                                end;
                                                y2,J2=C2*16843009,V2+N2;
                                                local a2=J2-N2%4;
                                                for N2=V2,a2-1,4 do
                                                    F(v2,N2,(B(x(v2,N2),y2)));
                                                end;
                                                for y2=a2,J2-1,1 do
                                                    R(v2,y2,(B(h(v2,y2),C2)));
                                                end;
                                                J2,C2,V2=j,j,j;
                                                N[j]=154;
                                                V[J2]=162;
                                                v[C2]=165;
                                                Y[V2]=16;
                                            else
                                                q,s=v[j]+1,B(V[j],(g(B(b,(g(p(b,29),7))),536870911)));
                                                local J2=j;
                                                for C2=1,N[J2],1 do
                                                    s=g(B(s,(P(s,13))),536870911);
                                                    s=B(s,(p(s,13)));
                                                    s=g(B(s,(P(s,14))),536870911);
                                                    v[q]=B(v[q],(g(p(s,0),127)));
                                                    V[q]=B(V[q],(g(p(s,7),127)));
                                                    N[q]=B(N[q],(g(p(s,14),127)));
                                                    Y[q]=B(Y[q],(g(p(s,21),127)));
                                                    q=q+1;
                                                end;
                                                Y[j]=16;
                                            end;
                                        end;
                                    else
                                        local J2=r>=36;
                                        if J2 then
                                            local J2=r==37;
                                            if J2 then
                                                n[N[j]]=v[j]*n[V[j]];
                                            else
                                                n[v[j]]={};
                                            end;
                                        else
                                            j=n[V[j]];
                                        end;
                                    end;
                                else
                                    local J2=r>=31;
                                    if J2 then
                                        local J2=r>=33;
                                        if J2 then
                                            local J2=r~=34;
                                            if J2 then
                                                n[v[j]]=b;
                                            else
                                                e=V[j];
                                                j=v[j]+1;
                                                break;
                                            end;
                                        else
                                            local J2=r==32;
                                            if J2 then
                                                n[N[j]]=v[j];
                                            else
                                                q,s=N[j]+1,v[j];
                                                local J2=j;
                                                for C2=1,V[J2],1 do
                                                    s=g(B(s,(P(s,13))),536870911);
                                                    s=B(s,(p(s,13)));
                                                    s=g(B(s,(P(s,14))),536870911);
                                                    v[q]=B(v[q],(g(p(s,0),127)));
                                                    V[q]=B(V[q],(g(p(s,7),127)));
                                                    N[q]=B(N[q],(g(p(s,14),127)));
                                                    Y[q]=B(Y[q],(g(p(s,21),127)));
                                                    q=q+1;
                                                end;
                                                Y[j]=16;
                                            end;
                                        end;
                                    else
                                        local J2=r>=29;
                                        if J2 then
                                            local J2=r~=30;
                                            if J2 then
                                                n[N[j]]=n[v[j]]+a[j];
                                            else
                                                b=n[v[j]];
                                            end;
                                        else
                                            local J2=n[v[j]]~=n[V[j]];
                                            if J2 then
                                                j=N[j];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local J2=r<49;
                                if J2 then
                                    local J2=r<45;
                                    if J2 then
                                        local J2=r>=43;
                                        if J2 then
                                            local J2=r~=44;
                                            if J2 then
                                                n[V[j]]=n[v[j]]*N[j];
                                            else
                                                j=v[j];
                                            end;
                                        else
                                            n[N[j]]=V[j]-n[v[j]];
                                        end;
                                    else
                                        local J2=r<47;
                                        if J2 then
                                            local J2=r==46;
                                            if J2 then
                                                n[N[j]]=y[j];
                                            else
                                                n[V[j]][N[j]]=y[j];
                                            end;
                                        else
                                            local J2=r==48;
                                            if J2 then
                                                n[V[j]]=J[N[j]];
                                                n[N[j+1]]=y[j+1];
                                                q,s,w=N[j+2],V[j+2],v[j+2];
                                                _,m,E=q+w-1,q+s,M(n[q](T(n,q+1,q+s)));
                                                z(E,1,w,q,n);
                                                j+=2;
                                            else
                                                q,s,w,_=V[j],v[j],N[j],B(W,g(p(W,14),262143),(g(p(W,28),15)));
                                                m=q<16384 and 7 or(q<2097152 and 14 or 21);
                                                E,U=g(q,P(1,m)-1),p(q,m);
                                                local J2=j;
                                                V[J2]=B(E,126,(g(p(_,7),127)));
                                                J2=j;
                                                v[J2]=B(s,97,(g(_,127)));
                                                J2=j;
                                                N[J2]=B(w,0,(g(p(_,14),127)));
                                                J2=j;
                                                Y[J2]=B(U,95,(g(p(_,21),127)));
                                                j-=1;
                                            end;
                                        end;
                                    end;
                                else
                                    local J2=r>=53;
                                    if J2 then
                                        local J2=r>=55;
                                        if J2 then
                                            local J2=r~=56;
                                            if J2 then
                                                q,s=V[j],n[N[j]];
                                                n[q+1]=s;
                                                n[q]=s[y[j]];
                                            else
                                                n[v[j]]=n[N[j]]+V[j];
                                            end;
                                        else
                                            local J2=r~=54;
                                            if J2 then
                                                n[v[j]]=a[j]+n[N[j]];
                                            else
                                                q=S[N[j]];
                                                n[v[j]]=q[5][q[4]];
                                            end;
                                        end;
                                    else
                                        local J2=r>=51;
                                        if J2 then
                                            local J2=r==52;
                                            if J2 then
                                                n[N[j]]=n[V[j]]-v[j];
                                            else
                                                n[V[j]]=J[N[j]];
                                                n[N[j+1]]=y[j+1];
                                                j+=1;
                                            end;
                                        else
                                            local J2=r==50;
                                            if J2 then
                                                n[V[j]]=W;
                                            else
                                                n[v[j]]=n[V[j]]/l[j];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local J2=r>=14;
                            if J2 then
                                local J2=r<21;
                                if J2 then
                                    local J2=r>=17;
                                    if J2 then
                                        local J2=r>=19;
                                        if J2 then
                                            local J2=r==20;
                                            if J2 then
                                                n[N[j]]=n[V[j]]*n[v[j]];
                                            else
                                                local J2,C2,v2=v[j],n[V[j]],N[j];
                                                local y2,N2=g(C2,4294967295),g(v2,4294967295);
                                                local C2,V2,a2,e2=g(y2,65535),p(y2,16),g(N2,65535),p(N2,16);
                                                v2=g(C2*a2+P(g(C2*e2+V2*a2,65535),16),4294967295);
                                                C2=nil;
                                                repeat
                                                    a2=v2%4294967296;
                                                    if a2~=a2 then
                                                        C2=0;
                                                        break;
                                                    end;
                                                    C2=a2-a2%1;
                                                until true;
                                                n[J2]=C2;
                                            end;
                                        else
                                            local J2=r~=18;
                                            if J2 then
                                                n[V[j]]=n[N[j]]~=n[v[j]];
                                            else
                                                n[V[j]]=n[v[j]]-l[j];
                                            end;
                                        end;
                                    else
                                        local J2=r>=15;
                                        if J2 then
                                            local J2=r~=16;
                                            if J2 then
                                                n[V[j]]=n[N[j]]//n[v[j]];
                                            end;
                                        else
                                            n[v[j]]=n[V[j]];
                                        end;
                                    end;
                                else
                                    local J2=r<24;
                                    if J2 then
                                        local J2=r>=22;
                                        if J2 then
                                            local J2=r~=23;
                                            if J2 then
                                                n[N[j]]=S[v[j]];
                                            else
                                                n[N[j]]=V[j]^n[v[j]];
                                            end;
                                        else
                                            n[V[j]]=n[N[j]]//v[j];
                                        end;
                                    else
                                        local J2=r>=26;
                                        if J2 then
                                            local J2=r==27;
                                            if J2 then
                                                n[N[j]]=n[v[j]]%V[j];
                                            else
                                                n[N[j]]=not n[V[j]];
                                            end;
                                        else
                                            local J2=r~=25;
                                            if J2 then
                                                n[v[j]][n[V[j]]]=l[j];
                                            else
                                                n[V[j]]=v[j]+n[N[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local J2=r<7;
                                if J2 then
                                    local J2=r>=3;
                                    if J2 then
                                        local J2=r>=5;
                                        if J2 then
                                            local J2=r~=6;
                                            if J2 then
                                                n[V[j]]=n[v[j]]+n[N[j]];
                                            else
                                                q,s,w=N[j],V[j],v[j];
                                                _,m,E=q+w-1,q+s,M(n[q](T(n,q+1,q+s)));
                                                z(E,1,w,q,n);
                                            end;
                                        else
                                            local J2=r~=4;
                                            if J2 then
                                                local J2,C2,v2=N[j],y[j],n[V[j]];
                                                local y2,N2=g(C2,4294967295),g(v2,4294967295);
                                                local C2,V2,a2,e2=g(y2,65535),p(y2,16),g(N2,65535),p(N2,16);
                                                v2=g(C2*a2+P(g(C2*e2+V2*a2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    V2=v2%4294967296;
                                                    if V2~=V2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=V2-V2%1;
                                                until true;
                                                n[J2]=N2;
                                            else
                                                n[V[j]]=J[N[j]];
                                            end;
                                        end;
                                    else
                                        local J2=r<1;
                                        if J2 then
                                            n[V[j]]=S[N[j]][y[j]];
                                        else
                                            local J2=r==2;
                                            if J2 then
                                                local J2,C2,v2=N[j],n[V[j]],n[v[j]];
                                                local y2,N2=g(C2,4294967295),g(v2,4294967295);
                                                local V2,a2,e2,Y2=g(y2,65535),p(y2,16),g(N2,65535),p(N2,16);
                                                v2=g(V2*e2+P(g(V2*Y2+a2*e2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    C2=v2%4294967296;
                                                    if C2~=C2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=C2-C2%1;
                                                until true;
                                                n[J2]=N2;
                                            else
                                                W=n[N[j]];
                                            end;
                                        end;
                                    end;
                                else
                                    local J2=r>=10;
                                    if J2 then
                                        local J2=r<12;
                                        if J2 then
                                            local J2=r==11;
                                            if J2 then
                                                n[v[j]]=o[a[j]];
                                            else
                                                local J2,C2,v2=v[j],N[j],n[V[j]];
                                                local y2,N2=g(C2,4294967295),g(v2,4294967295);
                                                local C2,v2,V2,a2=g(y2,65535),p(y2,16),g(N2,65535),p(N2,16);
                                                y2=g(C2*V2+P(g(C2*a2+v2*V2,65535),16),4294967295);
                                                a2=nil;
                                                repeat
                                                    V2=y2%4294967296;
                                                    if V2~=V2 then
                                                        a2=0;
                                                        break;
                                                    end;
                                                    a2=V2-V2%1;
                                                until true;
                                                n[J2]=a2;
                                            end;
                                        else
                                            local J2=r==13;
                                            if J2 then
                                                n[v[j]]=n[N[j]][n[V[j]]];
                                            else
                                                j=if n[N[j]]then v[j]else V[j];
                                            end;
                                        end;
                                    else
                                        local J2=r>=8;
                                        if J2 then
                                            local J2=r~=9;
                                            if J2 then
                                                n[V[j]]=n[N[j]](n[v[j]]);
                                            else
                                                q,s=v[j]+1,B(V[j],(g(B(W,(g(p(W,29),7))),536870911)));
                                                local r=j;
                                                for J2=1,N[r],1 do
                                                    s=g(B(s,(P(s,13))),536870911);
                                                    s=B(s,(p(s,13)));
                                                    s=g(B(s,(P(s,14))),536870911);
                                                    v[q]=B(v[q],(g(p(s,0),127)));
                                                    V[q]=B(V[q],(g(p(s,7),127)));
                                                    N[q]=B(N[q],(g(p(s,14),127)));
                                                    Y[q]=B(Y[q],(g(p(s,21),127)));
                                                    q=q+1;
                                                end;
                                                Y[j]=16;
                                            end;
                                        else
                                            local r,J2,C2=v[j],n[V[j]];
                                            repeat
                                                local v2=J2%4294967296;
                                                if v2~=v2 then
                                                    C2=0;
                                                    break;
                                                end;
                                                C2=v2-v2%1;
                                            until true;
                                            n[r]=C2;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        j+=1;
                    end;
                else
                end;
                Q=e==226;
                if Q then
                    while true do
                        local r=V[j];
                        local J2=r>=21;
                        if J2 then
                            local J2=r<32;
                            if J2 then
                                local J2=r>=26;
                                if J2 then
                                    local J2=r<29;
                                    if J2 then
                                        local J2=r<27;
                                        if J2 then
                                            n[Y[j]]=N[j];
                                        else
                                            local J2=r~=28;
                                            if J2 then
                                                n[N[j]]=n[v[j]]+Y[j];
                                            else
                                                n[N[j]]=Z[j];
                                            end;
                                        end;
                                    else
                                        local J2=r>=30;
                                        if J2 then
                                            local J2=r==31;
                                            if J2 then
                                                q=S[N[j]];
                                                n[Y[j]]=q[5][q[4]];
                                            else
                                                j=n[N[j]];
                                            end;
                                        else
                                            n[Y[j]]=J[N[j]];
                                            n[N[j+1]]=Z[j+1];
                                            q=v[j+2];
                                            s,w,_=n[q],n[q+1],n[q+2];
                                            n[q]=s(w,_);
                                            j+=2;
                                        end;
                                    end;
                                else
                                    local J2=r<23;
                                    if J2 then
                                        local J2=r==22;
                                        if J2 then
                                            n[v[j]]=n[N[j]]~=Z[j];
                                        else
                                            q=v[j];
                                            s,w,_=n[q],n[q+1],n[q+2];
                                            n[q]=s(w,_);
                                        end;
                                    else
                                        local J2=r<24;
                                        if J2 then
                                            local J2=n[N[j]]==y[j];
                                            if J2 then
                                                j=Y[j];
                                            end;
                                        else
                                            local J2=r==25;
                                            if J2 then
                                                n[v[j]]=n[N[j]];
                                            else
                                                local J2=n[Y[j]]~=l[j];
                                                if J2 then
                                                    j=v[j];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local l=r>=37;
                                if l then
                                    local l=r<40;
                                    if l then
                                        local l=r>=38;
                                        if l then
                                            local l=r~=39;
                                            if l then
                                                n[Y[j]]=n[N[j]](n[v[j]]);
                                            else
                                                local l,J2,C2=N[j],n[Y[j]];
                                                repeat
                                                    local v2=J2%4294967296;
                                                    if v2~=v2 then
                                                        C2=0;
                                                        break;
                                                    end;
                                                    C2=v2-v2%1;
                                                until true;
                                                n[l]=C2;
                                            end;
                                        else
                                            local l,J2,C2=Y[j],v[j],n[N[j]];
                                            local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                            local J2,C2,N2,V2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                            v2=g(J2*N2+P(g(J2*V2+C2*N2,65535),16),4294967295);
                                            C2=nil;
                                            repeat
                                                y2=v2%4294967296;
                                                if y2~=y2 then
                                                    C2=0;
                                                    break;
                                                end;
                                                C2=y2-y2%1;
                                            until true;
                                            n[l]=C2;
                                        end;
                                    else
                                        local l=r<41;
                                        if l then
                                            n[v[j]]=Z[j]+n[N[j]];
                                        else
                                            local l=r==42;
                                            if l then
                                                n[Y[j]]=v[j]-n[N[j]];
                                            else
                                                n[v[j]]=n[Y[j]]+n[N[j]];
                                            end;
                                        end;
                                    end;
                                else
                                    local l=r>=34;
                                    if l then
                                        local l=r>=35;
                                        if l then
                                            local l=r==36;
                                            if l then
                                                n[Y[j]]=not n[v[j]];
                                            else
                                                q,s,w,_=N[j],Y[j],B(W,g(p(W,14),262143),(g(p(W,28),15))),v[j];
                                                m=_<16384 and 7 or(_<2097152 and 14 or 21);
                                                E,U=g(_,P(1,m)-1),p(_,m);
                                                local l=j;
                                                N[l]=B(q,35,(g(w,127)));
                                                l=j;
                                                V[l]=B(U,61,(g(p(w,21),127)));
                                                l=j;
                                                Y[l]=B(s,110,(g(p(w,14),127)));
                                                l=j;
                                                v[l]=B(E,76,(g(p(w,7),127)));
                                                j-=1;
                                            end;
                                        else
                                            n[v[j]]=n[N[j]]*Y[j];
                                        end;
                                    else
                                        local l=r==33;
                                        if l then
                                            n[Y[j]]=n[N[j]]/y[j];
                                        else
                                            local l,J2,C2=Y[j],n[v[j]],N[j];
                                            local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                            local N2,V2,a2,e2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                            C2=g(N2*a2+P(g(N2*e2+V2*a2,65535),16),4294967295);
                                            J2=nil;
                                            repeat
                                                y2=C2%4294967296;
                                                if y2~=y2 then
                                                    J2=0;
                                                    break;
                                                end;
                                                J2=y2-y2%1;
                                            until true;
                                            n[l]=J2;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local l=r<10;
                            if l then
                                local l=r<5;
                                if l then
                                    local l=r<2;
                                    if l then
                                        local l=r==1;
                                        if l then
                                            n[N[j]]=b;
                                        else
                                            n[N[j]]=n[Y[j]]+y[j];
                                        end;
                                    else
                                        local l=r>=3;
                                        if l then
                                            local l=r==4;
                                            if l then
                                                n[Y[j]]=J[N[j]];
                                            else
                                                n[v[j]]=n[Y[j]]-n[N[j]];
                                            end;
                                        else
                                            n[N[j]]=n[Y[j]]*n[v[j]];
                                        end;
                                    end;
                                else
                                    local l=r>=7;
                                    if l then
                                        local l=r<8;
                                        if l then
                                            local l,J2,C2=v[j],Z[j],n[N[j]];
                                            local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                            local J2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                            y2=g(J2*V2+P(g(J2*a2+N2*V2,65535),16),4294967295);
                                            N2=nil;
                                            repeat
                                                C2=y2%4294967296;
                                                if C2~=C2 then
                                                    N2=0;
                                                    break;
                                                end;
                                                N2=C2-C2%1;
                                            until true;
                                            n[l]=N2;
                                        else
                                            local l=r==9;
                                            if l then
                                                n[N[j]]=n[Y[j]]-v[j];
                                            else
                                                W=n[Y[j]];
                                            end;
                                        end;
                                    else
                                        local l=r~=6;
                                        if l then
                                            b=n[N[j]];
                                        else
                                            n[Y[j]]=J[N[j]];
                                            n[N[j+1]]=Z[j+1];
                                            j+=1;
                                        end;
                                    end;
                                end;
                            else
                                local l=r<15;
                                if l then
                                    local l=r<12;
                                    if l then
                                        local l=r~=11;
                                        if l then
                                            n[v[j]]=n[Y[j]]//N[j];
                                        else
                                            n[v[j]]=W;
                                        end;
                                    else
                                        local l=r<13;
                                        if l then
                                            q=Y[j];
                                            s,w,_,m=n[q],n[q+1],n[q+2],n[q+3];
                                            n[q]=s(w,_,m);
                                        else
                                            local l=r==14;
                                            if l then
                                                n[Y[j]]=N[j]+n[v[j]];
                                            else
                                                e=N[j];
                                                j=Y[j]+1;
                                                break;
                                            end;
                                        end;
                                    end;
                                else
                                    local l=r<18;
                                    if l then
                                        local l=r<16;
                                        if l then
                                            n[v[j]]=N[j]^n[Y[j]];
                                        else
                                            local l=r~=17;
                                            if l then
                                                n[Y[j]]=n[v[j]]//n[N[j]];
                                            else
                                                j=Y[j];
                                            end;
                                        end;
                                    else
                                        local l=r>=19;
                                        if l then
                                            local l=r==20;
                                            if l then
                                                j=if n[v[j]]then Y[j]else N[j];
                                            else
                                                n[N[j]]=Y[j]*n[v[j]];
                                            end;
                                        else
                                            n[N[j]]=n[Y[j]]+y[j];
                                            n[Y[j+1]]=J[N[j+1]];
                                            n[N[j+2]]=Z[j+2];
                                            q=v[j+3];
                                            s,w,_=n[q],n[q+1],n[q+2];
                                            n[q]=s(w,_);
                                            j+=3;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        j+=1;
                    end;
                else
                end;
                Q=e==179;
                if Q then
                    while true do
                        local l=N[j];
                        local r=l<34;
                        if r then
                            local r=l<17;
                            if r then
                                local r=l<8;
                                if r then
                                    local r=l>=4;
                                    if r then
                                        local r=l>=6;
                                        if r then
                                            local r=l~=7;
                                            if r then
                                                q,s=v[j],n[Y[j]];
                                                n[q+1]=s;
                                                n[q]=s[a[j]];
                                            else
                                                n[v[j]]=n[Y[j]]//V[j];
                                            end;
                                        else
                                            local r=l==5;
                                            if r then
                                                n[V[j]]=M(n[v[j]](T(n[Y[j]],1,n[Y[j]].n)));
                                            else
                                                n[V[j]]=n[v[j]](n[Y[j]]);
                                            end;
                                        end;
                                    else
                                        local r=l<2;
                                        if r then
                                            local r=l==1;
                                            if r then
                                                e=Y[j];
                                                j=V[j]+1;
                                                break;
                                            else
                                                n[Y[j]]=S[V[j]];
                                            end;
                                        else
                                            local r=l==3;
                                            if r then
                                                n[v[j]]=J[Y[j]];
                                            else
                                                q=V[j];
                                                s,w,_,m=n[q],n[q+1],n[q+2],n[q+3];
                                                n[q]=s(w,_,m);
                                            end;
                                        end;
                                    end;
                                else
                                    local r=l>=12;
                                    if r then
                                        local r=l>=14;
                                        if r then
                                            local r=l>=15;
                                            if r then
                                                local r=l~=16;
                                                if r then
                                                    n[V[j]]=Z[j];
                                                else
                                                    local r,J2,C2=V[j],v[j],C[4];
                                                    local v2=B(C2[r],338268471);
                                                    C2[r]=v2;
                                                    r,C2=C[7],v2+1;
                                                    v2=h(r,C2);
                                                    local y2,N2;
                                                    if v2<128 then
                                                        y2,N2=v2,C2+1;
                                                    else
                                                        local V2=h(r,C2+1);
                                                        if V2<128 then
                                                            y2,N2=(v2-128)*128+V2,C2+2;
                                                        else
                                                            local a2=h(r,C2+2);
                                                            if a2<128 then
                                                                y2,N2=(v2-128)*128+(V2-128)+a2*16384,C2+3;
                                                            else
                                                                local e2=h(r,C2+3);
                                                                y2,N2=v2-128+(V2-128)*128+(a2-128)*16384+e2%128*2097152+(e2-e2%128)*2097152,C2+4;
                                                            end;
                                                        end;
                                                    end;
                                                    v2,C2=J2*16843009,N2+y2;
                                                    local V2=C2-y2%4;
                                                    for a2=N2,V2-1,4 do
                                                        F(r,a2,(B(x(r,a2),v2)));
                                                    end;
                                                    for v2=V2,C2-1,1 do
                                                        R(r,v2,(B(h(r,v2),J2)));
                                                    end;
                                                    V2,y2,J2=j,j,j;
                                                    V[j]=40;
                                                    v[V2]=245;
                                                    Y[y2]=172;
                                                    N[J2]=17;
                                                end;
                                            else
                                                q=S[V[j]];
                                                q[5][q[4]]=y[j];
                                            end;
                                        else
                                            local r=l~=13;
                                            if r then
                                                n[v[j]]=J[Y[j]];
                                                n[V[j+1]]=Y[j+1];
                                                q=V[j+2];
                                                s,w,_=n[q],n[q+1],n[q+2];
                                                n[q]=s(w,_);
                                                j+=2;
                                            else
                                                n[v[j]]=n[Y[j]](T(n[V[j]],1,n[V[j]].n));
                                            end;
                                        end;
                                    else
                                        local r=l<10;
                                        if r then
                                            local r=l~=9;
                                            if r then
                                                local r,J2,C2=V[j],v[j],Y[j];
                                                local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                                local C2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                                y2=g(C2*V2+P(g(C2*a2+N2*V2,65535),16),4294967295);
                                                V2=nil;
                                                repeat
                                                    J2=y2%4294967296;
                                                    if J2~=J2 then
                                                        V2=0;
                                                        break;
                                                    end;
                                                    V2=J2-J2%1;
                                                until true;
                                                n[r]=V2;
                                            else
                                                local r,J2,C2=Y[j],y[j],V[j];
                                                local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                                local C2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                                y2=g(C2*V2+P(g(C2*a2+N2*V2,65535),16),4294967295);
                                                v2=nil;
                                                repeat
                                                    J2=y2%4294967296;
                                                    if J2~=J2 then
                                                        v2=0;
                                                        break;
                                                    end;
                                                    v2=J2-J2%1;
                                                until true;
                                                n[r]=v2;
                                            end;
                                        else
                                            local r=l==11;
                                            if r then
                                                q,s,w,_=Y[j],B(b,g(p(b,14),262143),(g(p(b,28),15))),v[j],V[j];
                                                m=w<16384 and 7 or(w<2097152 and 14 or 21);
                                                E,U=p(w,m),g(w,P(1,m)-1);
                                                local r=j;
                                                V[r]=B(_,112,(g(p(s,14),127)));
                                                r=j;
                                                N[r]=B(E,73,(g(p(s,21),127)));
                                                r=j;
                                                Y[r]=B(q,92,(g(p(s,7),127)));
                                                r=j;
                                                v[r]=B(U,27,(g(s,127)));
                                                j-=1;
                                            else
                                                n[v[j]]=o[a[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local r=l<25;
                                if r then
                                    local r=l<21;
                                    if r then
                                        local r=l>=19;
                                        if r then
                                            local r=l~=20;
                                            if r then
                                                q,s,w=V[j],v[j],Y[j];
                                                _,m,E=q+w-1,q+s,M(n[q](T(n,q+1,q+s)));
                                                z(E,1,w,q,n);
                                            else
                                                n[Y[j]]=V[j]+n[v[j]];
                                            end;
                                        else
                                            local r=l~=18;
                                            if not(r)then
                                                n[Y[j]]=n[v[j]]+V[j];
                                            end;
                                        end;
                                    else
                                        local r=l<23;
                                        if r then
                                            local r=l==22;
                                            if r then
                                                n[Y[j]]=a[j]..n[v[j]];
                                            else
                                                n[Y[j]]=n[V[j]];
                                            end;
                                        else
                                            local r=l~=24;
                                            if r then
                                                q,s,w,_=B(b,g(p(b,14),262143),(g(p(b,28),15))),Y[j],v[j],V[j];
                                                m=_<2097152 and 7 or 14;
                                                E,U=g(_,P(1,m)-1),p(_,m);
                                                local r=j;
                                                Y[r]=B(s,24,(g(p(q,7),127)));
                                                r=j;
                                                V[r]=B(E,53,(g(p(q,14),127)));
                                                r=j;
                                                v[r]=B(w,127,(g(q,127)));
                                                r=j;
                                                N[r]=B(U,30,(g(p(q,21),127)));
                                                j-=1;
                                            else
                                                local r=n[v[j]]~=Z[j];
                                                if r then
                                                    j=V[j];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    local r=l<29;
                                    if r then
                                        local r=l<27;
                                        if r then
                                            local r=l~=26;
                                            if r then
                                                n[V[j]]=Y[j];
                                            else
                                                n[v[j]]=n[Y[j]]~=n[V[j]];
                                            end;
                                        else
                                            local r=l~=28;
                                            if r then
                                                n[v[j]]=V[j]-n[Y[j]];
                                            else
                                                n[v[j]]=n[V[j]]-Y[j];
                                            end;
                                        end;
                                    else
                                        local r=l>=31;
                                        if r then
                                            local r=l>=32;
                                            if r then
                                                local r=l~=33;
                                                if r then
                                                    n[V[j]]=n[v[j]]();
                                                else
                                                    n[Y[j]]=not n[v[j]];
                                                end;
                                            else
                                                local r,J2,C2=v[j],Z[j],a[j];
                                                local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                                local C2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                                v2=g(C2*V2+P(g(C2*a2+N2*V2,65535),16),4294967295);
                                                C2=nil;
                                                repeat
                                                    J2=v2%4294967296;
                                                    if J2~=J2 then
                                                        C2=0;
                                                        break;
                                                    end;
                                                    C2=J2-J2%1;
                                                until true;
                                                n[r]=C2;
                                            end;
                                        else
                                            local r=l~=30;
                                            if r then
                                                j=Y[j];
                                            else
                                                q,s,w=Y[j],V[j],v[j];
                                                _=q+s;
                                                m=n[_];
                                                E=m.n;
                                                U=s+E-1;
                                                m.n=U;
                                                z(m,1,E,s,m);
                                                z(n,q+1,_-1,1,m);
                                                n[q]=M(n[q](T(m,1,m.n)));
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local r=l>=51;
                            if r then
                                local r=l<60;
                                if r then
                                    local r=l>=55;
                                    if r then
                                        local r=l>=57;
                                        if r then
                                            local r=l>=58;
                                            if r then
                                                local r=l==59;
                                                if r then
                                                    n[Y[j]]=n[v[j]](a[j]);
                                                else
                                                    n[V[j]]=v[j]^n[Y[j]];
                                                end;
                                            else
                                                W=n[V[j]];
                                            end;
                                        else
                                            local r=l==56;
                                            if r then
                                                local r,J2,C2=Y[j],n[v[j]];
                                                repeat
                                                    local v2=J2%4294967296;
                                                    if v2~=v2 then
                                                        C2=0;
                                                        break;
                                                    end;
                                                    C2=v2-v2%1;
                                                until true;
                                                n[r]=C2;
                                            else
                                                n[Y[j]](n[v[j]]);
                                            end;
                                        end;
                                    else
                                        local r=l>=53;
                                        if r then
                                            local r=l==54;
                                            if r then
                                                n[Y[j]]=V[j]*n[v[j]];
                                            else
                                                q=V[j];
                                                s,w,_=n[q],n[q+1],n[q+2];
                                                n[q]=s(w,_);
                                            end;
                                        else
                                            local r=l==52;
                                            if r then
                                                n[v[j]]=n[Y[j]]*n[V[j]];
                                            else
                                                local r=n[v[j]]~=V[j];
                                                if r then
                                                    j=Y[j];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    local r=l>=64;
                                    if r then
                                        local r=l>=66;
                                        if r then
                                            local r=l<67;
                                            if r then
                                                local r,J2,C2=Y[j],V[j],n[v[j]];
                                                local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                                local C2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                                J2=g(C2*V2+P(g(C2*a2+N2*V2,65535),16),4294967295);
                                                y2=nil;
                                                repeat
                                                    V2=J2%4294967296;
                                                    if V2~=V2 then
                                                        y2=0;
                                                        break;
                                                    end;
                                                    y2=V2-V2%1;
                                                until true;
                                                n[r]=y2;
                                            else
                                                local r=l==68;
                                                if r then
                                                    n[V[j]](n[Y[j]],n[v[j]]);
                                                else
                                                    n[v[j]]=n[Y[j]]~=a[j];
                                                end;
                                            end;
                                        else
                                            local r=l~=65;
                                            if r then
                                                n[Y[j]]=W;
                                            else
                                                n[V[j]]=n[Y[j]]~=v[j];
                                            end;
                                        end;
                                    else
                                        local r=l>=62;
                                        if r then
                                            local r=l~=63;
                                            if r then
                                                n[v[j]]=n[V[j]]+n[Y[j]];
                                            else
                                                n[v[j]]=#n[V[j]];
                                            end;
                                        else
                                            local r=l==61;
                                            if r then
                                                local r=not(y[j]<a[j]);
                                                if r then
                                                    j=Y[j];
                                                end;
                                            else
                                                j=n[v[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local r=l<42;
                                if r then
                                    local r=l>=38;
                                    if r then
                                        local r=l>=40;
                                        if r then
                                            local r=l==41;
                                            if r then
                                                n[v[j]]=b;
                                            else
                                                local r,J2,C2=Y[j],a[j],n[v[j]];
                                                local v2,y2=g(J2,4294967295),g(C2,4294967295);
                                                local C2,N2,V2,a2=g(v2,65535),p(v2,16),g(y2,65535),p(y2,16);
                                                v2=g(C2*V2+P(g(C2*a2+N2*V2,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    a2=v2%4294967296;
                                                    if a2~=a2 then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=a2-a2%1;
                                                until true;
                                                n[r]=J2;
                                            end;
                                        else
                                            local r=l~=39;
                                            if r then
                                                n[V[j]]=n[v[j]][Z[j]];
                                            else
                                                n[v[j]]=n[Y[j]]*V[j];
                                            end;
                                        end;
                                    else
                                        local r=l<36;
                                        if r then
                                            local r=l~=35;
                                            if r then
                                                n[v[j]]=n[V[j]]//n[Y[j]];
                                            else
                                                n[v[j]]=n[V[j]]/Z[j];
                                            end;
                                        else
                                            local r=l~=37;
                                            if r then
                                                n[V[j]]=n[v[j]]==Z[j];
                                            else
                                                j=if n[V[j]]then Y[j]else v[j];
                                            end;
                                        end;
                                    end;
                                else
                                    local r=l>=46;
                                    if r then
                                        local r=l<48;
                                        if r then
                                            local r=l==47;
                                            if r then
                                                n[Y[j]]=n[v[j]]-n[V[j]];
                                            else
                                                n[Y[j]]=S[V[j]][y[j]];
                                            end;
                                        else
                                            local r=l>=49;
                                            if r then
                                                local r=l==50;
                                                if r then
                                                    n[v[j]]=n[Y[j]]+a[j];
                                                else
                                                    n[Y[j]]=y[j]+n[V[j]];
                                                end;
                                            else
                                                q=S[Y[j]];
                                                n[v[j]]=q[5][q[4]];
                                            end;
                                        end;
                                    else
                                        local r=l<44;
                                        if r then
                                            local r=l~=43;
                                            if r then
                                                q,s,w=V[j],Y[j],v[j];
                                                _,m=q+w-1,q+s;
                                                E=n[m];
                                                U=E.n;
                                                d=s+U-1;
                                                E.n=d;
                                                z(E,1,U,s,E);
                                                z(n,q+1,m-1,1,E);
                                                L=M(n[q](T(E,1,E.n)));
                                                z(L,1,w,q,n);
                                            else
                                                q,s,w=Y[j],v[j],V[j];
                                                _=q+s;
                                                n[q]=M(n[q](T(n,q+1,_)));
                                            end;
                                        else
                                            local r=l~=45;
                                            if r then
                                                local l;
                                                local r,J2,C2,v2,y2=y[j],t,u;
                                                if r then
                                                    local N2=#r/3;
                                                    if N2>0 then
                                                        l,v2,y2={},J2,C2;
                                                        for V2=1,N2,1 do
                                                            local N2=(V2-1)*3;
                                                            local a2,e2=r[N2+3],r[N2+2];
                                                            if a2==1 then
                                                                v2=if not v2 then{}else v2;
                                                                local Y2=v2[e2];
                                                                if not Y2 then
                                                                    Y2={[4]=e2,[5]=n};
                                                                    v2[e2]=Y2;
                                                                else
                                                                end;
                                                                l[V2]=Y2;
                                                            else
                                                                if a2==2 then
                                                                    l[V2]=n[e2];
                                                                else
                                                                    if a2==3 then
                                                                        l[V2]=S[e2];
                                                                    else
                                                                        if a2==0 then
                                                                            y2=if not y2 then{}else y2;
                                                                            local a2=y2[e2];
                                                                            if not a2 then
                                                                                a2={[5]=n,[4]=e2,[6]=r[N2+1]};
                                                                                y2[e2]=a2;
                                                                            else
                                                                            end;
                                                                            l[V2]=a2;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        v2,y2=J2,C2;
                                                    end;
                                                else
                                                    v2,y2=J2,C2;
                                                end;
                                                t,u=v2,y2;
                                                s=a[j](l,nil,nil);
                                                X(s,o);
                                                n[Y[j]]=s;
                                                q=l;
                                            else
                                                b=n[v[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        j+=1;
                    end;
                else
                end;
                Q=e==15;
                if Q then
                    while true do
                        L=N[j];
                        d=L<28;
                        if d then
                            local e=L>=14;
                            if e then
                                local e=L>=21;
                                if e then
                                    local e=L<24;
                                    if e then
                                        local e=L>=22;
                                        if e then
                                            local e=L==23;
                                            if e then
                                                n[Y[j]]=n[V[j]];
                                            else
                                                n[Y[j]]=v[j];
                                            end;
                                        else
                                            q,s=Y[j],n[v[j]];
                                            n[q+1]=s;
                                            n[q]=s[a[j]];
                                        end;
                                    else
                                        local e=L<26;
                                        if e then
                                            local e=L~=25;
                                            if e then
                                                n[v[j]]=Y;
                                            else
                                                j=if n[V[j]]then v[j]else Y[j];
                                            end;
                                        else
                                            local e=L==27;
                                            if e then
                                                n[v[j]]=n[V[j]]*Y[j];
                                            else
                                                b=n[V[j]];
                                            end;
                                        end;
                                    end;
                                else
                                    local e=L<17;
                                    if e then
                                        local e=L<15;
                                        if e then
                                            n[Y[j]]=not n[V[j]];
                                        else
                                            local e=L~=16;
                                            if e then
                                                n[v[j]]=n[V[j]]-Y[j];
                                            else
                                                n[v[j]]=n[V[j]]-n[Y[j]];
                                            end;
                                        end;
                                    else
                                        local e=L<19;
                                        if e then
                                            local e=L==18;
                                            if e then
                                                local e,l,d=V[j],v[j],n[Y[j]];
                                                local Q,r=g(l,4294967295),g(d,4294967295);
                                                local l,d,J2,C2=g(Q,65535),p(Q,16),g(r,65535),p(r,16);
                                                Q=g(l*J2+P(g(l*C2+d*J2,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    r=Q%4294967296;
                                                    if r~=r then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=r-r%1;
                                                until true;
                                                n[e]=J2;
                                            else
                                                n[Y[j]]=o[a[j]];
                                            end;
                                        else
                                            local e=L~=20;
                                            if e then
                                                n[v[j]]=S[V[j]];
                                            else
                                                q,s,w,_=v[j],B(W,g(p(W,14),262143),(g(p(W,28),15))),V[j],Y[j];
                                                m=q<16384 and 7 or(q<2097152 and 14 or 21);
                                                E,U=p(q,m),g(q,P(1,m)-1);
                                                local e=j;
                                                N[e]=B(E,82,(g(p(s,21),127)));
                                                e=j;
                                                V[e]=B(w,86,(g(s,127)));
                                                e=j;
                                                v[e]=B(U,15,(g(p(s,7),127)));
                                                e=j;
                                                Y[e]=B(_,34,(g(p(s,14),127)));
                                                j-=1;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                local e=L<7;
                                if e then
                                    local e=L<3;
                                    if e then
                                        local e=L>=1;
                                        if e then
                                            local e=L~=2;
                                            if e then
                                                q,s=V[j]+1,B(v[j],(g(B(b,(g(p(b,29),7))),536870911)));
                                                local e=j;
                                                for l=1,Y[e],1 do
                                                    s=g(B(s,(P(s,13))),536870911);
                                                    s=B(s,(p(s,13)));
                                                    s=g(B(s,(P(s,14))),536870911);
                                                    V[q]=B(V[q],(g(p(s,0),127)));
                                                    v[q]=B(v[q],(g(p(s,7),127)));
                                                    Y[q]=B(Y[q],(g(p(s,14),127)));
                                                    N[q]=B(N[q],(g(p(s,21),127)));
                                                    q=q+1;
                                                end;
                                                N[j]=42;
                                            else
                                                n[V[j]](n[Y[j]]);
                                            end;
                                        else
                                            local e,l=t,V[j];
                                            if e then
                                                local U=e[l];
                                                if U then
                                                    U[5]=U;
                                                    U[6]=n[l];
                                                    U[4]=6;
                                                    e[l]=nil;
                                                end;
                                            end;
                                        end;
                                    else
                                        local e=L>=5;
                                        if e then
                                            local e=L==6;
                                            if e then
                                                local e,l,U=V[j],y[j],n[Y[j]];
                                                local d,Q=g(l,4294967295),g(U,4294967295);
                                                local l,U,r,J2=g(d,65535),p(d,16),g(Q,65535),p(Q,16);
                                                Q=g(l*r+P(g(l*J2+U*r,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    l=Q%4294967296;
                                                    if l~=l then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=l-l%1;
                                                until true;
                                                n[e]=J2;
                                            else
                                                n[v[j]]=W;
                                            end;
                                        else
                                            local e=L==4;
                                            if e then
                                                n[v[j]]=n[Y[j]]+n[V[j]];
                                            else
                                                n[V[j]]=b;
                                            end;
                                        end;
                                    end;
                                else
                                    local e=L>=10;
                                    if e then
                                        local e=L>=12;
                                        if e then
                                            local e=L~=13;
                                            if e then
                                                local e,l,b=v[j],V[j],C[4];
                                                local U=B(b[e],338268471);
                                                b[e]=U;
                                                e,b=C[7],U+1;
                                                U=h(e,b);
                                                local d,Q;
                                                if U<128 then
                                                    d,Q=U,b+1;
                                                else
                                                    local r=h(e,b+1);
                                                    if r<128 then
                                                        d,Q=(U-128)*128+r,b+2;
                                                    else
                                                        local J2=h(e,b+2);
                                                        if J2<128 then
                                                            d,Q=(U-128)*128+(r-128)+J2*16384,b+3;
                                                        else
                                                            local C2=h(e,b+3);
                                                            d,Q=U-128+(r-128)*128+(J2-128)*16384+C2%128*2097152+(C2-C2%128)*2097152,b+4;
                                                        end;
                                                    end;
                                                end;
                                                U,b=l*16843009,Q+d;
                                                local r=b-d%4;
                                                for d=Q,r-1,4 do
                                                    F(e,d,(B(x(e,d),U)));
                                                end;
                                                for F=r,b-1,1 do
                                                    R(e,F,(B(h(e,F),l)));
                                                end;
                                                Q,l,b=j,j,j;
                                                v[j]=242;
                                                V[Q]=37;
                                                Y[l]=134;
                                                N[b]=42;
                                            else
                                                q=S[V[j]];
                                                n[v[j]]=q[5][q[4]];
                                                n[v[j+1]](Z[j+1]);
                                                n[v[j+2]]=C;
                                                n[v[j+3]]=N;
                                                n[v[j+4]]=v;
                                                j+=4;
                                            end;
                                        else
                                            local e=L==11;
                                            if e then
                                                n[V[j]]=n[v[j]]+Z[j];
                                            else
                                                n[v[j]]=n[V[j]][Z[j]];
                                            end;
                                        end;
                                    else
                                        local e=L<8;
                                        if e then
                                            n[V[j]]=n[v[j]](n[Y[j]]);
                                        else
                                            local e=L~=9;
                                            if e then
                                                local e,l=v[j],j;
                                                for b=e,Y[l],1 do
                                                    n[b]=nil;
                                                end;
                                            else
                                                n[Y[j]]=n[v[j]]~=a[j];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local e=L>=42;
                            if e then
                                local e=L<49;
                                if e then
                                    local e=L>=45;
                                    if e then
                                        local e=L<47;
                                        if e then
                                            local e=L==46;
                                            if e then
                                                n[v[j]]=n[Y[j]]*n[V[j]];
                                            else
                                                n[Y[j]]=V[j]*n[v[j]];
                                            end;
                                        else
                                            local e=L~=48;
                                            if e then
                                                n[v[j]](Z[j]);
                                            else
                                                local e,l=t,u;
                                                if e then
                                                    for b in c,e,nil do
                                                        if e then
                                                            local h=e[b];
                                                            if h then
                                                                h[5]=h;
                                                                h[6]=n[b];
                                                                h[4]=6;
                                                                e[b]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if l then
                                                    for b,h in c,l,nil do
                                                        e=h[6];
                                                        if l then
                                                            local h=l[b];
                                                            if h then
                                                                local F=k(e);
                                                                z(n,b,b+e-1,1,F);
                                                                h[5]=F;
                                                                h[4]=1;
                                                                l[b]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,false;
                                            end;
                                        end;
                                    else
                                        local e=L<43;
                                        if not(e)then
                                            local e=L==44;
                                            if e then
                                                n[Y[j]]=n[v[j]]+V[j];
                                            else
                                                n[v[j]](Z[j]);
                                                n[v[j+1]]=C;
                                                n[v[j+2]]=N;
                                                n[v[j+3]]=v;
                                                j+=3;
                                            end;
                                        end;
                                    end;
                                else
                                    local C=L>=52;
                                    if C then
                                        local C=L>=54;
                                        if C then
                                            local C=L~=55;
                                            if C then
                                                n[V[j]]=Z[j];
                                            else
                                                n[Y[j]]=n[V[j]]-y[j];
                                            end;
                                        else
                                            local C=L~=53;
                                            if C then
                                                n[v[j]]=Y[j]^n[V[j]];
                                            else
                                                n[v[j]]=Z[j]+n[V[j]];
                                            end;
                                        end;
                                    else
                                        local C=L>=50;
                                        if C then
                                            local C=L~=51;
                                            if C then
                                                n[Y[j]]=v[j]-n[V[j]];
                                            else
                                                local C;
                                                local y,e,l,b,h=a[j],t,u;
                                                if y then
                                                    local F=#y/3;
                                                    if F>0 then
                                                        C,b,h={},e,l;
                                                        for x=1,F,1 do
                                                            local F=(x-1)*3;
                                                            local R,U=y[F+3],y[F+2];
                                                            if R==1 then
                                                                b=if not b then{}else b;
                                                                local d=b[U];
                                                                if not d then
                                                                    d={[4]=U,[5]=n};
                                                                    b[U]=d;
                                                                else
                                                                end;
                                                                C[x]=d;
                                                            else
                                                                if R==2 then
                                                                    C[x]=n[U];
                                                                else
                                                                    if R==3 then
                                                                        C[x]=S[U];
                                                                    else
                                                                        if R==0 then
                                                                            h=if not h then{}else h;
                                                                            local R=h[U];
                                                                            if not R then
                                                                                R={[5]=n,[4]=U,[6]=y[F+1]};
                                                                                h[U]=R;
                                                                            else
                                                                            end;
                                                                            C[x]=R;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        b,h=e,l;
                                                    end;
                                                else
                                                    b,h=e,l;
                                                end;
                                                t,u=b,h;
                                                s=Z[j](C,nil,nil);
                                                X(s,o);
                                                n[v[j]]=s;
                                                q=C;
                                            end;
                                        else
                                            n[V[j]]=n[v[j]]();
                                        end;
                                    end;
                                end;
                            else
                                local C=L>=35;
                                if C then
                                    local C=L>=38;
                                    if C then
                                        local C=L<40;
                                        if C then
                                            local C=L==39;
                                            if C then
                                                n[V[j]]=v[j]+n[Y[j]];
                                            else
                                                n[Y[j]](n[V[j]],n[v[j]]);
                                            end;
                                        else
                                            local C=L~=41;
                                            if C then
                                                local C,y,e=v[j],n[Y[j]];
                                                repeat
                                                    local l=y%4294967296;
                                                    if l~=l then
                                                        e=0;
                                                        break;
                                                    end;
                                                    e=l-l%1;
                                                until true;
                                                n[C]=e;
                                            else
                                                q,s,w=V[j],v[j],Y[j];
                                                _,m,E=q+w-1,q+s,M(n[q](T(n,q+1,q+s)));
                                                z(E,1,w,q,n);
                                            end;
                                        end;
                                    else
                                        local C=L<36;
                                        if C then
                                            n[V[j]]=V;
                                        else
                                            local C=L~=37;
                                            if C then
                                                n[v[j]]=n[Y[j]]/a[j];
                                            else
                                                n[v[j]]=n[V[j]]//Y[j];
                                            end;
                                        end;
                                    end;
                                else
                                    local C=L<31;
                                    if C then
                                        local C=L<29;
                                        if C then
                                            q=S[V[j]];
                                            n[v[j]]=q[5][q[4]];
                                        else
                                            local C=L==30;
                                            if C then
                                                n[Y[j]]=n[v[j]]//n[V[j]];
                                            else
                                                j=n[Y[j]];
                                            end;
                                        end;
                                    else
                                        local C=L<33;
                                        if C then
                                            local C=L~=32;
                                            if C then
                                                q,s=Y[j]+1,V[j];
                                                local C=j;
                                                for y=1,v[C],1 do
                                                    s=g(B(s,(P(s,13))),536870911);
                                                    s=B(s,(p(s,13)));
                                                    s=g(B(s,(P(s,14))),536870911);
                                                    V[q]=B(V[q],(g(p(s,0),127)));
                                                    v[q]=B(v[q],(g(p(s,7),127)));
                                                    Y[q]=B(Y[q],(g(p(s,14),127)));
                                                    N[q]=B(N[q],(g(p(s,21),127)));
                                                    q=q+1;
                                                end;
                                                N[j]=42;
                                            else
                                                n[v[j]]=J[Y[j]];
                                            end;
                                        else
                                            local C=L==34;
                                            if C then
                                                j=v[j];
                                            else
                                                W=n[Y[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        j+=1;
                    end;
                end;
            end,...);
            if D then
                if K then
                    if H then
                        return n[f](T(A,1,A.n));
                    else
                        return n[f](T(n,f+1,A));
                    end;elseif f then
                    if H then
                        return T(f,1,f.n);
                    else
                        return T(n,f,A);
                    end;
                end;
            else
                local C,v,y=t,u,n;
                if C then
                    for N in c,C,nil do
                        if C then
                            local V=C[N];
                            if V then
                                V[5]=V;
                                V[6]=y[N];
                                V[4]=6;
                                C[N]=nil;
                            end;
                        end;
                    end;
                end;
                if v then
                    for N,V in c,v,nil do
                        C=V[6];
                        if v then
                            local V=v[N];
                            if V then
                                local a=k(C);
                                z(y,N,N+C-1,1,a);
                                V[5]=a;
                                V[4]=1;
                                v[N]=nil;
                            end;
                        end;
                    end;
                end;
                I(J,K,j,G);
            end;
        end;
        return i;
    end;
    return O;
end,[52]=buffer.writei8,X8=function(J)
    return true,16,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[33]=bit32.lshift,q=function(J,C,v,y,N,V,a)
    if V<=33 then
        if V<=32 then
            return 55,a[1],N,y,C;
        else
            local e=J[95](v,N);
            return not(128>e)and 137 or 198,a,N,e,C;
        end;elseif V<=34 then
        local J,v,V=a[5],a[3],a[2];
        local e,Y=J+v,v<=0;
        v,J=e>=V,e<=V;
        V=Y and v or not Y and J;
        a[5]=e;
        if V then
            return 183,a,N,y,e;
        else
            return 177,a,N,y,C;
        end;
    else
        return 138,a,1+N,y,C;
    end;
end,[42]=function(J,C,v,y,N,V,a,e,e,Y,G,G,l,Z,D)
    local o,i,j,t,W,b,u,k,n,T,c,z,B,h,F,x,R,p=J[34],J[10],J[88],J[12],J[33],J[29],J[25],J[76],J[62],J[36],J[97],J[27],J[95],J[101],J[82],J[92],J[43],J.G6;
    return function(O)
        local S,g,_,P,K,H,f,A,U,m,s,d,E,L,Q,q,w,I=o,i,j,t,W,b,u,k,n,T,c,z,B,h,F,x,R,p;
        return function(...)
            local o;
            local i,j,t,W,b,u,k=9075062;
            local n=S(Z);
            local Z,T,c;
            local z,B,h,F,x,R,p=1700277557,1874688027;
            local M=g();
            local g,X;
            if D==156 then
                g,X=e,D;
                while true do
                    local r=N[g];
                    if r<81 then
                        if r>=40 then
                            if r<60 then
                                if r<50 then
                                    if r>=45 then
                                        if r<47 then
                                            if r~=46 then
                                                local J2,C2,v2=Y[g],v[g],V[g];
                                                local y2,N2=_(C2,4294967295),_(v2,4294967295);
                                                local C2,V2,a2,e2=_(y2,65535),P(y2,16),_(N2,65535),P(N2,16);
                                                N2=_(C2*a2+K(_(C2*e2+V2*a2,65535),16),4294967295);
                                                v2=nil;
                                                repeat
                                                    V2=N2%4294967296;
                                                    if V2~=V2 then
                                                        v2=0;
                                                        break;
                                                    end;
                                                    v2=V2-V2%1;
                                                until true;
                                                n[J2]=v2;
                                            else
                                                n[v[g]]=O[Y[g]][n[V[g]]];
                                            end;
                                        else
                                            if r<48 then
                                                n[Y[g]]=y[g]+n[V[g]];
                                            else
                                                if r~=49 then
                                                    g=if n[V[g]]==v[g]then Y[g]else g;
                                                else
                                                    n[v[g]]=n[Y[g]]//n[V[g]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if r>=42 then
                                            if r<43 then
                                                n[V[g]](l[g],y[g]);
                                            else
                                                if r~=44 then
                                                    u,b,k,o=v[g],V[g],Y[g],H(i,_(P(i,14),262143),(_(P(i,28),15)));
                                                    W=b<16384 and 7 or(b<2097152 and 14 or 21);
                                                    t,Z=_(b,K(1,W)-1),P(b,W);
                                                    N[g]=H(Z,42,(_(P(o,21),127)));
                                                    V[g]=H(t,91,(_(o,127)));
                                                    v[g]=H(u,43,(_(P(o,14),127)));
                                                    Y[g]=H(k,18,(_(P(o,7),127)));
                                                    g=g-1;
                                                else
                                                    n[V[g]]=M[y[g]];
                                                end;
                                            end;
                                        else
                                            if r~=41 then
                                                u,b,k=Y[g],V[g],v[g];
                                                o,W=u+k-1,u+b;
                                                t=n[W];
                                                Z=t.n;
                                                x=b+Z-1;
                                                t.n=x;
                                                f(t,1,Z,b,t);
                                                f(n,u+1,W-1,1,t);
                                                c=A(n[u](U(t,1,t.n)));
                                                f(c,1,k,u,n);
                                            else
                                                n[Y[g]]=n[V[g]]+y[g];
                                            end;
                                        end;
                                    end;
                                else
                                    if r<55 then
                                        if r>=52 then
                                            if r>=53 then
                                                if r~=54 then
                                                    n[v[g]]=n[Y[g]]==a[g];
                                                else
                                                    n[Y[g]]=n[V[g]]*n[v[g]];
                                                end;
                                            else
                                                u,b,k=Y[g],v[g],V[g];
                                                o=u+b;
                                                W=n[o];
                                                t=W.n;
                                                Z=b+t-1;
                                                W.n=Z;
                                                f(W,1,t,b,W);
                                                f(n,u+1,o-1,1,W);
                                                n[u]=A(n[u](U(W,1,W.n)));
                                            end;
                                        else
                                            if r==51 then
                                                n[V[g]]=n[v[g]][l[g]];
                                            else
                                                n[V[g]]=A(n[Y[g]](U(n[v[g]],1,n[v[g]].n)));
                                            end;
                                        end;
                                    else
                                        if r>=57 then
                                            if r<58 then
                                                if R then
                                                    for J2 in m,R,nil do
                                                        if R then
                                                            local C2=R[J2];
                                                            if C2 then
                                                                C2[5]=C2;
                                                                C2[6]=n[J2];
                                                                C2[4]=6;
                                                                R[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for J2,C2 in m,h,nil do
                                                        local v2=C2[6];
                                                        if h then
                                                            local C2=h[J2];
                                                            if C2 then
                                                                local y2=S(v2);
                                                                f(n,J2,J2+v2-1,1,y2);
                                                                C2[5]=y2;
                                                                C2[4]=1;
                                                                h[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[Y[g]],n[v[g]];elseif r==59 then
                                                local J2;
                                                local C2=y[g];
                                                if C2 then
                                                    local v2=#C2/3;
                                                    if v2>0 then
                                                        J2={};
                                                        local y2,N2=R,h;
                                                        for V2=1,v2,1 do
                                                            local v2=(V2-1)*3;
                                                            local a2,e2=C2[v2+3],C2[v2+2];
                                                            if a2==1 then
                                                                y2=if not y2 then{}else y2;
                                                                local Y2=y2[e2];
                                                                if not Y2 then
                                                                    Y2={[4]=e2,[5]=n};
                                                                    y2[e2]=Y2;
                                                                else
                                                                end;
                                                                J2[V2]=Y2;
                                                            else
                                                                if a2==2 then
                                                                    J2[V2]=n[e2];
                                                                else
                                                                    if a2==3 then
                                                                        J2[V2]=O[e2];
                                                                    else
                                                                        if a2==0 then
                                                                            N2=if not N2 then{}else N2;
                                                                            local a2=N2[e2];
                                                                            if not a2 then
                                                                                a2={[5]=n,[4]=e2,[6]=C2[v2+1]};
                                                                                N2[e2]=a2;
                                                                            else
                                                                            end;
                                                                            J2[V2]=a2;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        R,h=y2,N2;
                                                    else
                                                    end;
                                                else
                                                end;
                                                b=a[g](J2,nil,nil);
                                                s(b,M);
                                                n[Y[g]]=b;
                                                u=J2;
                                            else
                                                n[Y[g]]=v[g]+n[V[g]];
                                            end;
                                        else
                                            if r~=56 then
                                                n[v[g]]=n[V[g]]();
                                            else
                                                if R then
                                                    for J2 in m,R,nil do
                                                        if R then
                                                            local C2=R[J2];
                                                            if C2 then
                                                                C2[5]=C2;
                                                                C2[6]=n[J2];
                                                                C2[4]=6;
                                                                R[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for J2,C2 in m,h,nil do
                                                        local v2=C2[6];
                                                        if h then
                                                            local C2=h[J2];
                                                            if C2 then
                                                                local y2,N2=J2+v2-1,S(v2);
                                                                f(n,J2,y2,1,N2);
                                                                C2[5]=N2;
                                                                C2[4]=1;
                                                                h[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[V[g]]();
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if r>=70 then
                                    if r>=75 then
                                        if r<78 then
                                            if r>=76 then
                                                if r~=77 then
                                                    g=if Y[g]<=n[V[g]]then v[g]else g;
                                                else
                                                    n[v[g]]=n[Y[g]]-a[g];
                                                end;
                                            else
                                                u,b,k=Y[g],V[g],v[g];
                                                o,W,t=u+k-1,u+b,A(n[u](U(n,u+1,u+b)));
                                                f(t,1,k,u,n);
                                            end;
                                        else
                                            if r<79 then
                                                n[v[g]]=n[Y[g]]==V[g];
                                            else
                                                if r==80 then
                                                    if R then
                                                        for J2 in m,R,nil do
                                                            if R then
                                                                local C2=R[J2];
                                                                if C2 then
                                                                    C2[5]=C2;
                                                                    C2[6]=n[J2];
                                                                    C2[4]=6;
                                                                    R[J2]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for J2,C2 in m,h,nil do
                                                            local v2=C2[6];
                                                            if h then
                                                                local C2=h[J2];
                                                                if C2 then
                                                                    local y2=S(v2);
                                                                    f(n,J2,J2+v2-1,1,y2);
                                                                    C2[5]=y2;
                                                                    C2[4]=1;
                                                                    h[J2]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return a[g];
                                                else
                                                    u,b,k=V[g],{...},Y[g];
                                                    f(b,1,u-1,k,n);
                                                    n[k+u-1]=A(d(u,...));
                                                end;
                                            end;
                                        end;
                                    else
                                        if r>=72 then
                                            if r<73 then
                                                n[V[g]]=n[v[g]]>n[Y[g]];elseif r==74 then
                                                n[Y[g]]=n[v[g]]-n[V[g]];
                                            else
                                                n[Y[g]]=V;
                                            end;
                                        else
                                            if r~=71 then
                                                n[V[g]]=n[Y[g]]/v[g];
                                            else
                                                g=if n[v[g]]<a[g]then Y[g]else g;
                                            end;
                                        end;
                                    end;
                                else
                                    if r<65 then
                                        if r>=62 then
                                            if r>=63 then
                                                if r==64 then
                                                    n[V[g]]=n[v[g]]..n[Y[g]];
                                                else
                                                    g=if n[V[g]]~=v[g]then Y[g]else g;
                                                end;
                                            else
                                                n[v[g]]=n[Y[g]]<a[g];
                                            end;
                                        else
                                            if r==61 then
                                                g=if n[V[g]]then Y[g]else v[g];
                                            else
                                                n[Y[g]]=V[g]^n[v[g]];
                                            end;
                                        end;
                                    else
                                        if r>=67 then
                                            if r>=68 then
                                                if r==69 then
                                                    j+=F;
                                                    u=if F<=0 then j>=T else j<=T;
                                                    if u then
                                                        n[v[g]]=j;
                                                        g=V[g];
                                                    else
                                                    end;
                                                else
                                                    n[v[g]]=n[Y[g]]%a[g];
                                                end;
                                            else
                                                b,u=(H(Y[g],(_(H(i,(_(P(i,29),7))),536870911)))),V[g]+1;
                                                for d=1,v[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    V[u]=H(V[u],(_(P(b,0),127)));
                                                    Y[u]=H(Y[u],(_(P(b,7),127)));
                                                    v[u]=H(v[u],(_(P(b,14),127)));
                                                    N[u]=H(N[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                N[g]=125;
                                            end;
                                        else
                                            if r==66 then
                                                g=if n[V[g]]~=n[v[g]]then Y[g]else g;
                                            else
                                                n[V[g]]={};
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if r<20 then
                                if r>=10 then
                                    if r<15 then
                                        if r>=12 then
                                            if r<13 then
                                                n[V[g]]=n[Y[g]]>y[g];
                                            else
                                                if r==14 then
                                                    n[v[g]][Y[g]]=n[V[g]];
                                                else
                                                    B=n[V[g]];
                                                end;
                                            end;
                                        else
                                            if r==11 then
                                                n[V[g]]=n[v[g]][Y[g]];
                                            else
                                                n[v[g]]=not n[V[g]];
                                            end;
                                        end;
                                    else
                                        if r>=17 then
                                            if r<18 then
                                                g=if not(n[V[g]]<n[v[g]])then Y[g]else g;
                                            else
                                                if r~=19 then
                                                    n[V[g]]=n[v[g]]/n[Y[g]];
                                                else
                                                    i=n[V[g]];
                                                end;
                                            end;
                                        else
                                            if r==16 then
                                                local d=v[g];
                                                if R then
                                                    local J2=R[d];
                                                    if J2 then
                                                        J2[5]=J2;
                                                        J2[6]=n[d];
                                                        J2[4]=6;
                                                        R[d]=nil;
                                                    end;
                                                end;
                                            else
                                                u,b,k=Y[g],v[g],V[g];
                                                o=n[u];
                                                f(n,u+1,u+b,k+1,o);
                                            end;
                                        end;
                                    end;
                                else
                                    if r<5 then
                                        if r>=2 then
                                            if r>=3 then
                                                if r~=4 then
                                                    n[V[g]]=n[v[g]]*l[g];
                                                else
                                                    local d,J2,C2=V[g],v[g],C[4];
                                                    local v2=H(C2[d],338268471);
                                                    C2[d]=v2;
                                                    d,C2=C[7],v2+1;
                                                    v2=E(d,C2);
                                                    local y2,N2;
                                                    if v2<128 then
                                                        y2,N2=v2,C2+1;
                                                    else
                                                        local V2=E(d,C2+1);
                                                        if V2<128 then
                                                            y2,N2=(v2-128)*128+V2,C2+2;
                                                        else
                                                            local a2=E(d,C2+2);
                                                            if a2<128 then
                                                                y2,N2=(v2-128)*128+(V2-128)+a2*16384,C2+3;
                                                            else
                                                                local e2=E(d,C2+3);
                                                                y2,N2=v2-128+(V2-128)*128+(a2-128)*16384+e2%128*2097152+(e2-e2%128)*2097152,C2+4;
                                                            end;
                                                        end;
                                                    end;
                                                    v2,C2=J2*16843009,N2+y2;
                                                    local V2=C2-y2%4;
                                                    for y2=N2,V2-1,4 do
                                                        L(d,y2,(H(Q(d,y2),v2)));
                                                    end;
                                                    for v2=V2,C2-1,1 do
                                                        q(d,v2,(H(E(d,v2),J2)));
                                                    end;
                                                    V[g]=251;
                                                    v[g]=214;
                                                    Y[g]=2;
                                                    N[g]=125;
                                                end;
                                            else
                                                n[Y[g]][a[g]]=n[v[g]];
                                            end;elseif r==1 then
                                            n[v[g]]=O[Y[g]];
                                        else
                                            n[Y[g]]=y[g]>a[g];
                                        end;
                                    else
                                        if r<7 then
                                            if r~=6 then
                                                u,b,k=V[g],v[g],Y[g];
                                                o=u+b;
                                                n[u]=A(n[u](U(n,u+1,o)));
                                            else
                                                u=O[Y[g]];
                                                u[5][u[4]][n[v[g]]]=n[V[g]];
                                            end;
                                        else
                                            if r>=8 then
                                                if r==9 then
                                                    g=if n[Y[g]]<=v[g]then V[g]else g;
                                                else
                                                    n[v[g]]=n[V[g]]-Y[g];
                                                end;
                                            else
                                                u=O[Y[g]];
                                                u[5][u[4]]=a[g];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if r>=30 then
                                    if r<35 then
                                        if r<32 then
                                            if r~=31 then
                                                n[V[g]]=n[Y[g]]~=y[g];
                                            else
                                                local d,J2,C2=v[g],n[V[g]],Y[g];
                                                local v2,y2=_(J2,4294967295),_(C2,4294967295);
                                                local J2,C2,N2,V2=_(v2,65535),P(v2,16),_(y2,65535),P(y2,16);
                                                y2=_(J2*N2+K(_(J2*V2+C2*N2,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    V2=y2%4294967296;
                                                    if V2~=V2 then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=V2-V2%1;
                                                until true;
                                                n[d]=J2;
                                            end;elseif r<33 then
                                            local d,J2,C2=V[g],H(Y[g],(_(H(z,(_(P(z,29),7))),536870911))),C[4];
                                            local v2=H(C2[d],338268471);
                                            C2[d]=v2;
                                            C2,d=C[7],v2+1;
                                            v2=E(C2,d);
                                            local y2,N2;
                                            if v2<128 then
                                                y2,N2=v2,d+1;
                                            else
                                                local V2=E(C2,d+1);
                                                if V2<128 then
                                                    y2,N2=(v2-128)*128+V2,d+2;
                                                else
                                                    local a2=E(C2,d+2);
                                                    if a2<128 then
                                                        y2,N2=(v2-128)*128+(V2-128)+a2*16384,d+3;
                                                    else
                                                        local e2=E(C2,d+3);
                                                        y2,N2=v2-128+(V2-128)*128+(a2-128)*16384+e2%128*2097152+(e2-e2%128)*2097152,d+4;
                                                    end;
                                                end;
                                            end;
                                            v2,d=J2*16843009,N2+y2;
                                            local V2=d-y2%4;
                                            for y2=N2,V2-1,4 do
                                                L(C2,y2,(H(Q(C2,y2),v2)));
                                            end;
                                            for v2=V2,d-1,1 do
                                                q(C2,v2,(H(E(C2,v2),J2)));
                                            end;
                                            V[g]=189;
                                            Y[g]=232;
                                            v[g]=100;
                                            N[g]=125;elseif r~=34 then
                                            for d=V[g],Y[g],1 do
                                                n[d]=nil;
                                            end;
                                        else
                                            n[v[g]]=a[g];
                                        end;
                                    else
                                        if r<37 then
                                            if r~=36 then
                                                n[V[g]]=n[Y[g]](U(n[v[g]],1,n[v[g]].n));
                                            else
                                                n[V[g]]=n[v[g]];
                                            end;
                                        else
                                            if r>=38 then
                                                if r==39 then
                                                    n[v[g]][l[g]]=a[g];
                                                else
                                                    g=n[V[g]];
                                                end;
                                            else
                                                O[v[g]][l[g]]=a[g];
                                            end;
                                        end;
                                    end;
                                else
                                    if r>=25 then
                                        if r>=27 then
                                            if r>=28 then
                                                if r~=29 then
                                                    n[v[g]]=N;
                                                else
                                                    n[v[g]]=l[g]+a[g];
                                                end;
                                            else
                                                n[v[g]]=n[V[g]]/l[g];
                                            end;
                                        else
                                            if r~=26 then
                                                local d,J2,C2=Y[g],V[g],y[g];
                                                local v2,y2=_(J2,4294967295),_(C2,4294967295);
                                                local C2,N2,V2,a2=_(v2,65535),P(v2,16),_(y2,65535),P(y2,16);
                                                J2=_(C2*V2+K(_(C2*a2+N2*V2,65535),16),4294967295);
                                                V2=nil;
                                                repeat
                                                    C2=J2%4294967296;
                                                    if C2~=C2 then
                                                        V2=0;
                                                        break;
                                                    end;
                                                    V2=C2-C2%1;
                                                until true;
                                                n[d]=V2;
                                            else
                                                u,b=Y[g],n[v[g]];
                                                n[u+1]=b;
                                                n[u]=b[a[g]];
                                            end;
                                        end;
                                    else
                                        if r>=22 then
                                            if r>=23 then
                                                if r~=24 then
                                                    n[Y[g]]=n[v[g]]>=V[g];
                                                else
                                                    g=if not(n[Y[g]]<v[g])then V[g]else g;
                                                end;
                                            else
                                                local d,J2,C2=V[g],n[v[g]];
                                                repeat
                                                    local v2=J2%4294967296;
                                                    if v2~=v2 then
                                                        C2=0;
                                                        break;
                                                    end;
                                                    C2=v2-v2%1;
                                                until true;
                                                n[d]=C2;
                                            end;
                                        else
                                            if r==21 then
                                                n[V[g]][n[Y[g]]]=n[v[g]];
                                            else
                                                n[v[g]]=n[V[g]]>Y[g];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if r>=121 then
                            if r>=141 then
                                if r<151 then
                                    if r>=146 then
                                        if r>=148 then
                                            if r<149 then
                                                n[v[g]]=A(n[Y[g]](n[V[g]]));
                                            else
                                                if r~=150 then
                                                    if R then
                                                        for d in m,R,nil do
                                                            if R then
                                                                local J2=R[d];
                                                                if J2 then
                                                                    J2[5]=J2;
                                                                    J2[6]=n[d];
                                                                    J2[4]=6;
                                                                    R[d]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for d,J2 in m,h,nil do
                                                            local C2=J2[6];
                                                            if h then
                                                                local J2=h[d];
                                                                if J2 then
                                                                    local v2=S(C2);
                                                                    f(n,d,d+C2-1,1,v2);
                                                                    J2[5]=v2;
                                                                    J2[4]=1;
                                                                    h[d]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return n[v[g]](n[V[g]]);
                                                else
                                                    g=if n[v[g]]==n[V[g]]then Y[g]else g;
                                                end;
                                            end;
                                        else
                                            if r~=147 then
                                                g=if n[v[g]]==l[g]then V[g]else g;
                                            else
                                                n[Y[g]][n[v[g]]]=a[g];
                                            end;
                                        end;
                                    else
                                        if r>=143 then
                                            if r>=144 then
                                                if r~=145 then
                                                    n[Y[g]]=n[V[g]]~=v[g];
                                                else
                                                    n[Y[g]](n[V[g]],n[v[g]]);
                                                end;
                                            else
                                                n[v[g]]=n[Y[g]]%n[V[g]];
                                            end;
                                        else
                                            if r~=142 then
                                                n[Y[g]]=n[V[g]]+v[g];
                                            else
                                                u=v[g];
                                                local d,J2,C2=j();
                                                if d then
                                                    n[u+1]=J2;
                                                    n[u+2]=C2;
                                                    g=Y[g];
                                                else
                                                end;
                                                b,k,o=d,J2,C2;
                                            end;
                                        end;
                                    end;
                                else
                                    if r<156 then
                                        if r<153 then
                                            if r~=152 then
                                                local d,J2,C2=V[g],n[Y[g]],n[v[g]];
                                                local v2,y2=_(J2,4294967295),_(C2,4294967295);
                                                local C2,N2,V2,a2=_(v2,65535),P(v2,16),_(y2,65535),P(y2,16);
                                                J2=_(C2*V2+K(_(C2*a2+N2*V2,65535),16),4294967295);
                                                v2=nil;
                                                repeat
                                                    N2=J2%4294967296;
                                                    if N2~=N2 then
                                                        v2=0;
                                                        break;
                                                    end;
                                                    v2=N2-N2%1;
                                                until true;
                                                n[d]=v2;
                                            else
                                                n[v[g]]=n[V[g]]..l[g];
                                            end;elseif r<154 then
                                            n[Y[g]]=#n[v[g]];elseif r==155 then
                                            n[Y[g]]=B;
                                        else
                                            local d,J2,C2=V[g],H(Y[g],(_(H(i,(_(P(i,29),7))),536870911))),C[4];
                                            local v2=H(C2[d],338268471);
                                            C2[d]=v2;
                                            C2,d=C[7],v2+1;
                                            v2=E(C2,d);
                                            local y2,N2;
                                            if v2<128 then
                                                y2,N2=v2,d+1;
                                            else
                                                local V2=E(C2,d+1);
                                                if V2<128 then
                                                    y2,N2=(v2-128)*128+V2,d+2;
                                                else
                                                    local a2=E(C2,d+2);
                                                    if a2<128 then
                                                        y2,N2=(v2-128)*128+(V2-128)+a2*16384,d+3;
                                                    else
                                                        local e2=E(C2,d+3);
                                                        y2,N2=v2-128+(V2-128)*128+(a2-128)*16384+e2%128*2097152+(e2-e2%128)*2097152,d+4;
                                                    end;
                                                end;
                                            end;
                                            d,v2=J2*16843009,N2+y2;
                                            local V2=v2-y2%4;
                                            for y2=N2,V2-1,4 do
                                                L(C2,y2,(H(Q(C2,y2),d)));
                                            end;
                                            for d=V2,v2-1,1 do
                                                q(C2,d,(H(E(C2,d),J2)));
                                            end;
                                            V[g]=166;
                                            Y[g]=182;
                                            v[g]=175;
                                            N[g]=125;
                                        end;
                                    else
                                        if r<159 then
                                            if r>=157 then
                                                if r==158 then
                                                    n[V[g]][l[g]]=v[g];
                                                else
                                                    g=if n[V[g]]~=l[g]then v[g]else g;
                                                end;
                                            else
                                                n[Y[g]]=a[g]*n[v[g]];
                                            end;
                                        else
                                            if r>=160 then
                                                if r==161 then
                                                    n[Y[g]](n[v[g]],U(n[V[g]],1,n[V[g]].n));
                                                else
                                                    g=if v[g]<n[V[g]]then Y[g]else g;
                                                end;
                                            else
                                                local d,J2,C2=Y[g],a[g],n[v[g]];
                                                local v2,y2=_(J2,4294967295),_(C2,4294967295);
                                                local J2,C2,N2,V2=_(v2,65535),P(v2,16),_(y2,65535),P(y2,16);
                                                y2=_(J2*N2+K(_(J2*V2+C2*N2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    C2=y2%4294967296;
                                                    if C2~=C2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=C2-C2%1;
                                                until true;
                                                n[d]=N2;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if r<131 then
                                    if r<126 then
                                        if r<123 then
                                            if r~=122 then
                                                n[V[g]]=H(n[v[g]],n[Y[g]]);
                                            else
                                                local d,J2,C2=V[g],Y[g],n[v[g]];
                                                local v2,y2=_(J2,4294967295),_(C2,4294967295);
                                                local C2,N2,V2,a2=_(v2,65535),P(v2,16),_(y2,65535),P(y2,16);
                                                v2=_(C2*V2+K(_(C2*a2+N2*V2,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    V2=v2%4294967296;
                                                    if V2~=V2 then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=V2-V2%1;
                                                until true;
                                                n[d]=J2;
                                            end;
                                        else
                                            if r>=124 then
                                                g=if r==125 then g else n[v[g]];
                                            else
                                                n[Y[g]]=n[V[g]]==n[v[g]];
                                            end;
                                        end;
                                    else
                                        if r<128 then
                                            if r==127 then
                                                n[Y[g]]=J[V[g]];
                                            else
                                                u,b,k,o=Y[g],H(i,_(P(i,14),262143),(_(P(i,28),15))),v[g],V[g];
                                                W=k<2097152 and 7 or 14;
                                                t,Z=_(k,K(1,W)-1),P(k,W);
                                                Y[g]=H(u,87,(_(P(b,7),127)));
                                                N[g]=H(Z,33,(_(P(b,21),127)));
                                                V[g]=H(o,99,(_(b,127)));
                                                v[g]=H(t,77,(_(P(b,14),127)));
                                                g=g-1;
                                            end;
                                        else
                                            if r<129 then
                                                n[v[g]]=n[V[g]]>=n[Y[g]];
                                            else
                                                if r==130 then
                                                    n[Y[g]]=O[V[g]][y[g]];
                                                else
                                                    u=V[g];
                                                    b,k,o=n[u],n[u+1],n[u+2];
                                                    n[u]=b(k,o);
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if r<136 then
                                        if r>=133 then
                                            if r>=134 then
                                                if r==135 then
                                                    u=n[v[g]];
                                                    n[V[g]]=A(U(u,Y[g],u.n));
                                                else
                                                    j,T=p[5],p[7];
                                                    F,p=p[6],p[8];
                                                end;
                                            else
                                                g=V[g];
                                            end;
                                        else
                                            if r==132 then
                                                n[Y[g]],n[v[g]]=n[V[g]]();
                                            else
                                                n[v[g]]=n[Y[g]]~=n[V[g]];
                                            end;
                                        end;
                                    else
                                        if r<138 then
                                            if r==137 then
                                                n[V[g]]=n[v[g]]<=n[Y[g]];
                                            else
                                                n[Y[g]]=Y;
                                            end;
                                        else
                                            if r>=139 then
                                                if r~=140 then
                                                    n[Y[g]]=n[V[g]]//v[g];
                                                else
                                                    n[V[g]][v[g]]=Y[g];
                                                end;
                                            else
                                                u,b={...},Y[g];
                                                f(u,1,v[g],b,n);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            local d;
                            if r<101 then
                                if r<91 then
                                    if r<86 then
                                        if r>=83 then
                                            if r>=84 then
                                                if r~=85 then
                                                    n[v[g]]=n[Y[g]](a[g]);
                                                else
                                                    if R then
                                                        for J2 in m,R,nil do
                                                            if R then
                                                                local C2=R[J2];
                                                                if C2 then
                                                                    C2[5]=C2;
                                                                    C2[6]=n[J2];
                                                                    C2[4]=6;
                                                                    R[J2]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for J2,C2 in m,h,nil do
                                                            local v2=C2[6];
                                                            if h then
                                                                local C2=h[J2];
                                                                if C2 then
                                                                    local y2=S(v2);
                                                                    f(n,J2,J2+v2-1,1,y2);
                                                                    C2[5]=y2;
                                                                    C2[4]=1;
                                                                    h[J2]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return;
                                                end;
                                            else
                                                n[V[g]]=n[Y[g]][n[v[g]]];
                                            end;
                                        else
                                            if r==82 then
                                                n[v[g]]=C;
                                            else
                                                u=O[V[g]];
                                                n[Y[g]]=u[5][u[4]];
                                            end;
                                        end;
                                    else
                                        if r>=88 then
                                            if r<89 then
                                                n[V[g]]=i;
                                            else
                                                if r==90 then
                                                    X=V[g];
                                                    g=Y[g]+1;
                                                    break;
                                                else
                                                    g=if n[Y[g]]<v[g]then V[g]else g;
                                                end;
                                            end;
                                        else
                                            if r~=87 then
                                                u=O[Y[g]];
                                                u[5][u[4]][n[V[g]]]=y[g];
                                            else
                                                n[Y[g]](n[V[g]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if r<96 then
                                        if r<93 then
                                            if r~=92 then
                                                n[Y[g]]=n[V[g]]<v[g];
                                            else
                                                u=O[Y[g]];
                                                n[v[g]]=u[5][u[4]][n[V[g]]];
                                            end;
                                        else
                                            if r<94 then
                                                d=p;
                                                p,u={[6]=F,[8]=d,[5]=j,[7]=T},Y[g];
                                                F,T=n[u+2]+0,n[u+1]+0;
                                                j=n[u]-F;
                                                g=V[g];
                                            else
                                                if r~=95 then
                                                    n[v[g]]=n[V[g]]<=Y[g];
                                                else
                                                    n[V[g]]=v[g];
                                                end;
                                            end;
                                        end;
                                    else
                                        if r<98 then
                                            if r==97 then
                                                z=n[V[g]];
                                            else
                                                n[V[g]]=Y[g]*n[v[g]];
                                            end;
                                        else
                                            if r>=99 then
                                                if r~=100 then
                                                    n[Y[g]]=v;
                                                else
                                                    n[v[g]]();
                                                end;
                                            else
                                                n[Y[g]]=S(V[g]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if r<111 then
                                    if r<106 then
                                        if r>=103 then
                                            if r<104 then
                                                n[V[g]](U(n[v[g]],1,n[v[g]].n));elseif r==105 then
                                                local J2,C2,v2=Y[g],y[g],V[g];
                                                local y2,N2=_(C2,4294967295),_(v2,4294967295);
                                                local C2,v2,V2,a2=_(y2,65535),P(y2,16),_(N2,65535),P(N2,16);
                                                y2=_(C2*V2+K(_(C2*a2+v2*V2,65535),16),4294967295);
                                                V2=nil;
                                                repeat
                                                    C2=y2%4294967296;
                                                    if C2~=C2 then
                                                        V2=0;
                                                        break;
                                                    end;
                                                    V2=C2-C2%1;
                                                until true;
                                                n[J2]=V2;
                                            else
                                                if R then
                                                    for J2 in m,R,nil do
                                                        if R then
                                                            local C2=R[J2];
                                                            if C2 then
                                                                C2[5]=C2;
                                                                C2[6]=n[J2];
                                                                C2[4]=6;
                                                                R[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for J2,C2 in m,h,nil do
                                                        local v2=C2[6];
                                                        if h then
                                                            local C2=h[J2];
                                                            if C2 then
                                                                local y2,N2=J2+v2,S(v2);
                                                                f(n,J2,y2-1,1,N2);
                                                                C2[5]=N2;
                                                                C2[4]=1;
                                                                h[J2]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[V[g]];
                                            end;
                                        else
                                            if r~=102 then
                                                u=O[v[g]];
                                                u[5][u[4]]=n[Y[g]];
                                            else
                                                n[v[g]]=n[V[g]]+n[Y[g]];
                                            end;
                                        end;
                                    else
                                        if r>=108 then
                                            if r>=109 then
                                                if r~=110 then
                                                    n[v[g]]=n[Y[g]](n[V[g]]);
                                                else
                                                    b,u=Y[g],v[g]+1;
                                                    for J2=1,V[g],1 do
                                                        b=_(H(b,(K(b,13))),536870911);
                                                        b=H(b,(P(b,13)));
                                                        b=_(H(b,(K(b,14))),536870911);
                                                        V[u]=H(V[u],(_(P(b,0),127)));
                                                        Y[u]=H(Y[u],(_(P(b,7),127)));
                                                        v[u]=H(v[u],(_(P(b,14),127)));
                                                        N[u]=H(N[u],(_(P(b,21),127)));
                                                        u=u+1;
                                                    end;
                                                    N[g]=125;
                                                end;
                                            else
                                                n[V[g]]=l[g]..n[v[g]];
                                            end;
                                        else
                                            if r~=107 then
                                                n[V[g]]=A(n[Y[g]]());
                                            else
                                                n[Y[g]]=z;
                                            end;
                                        end;
                                    end;
                                else
                                    if r<116 then
                                        if r>=113 then
                                            if r>=114 then
                                                if r~=115 then
                                                    n[Y[g]]=n[V[g]]%v[g];
                                                else
                                                    d=p;
                                                    p,u,b={[6]=F,[8]=d,[5]=j,[7]=T},Y[g],w(I);
                                                    b(J,n[u],n[u+1],n[u+2]);
                                                    g,j=V[g],b;
                                                end;
                                            else
                                                n[V[g]][n[v[g]]]=Y[g];
                                            end;
                                        else
                                            if r~=112 then
                                                u,b=V[g],v[g];
                                                k={n=b-u+1};
                                                f(n,u,b,1,k);
                                                n[Y[g]]=k;
                                            else
                                                n[Y[g]]=n[v[g]]*V[g];
                                            end;
                                        end;
                                    else
                                        if r>=118 then
                                            if r>=119 then
                                                if r~=120 then
                                                    g=if not(Y[g]<=n[v[g]])then V[g]else g;
                                                else
                                                    n[v[g]](l[g]);
                                                end;
                                            else
                                                b,u=(H(Y[g],(_(H(z,(_(P(z,29),7))),536870911)))),V[g]+1;
                                                for d=1,v[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    V[u]=H(V[u],(_(P(b,0),127)));
                                                    Y[u]=H(Y[u],(_(P(b,7),127)));
                                                    v[u]=H(v[u],(_(P(b,14),127)));
                                                    N[u]=H(N[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                N[g]=125;
                                            end;
                                        else
                                            if r==117 then
                                                local d,r,J2=v[g],a[g],l[g];
                                                local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                local y2,N2,V2,a2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                J2=_(y2*V2+K(_(y2*a2+N2*V2,65535),16),4294967295);
                                                r=nil;
                                                repeat
                                                    V2=J2%4294967296;
                                                    if V2~=V2 then
                                                        r=0;
                                                        break;
                                                    end;
                                                    r=V2-V2%1;
                                                until true;
                                                n[d]=r;
                                            else
                                                n[V[g]]=v[g]-n[Y[g]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    g=g+1;
                end;
            else
                g,X=e,D;
            end;
            if X==3 then
                while true do
                    local e=N[g];
                    if e>=81 then
                        if e<121 then
                            if e>=101 then
                                if e<111 then
                                    if e<106 then
                                        if e>=103 then
                                            if e<104 then
                                                n[v[g]]=a[g]==n[Y[g]];elseif e==105 then
                                                n[V[g]]=n[v[g]]..n[Y[g]];
                                            else
                                                n[v[g]][l[g]]=a[g];
                                            end;
                                        else
                                            if e~=102 then
                                                u=O[Y[g]];
                                                n[V[g]]=u[5][u[4]][y[g]];
                                            else
                                                n[V[g]+n[v[g]]]=n[Y[g]];
                                            end;
                                        end;
                                    else
                                        if e>=108 then
                                            if e>=109 then
                                                if e==110 then
                                                    n[Y[g]]=n[v[g]];
                                                else
                                                    if R then
                                                        for D in m,R,nil do
                                                            if R then
                                                                local d=R[D];
                                                                if d then
                                                                    d[5]=d;
                                                                    d[6]=n[D];
                                                                    d[4]=6;
                                                                    R[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for D,d in m,h,nil do
                                                            local r=d[6];
                                                            if h then
                                                                local d=h[D];
                                                                if d then
                                                                    local J2,C2=D+r-1,S(r);
                                                                    f(n,D,J2,1,C2);
                                                                    d[5]=C2;
                                                                    d[4]=1;
                                                                    h[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return;
                                                end;
                                            else
                                                n[v[g]]=Y[g]^n[V[g]];
                                            end;
                                        else
                                            if e==107 then
                                                u,b,k=V[g],v[g],Y[g];
                                                o=n[u];
                                                f(n,u+1,u+b,k+1,o);
                                            else
                                                u=O[V[g]];
                                                u[5][u[4]]=n[Y[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if e<116 then
                                        if e<113 then
                                            if e==112 then
                                                u=O[v[g]];
                                                n[V[g]]=u[5][u[4]][n[Y[g]]];
                                            else
                                                b,u=Y[g],v[g]+1;
                                                for D=1,V[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    V[u]=H(V[u],(_(P(b,0),127)));
                                                    v[u]=H(v[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    N[u]=H(N[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                N[g]=21;
                                            end;
                                        else
                                            if e>=114 then
                                                if e==115 then
                                                    n[V[g]]=n[v[g]]();
                                                else
                                                    n[Y[g]]=n[v[g]]*a[g];
                                                end;
                                            else
                                                n[v[g]](n[V[g]]);
                                            end;
                                        end;
                                    else
                                        if e>=118 then
                                            if e<119 then
                                                n[Y[g]]=n[v[g]]*V[g];elseif e~=120 then
                                                n[Y[g]]=n[V[g]]-y[g];
                                            else
                                                n[V[g]]=l[g]+y[g];
                                            end;
                                        else
                                            if e==117 then
                                                u,b,k,o=Y[g],H(z,_(P(z,14),262143),(_(P(z,28),15))),v[g],V[g];
                                                W=o<2097152 and 7 or 14;
                                                t,Z=_(o,K(1,W)-1),P(o,W);
                                                Y[g]=H(u,103,(_(P(b,14),127)));
                                                V[g]=H(t,117,(_(b,127)));
                                                N[g]=H(Z,79,(_(P(b,21),127)));
                                                v[g]=H(k,17,(_(P(b,7),127)));
                                                g=g-1;
                                            else
                                                n[Y[g]][n[V[g]]]=n[v[g]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e>=91 then
                                    if e>=96 then
                                        if e<98 then
                                            if e~=97 then
                                                n[V[g]]=n[v[g]]*n[Y[g]];
                                            else
                                                n[V[g]]=J[v[g]];
                                            end;
                                        else
                                            if e>=99 then
                                                if e==100 then
                                                    g=if n[V[g]]==Y[g]then v[g]else g;
                                                else
                                                    local D,d,r=V[g],n[v[g]],Y[g];
                                                    local J2,C2=_(d,4294967295),_(r,4294967295);
                                                    local v2,y2,N2,V2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                    d=_(v2*N2+K(_(v2*V2+y2*N2,65535),16),4294967295);
                                                    N2=nil;
                                                    repeat
                                                        r=d%4294967296;
                                                        if r~=r then
                                                            N2=0;
                                                            break;
                                                        end;
                                                        N2=r-r%1;
                                                    until true;
                                                    n[D]=N2;
                                                end;
                                            else
                                                n[Y[g]][y[g]]=n[V[g]];
                                            end;
                                        end;
                                    else
                                        if e>=93 then
                                            if e>=94 then
                                                if e==95 then
                                                    n[v[g]]=n[V[g]]/l[g];
                                                else
                                                    n[v[g]]=n[Y[g]]..a[g];
                                                end;
                                            else
                                                n[Y[g]]=n[V[g]]//v[g];
                                            end;elseif e~=92 then
                                            n[v[g]]=n[Y[g]]%n[V[g]];
                                        else
                                            n[v[g]]=n[V[g]]==l[g];
                                        end;
                                    end;
                                else
                                    if e<86 then
                                        if e>=83 then
                                            if e>=84 then
                                                if e==85 then
                                                    n[V[g]]=n[Y[g]](U(n[v[g]],1,n[v[g]].n));
                                                else
                                                    for D=Y[g],v[g],1 do
                                                        n[D]=nil;
                                                    end;
                                                end;
                                            else
                                                n[Y[g]]=n[v[g]];
                                                u,b,k=V[g+1],Y[g+1],v[g+1];
                                                o,W,t=u+k-1,u+b,A(n[u](U(n,u+1,u+b)));
                                                f(t,1,k,u,n);
                                                g=g+1;
                                            end;
                                        else
                                            if e~=82 then
                                                n[V[g]]=y[g];
                                            else
                                                u,b,k=v[g],Y[g],V[g];
                                                o=u+b;
                                                W=n[o];
                                                t=W.n;
                                                Z=b+t-1;
                                                W.n=Z;
                                                f(W,1,t,b,W);
                                                f(n,u+1,o-1,1,W);
                                                n[u]=A(n[u](U(W,1,W.n)));
                                            end;
                                        end;
                                    else
                                        if e<88 then
                                            if e~=87 then
                                                n[V[g]]=n[Y[g]]<v[g];
                                            else
                                                n[V[g]]=S(v[g]);
                                            end;elseif e>=89 then
                                            if e==90 then
                                                n[Y[g]]=n[v[g]]-n[V[g]];
                                            else
                                                n[v[g]]=V[g]%n[Y[g]];
                                            end;
                                        else
                                            n[V[g]]=n[v[g]]//n[Y[g]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e>=141 then
                                if e>=151 then
                                    if e>=156 then
                                        if e<159 then
                                            if e<157 then
                                                u=O[Y[g]];
                                                u[5][u[4]]=a[g];
                                            else
                                                if e==158 then
                                                    u=O[Y[g]];
                                                    n[v[g]]=u[5][u[4]];
                                                else
                                                    n[v[g]]=-n[V[g]];
                                                end;
                                            end;
                                        else
                                            if e<160 then
                                                n[V[g]](y[g],l[g]);elseif e~=161 then
                                                n[v[g]]=V;
                                            else
                                                n[v[g]]=n[Y[g]]==V[g];
                                            end;
                                        end;
                                    else
                                        if e>=153 then
                                            if e>=154 then
                                                if e==155 then
                                                    local D,d,r=V[g],H(v[g],(_(H(i,(_(P(i,29),7))),536870911))),C[4];
                                                    local J2=H(r[D],338268471);
                                                    r[D]=J2;
                                                    D,r=C[7],J2+1;
                                                    J2=E(D,r);
                                                    local C2,v2;
                                                    if J2<128 then
                                                        C2,v2=J2,r+1;
                                                    else
                                                        local y2=E(D,r+1);
                                                        if y2<128 then
                                                            C2,v2=(J2-128)*128+y2,r+2;
                                                        else
                                                            local N2=E(D,r+2);
                                                            if N2<128 then
                                                                C2,v2=(J2-128)*128+(y2-128)+N2*16384,r+3;
                                                            else
                                                                local V2=E(D,r+3);
                                                                C2,v2=J2-128+(y2-128)*128+(N2-128)*16384+V2%128*2097152+(V2-V2%128)*2097152,r+4;
                                                            end;
                                                        end;
                                                    end;
                                                    J2,r=d*16843009,v2+C2;
                                                    local y2=r-C2%4;
                                                    for C2=v2,y2-1,4 do
                                                        L(D,C2,(H(Q(D,C2),J2)));
                                                    end;
                                                    for J2=y2,r-1,1 do
                                                        q(D,J2,(H(E(D,J2),d)));
                                                    end;
                                                    V[g]=248;
                                                    v[g]=84;
                                                    Y[g]=146;
                                                    N[g]=21;
                                                else
                                                    g=n[Y[g]];
                                                end;
                                            else
                                                g=if n[Y[g]]==a[g]then v[g]else g;
                                            end;
                                        else
                                            if e==152 then
                                                n[v[g]]=V[g]*n[Y[g]];
                                            else
                                                local D;
                                                local d=a[g];
                                                if d then
                                                    local r=#d/3;
                                                    if r>0 then
                                                        D={};
                                                        local J2,C2=R,h;
                                                        for v2=1,r,1 do
                                                            local r=(v2-1)*3;
                                                            local y2,N2=d[r+3],d[r+2];
                                                            if y2==1 then
                                                                J2=if not J2 then{}else J2;
                                                                local V2=J2[N2];
                                                                if not V2 then
                                                                    V2={[4]=N2,[5]=n};
                                                                    J2[N2]=V2;
                                                                else
                                                                end;
                                                                D[v2]=V2;
                                                            else
                                                                if y2==2 then
                                                                    D[v2]=n[N2];
                                                                else
                                                                    if y2==3 then
                                                                        D[v2]=O[N2];
                                                                    else
                                                                        if y2==0 then
                                                                            C2=if not C2 then{}else C2;
                                                                            local y2=C2[N2];
                                                                            if not y2 then
                                                                                y2={[5]=n,[4]=N2,[6]=d[r+1]};
                                                                                C2[N2]=y2;
                                                                            else
                                                                            end;
                                                                            D[v2]=y2;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        R,h=J2,C2;
                                                    else
                                                    end;
                                                else
                                                end;
                                                b=y[g](D,nil,nil);
                                                s(b,M);
                                                n[Y[g]]=b;
                                                u=D;
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=146 then
                                        if e>=148 then
                                            if e<149 then
                                                local D,d,r=Y[g],y[g],a[g];
                                                local J2,C2=_(d,4294967295),_(r,4294967295);
                                                local d,v2,y2,N2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                C2=_(d*y2+K(_(d*N2+v2*y2,65535),16),4294967295);
                                                r=nil;
                                                repeat
                                                    J2=C2%4294967296;
                                                    if J2~=J2 then
                                                        r=0;
                                                        break;
                                                    end;
                                                    r=J2-J2%1;
                                                until true;
                                                n[D]=r;
                                            else
                                                if e==150 then
                                                    g=if not(v[g]<=n[Y[g]])then V[g]else g;
                                                else
                                                    n[V[g]]=n[Y[g]]>=y[g];
                                                end;
                                            end;
                                        else
                                            if e==147 then
                                                n[V[g]]=n[Y[g]](n[v[g]]);
                                            else
                                                g=n[v[g]];
                                            end;
                                        end;
                                    else
                                        if e>=143 then
                                            if e<144 then
                                                n[Y[g]]=O[v[g]][n[V[g]]];
                                            else
                                                if e==145 then
                                                    n[V[g]]=i;
                                                else
                                                    g=if Y[g]<n[v[g]]then V[g]else g;
                                                end;
                                            end;
                                        else
                                            if e==142 then
                                                n[v[g]]=z;
                                            else
                                                n[Y[g]]=n[V[g]]/v[g];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e<131 then
                                    if e<126 then
                                        if e<123 then
                                            if e==122 then
                                                u=O[V[g]];
                                                u[5][u[4]][l[g]]=n[v[g]];
                                            else
                                                u,b,k=V[g],Y[g],v[g];
                                                o,W,t=u+k-1,u+b,A(n[u](U(n,u+1,u+b)));
                                                f(t,1,k,u,n);
                                            end;
                                        else
                                            if e<124 then
                                                n[v[g]]=n[Y[g]][a[g]];elseif e~=125 then
                                                J[v[g]]=n[Y[g]];
                                            else
                                                n[Y[g]]=n[v[g]]/n[V[g]];
                                            end;
                                        end;
                                    else
                                        if e>=128 then
                                            if e<129 then
                                                n[V[g]](n[Y[g]],U(n[v[g]],1,n[v[g]].n));elseif e==130 then
                                                n[V[g]]=n[v[g]]~=l[g];
                                            else
                                                local D,d,r=Y[g],a[g],v[g];
                                                local J2,C2=_(d,4294967295),_(r,4294967295);
                                                local d,v2,y2,N2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                r=_(d*y2+K(_(d*N2+v2*y2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    C2=r%4294967296;
                                                    if C2~=C2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=C2-C2%1;
                                                until true;
                                                n[D]=N2;
                                            end;
                                        else
                                            if e==127 then
                                                g=if n[V[g]]~=l[g]then v[g]else g;
                                            else
                                                n[v[g]]=Y;
                                            end;
                                        end;
                                    end;
                                else
                                    if e<136 then
                                        if e>=133 then
                                            if e>=134 then
                                                if e~=135 then
                                                    local D,d,r=Y[g],v[g],C[4];
                                                    local J2=H(r[D],338268471);
                                                    r[D]=J2;
                                                    D,r=C[7],J2+1;
                                                    J2=E(D,r);
                                                    local C2,v2;
                                                    if J2<128 then
                                                        C2,v2=J2,r+1;
                                                    else
                                                        local y2=E(D,r+1);
                                                        if y2<128 then
                                                            C2,v2=(J2-128)*128+y2,r+2;
                                                        else
                                                            local N2=E(D,r+2);
                                                            if N2<128 then
                                                                C2,v2=(J2-128)*128+(y2-128)+N2*16384,r+3;
                                                            else
                                                                local V2=E(D,r+3);
                                                                C2,v2=J2-128+(y2-128)*128+(N2-128)*16384+V2%128*2097152+(V2-V2%128)*2097152,r+4;
                                                            end;
                                                        end;
                                                    end;
                                                    r,J2=d*16843009,v2+C2;
                                                    local y2=J2-C2%4;
                                                    for C2=v2,y2-1,4 do
                                                        L(D,C2,(H(Q(D,C2),r)));
                                                    end;
                                                    for r=y2,J2-1,1 do
                                                        q(D,r,(H(E(D,r),d)));
                                                    end;
                                                    Y[g]=112;
                                                    v[g]=115;
                                                    V[g]=104;
                                                    N[g]=21;
                                                else
                                                    if R then
                                                        for D in m,R,nil do
                                                            if R then
                                                                local d=R[D];
                                                                if d then
                                                                    d[5]=d;
                                                                    d[6]=n[D];
                                                                    d[4]=6;
                                                                    R[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for D,d in m,h,nil do
                                                            local r=d[6];
                                                            if h then
                                                                local d=h[D];
                                                                if d then
                                                                    local J2,C2=D+r-1,S(r);
                                                                    f(n,D,J2,1,C2);
                                                                    d[5]=C2;
                                                                    d[4]=1;
                                                                    h[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return n[V[g]];
                                                end;
                                            else
                                                local D,d,r=V[g],H(v[g],(_(H(z,(_(P(z,29),7))),536870911))),C[4];
                                                local J2=H(r[D],338268471);
                                                r[D]=J2;
                                                D,r=C[7],J2+1;
                                                J2=E(D,r);
                                                local C2,v2;
                                                if J2<128 then
                                                    C2,v2=J2,r+1;
                                                else
                                                    local y2=E(D,r+1);
                                                    if y2<128 then
                                                        C2,v2=(J2-128)*128+y2,r+2;
                                                    else
                                                        local N2=E(D,r+2);
                                                        if N2<128 then
                                                            C2,v2=(J2-128)*128+(y2-128)+N2*16384,r+3;
                                                        else
                                                            local V2=E(D,r+3);
                                                            C2,v2=J2-128+(y2-128)*128+(N2-128)*16384+V2%128*2097152+(V2-V2%128)*2097152,r+4;
                                                        end;
                                                    end;
                                                end;
                                                r,J2=d*16843009,v2+C2;
                                                local y2=J2-C2%4;
                                                for C2=v2,y2-1,4 do
                                                    L(D,C2,(H(Q(D,C2),r)));
                                                end;
                                                for r=y2,J2-1,1 do
                                                    q(D,r,(H(E(D,r),d)));
                                                end;
                                                V[g]=8;
                                                v[g]=58;
                                                Y[g]=41;
                                                N[g]=21;
                                            end;elseif e~=132 then
                                            local D,d,r=Y[g],n[v[g]];
                                            repeat
                                                local J2=d%4294967296;
                                                if J2~=J2 then
                                                    r=0;
                                                    break;
                                                end;
                                                r=J2-J2%1;
                                            until true;
                                            n[D]=r;
                                        else
                                            n[Y[g]]=J;
                                        end;
                                    else
                                        if e<138 then
                                            if e~=137 then
                                                n[Y[g]]();
                                            else
                                                n[V[g]]=n[Y[g]][n[v[g]]];
                                            end;
                                        else
                                            if e>=139 then
                                                if e==140 then
                                                    u=O[Y[g]];
                                                    u[5][u[4]][n[v[g]]]=V[g];
                                                else
                                                    n[Y[g]]=n[v[g]]>V[g];
                                                end;
                                            else
                                                n[v[g]][Y[g]]=a[g];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if e>=40 then
                            if e>=60 then
                                if e>=70 then
                                    if e<75 then
                                        if e>=72 then
                                            if e<73 then
                                                j,T,F=p[5],p[7],p[6];
                                                p=p[8];
                                            else
                                                if e==74 then
                                                    n[v[g]]=l[g]*n[V[g]];
                                                else
                                                    n[Y[g]]=n[V[g]]%v[g];
                                                end;
                                            end;
                                        else
                                            if e~=71 then
                                                n[v[g]]=a[g]+n[Y[g]];
                                            else
                                                n[Y[g]]=n[v[g]]%a[g];
                                            end;
                                        end;
                                    else
                                        if e>=78 then
                                            if e<79 then
                                                b,u=(H(v[g],(_(H(i,(_(P(i,29),7))),536870911)))),V[g]+1;
                                                for D=1,Y[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    V[u]=H(V[u],(_(P(b,0),127)));
                                                    v[u]=H(v[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    N[u]=H(N[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                N[g]=21;
                                            else
                                                if e~=80 then
                                                    n[V[g]]=n[v[g]](l[g]);
                                                else
                                                    local D=V[g];
                                                    if R then
                                                        local d=R[D];
                                                        if d then
                                                            d[5]=d;
                                                            d[6]=n[D];
                                                            d[4]=6;
                                                            R[D]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if e>=76 then
                                                if e==77 then
                                                    n[V[g]]={};
                                                else
                                                    n[V[g]]=n[Y[g]]+y[g];
                                                end;
                                            else
                                                g=if n[v[g]]==n[Y[g]]then V[g]else g;
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=65 then
                                        if e>=67 then
                                            if e>=68 then
                                                if e~=69 then
                                                    n[v[g]]=l[g]%n[V[g]];
                                                else
                                                    i=n[V[g]];
                                                end;
                                            else
                                                n[Y[g]](n[v[g]],a[g]);
                                            end;
                                        else
                                            if e~=66 then
                                                n[Y[g]]=n[v[g]]~=n[V[g]];
                                            else
                                                g=if not(n[v[g]]<n[Y[g]])then V[g]else g;
                                            end;
                                        end;
                                    else
                                        if e<62 then
                                            if e~=61 then
                                                g=if n[v[g]]<=Y[g]then V[g]else g;
                                            else
                                                b,u=(H(v[g],(_(H(z,(_(P(z,29),7))),536870911)))),V[g]+1;
                                                for D=1,Y[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    V[u]=H(V[u],(_(P(b,0),127)));
                                                    v[u]=H(v[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    N[u]=H(N[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                N[g]=21;
                                            end;
                                        else
                                            if e<63 then
                                                n[Y[g]]=n[v[g]];
                                                n[Y[g+1]]=n[v[g+1]];
                                                g+=1;
                                            else
                                                if e==64 then
                                                    n[v[g]]=v;
                                                else
                                                    n[v[g]]=H(n[V[g]],n[Y[g]]);
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e>=50 then
                                    if e>=55 then
                                        if e<57 then
                                            if e==56 then
                                                g=if n[v[g]]~=Y[g]then V[g]else g;
                                            else
                                                n[Y[g]]=V[g]-n[v[g]];
                                            end;
                                        else
                                            if e<58 then
                                                n[Y[g]]=n[v[g]]~=V[g];elseif e~=59 then
                                                n[V[g]]=y[g]~=n[Y[g]];
                                            else
                                                n[Y[g]]=y[g]..n[V[g]];
                                            end;
                                        end;
                                    else
                                        if e>=52 then
                                            if e>=53 then
                                                if e~=54 then
                                                    n[Y[g]]=n[v[g]]<=n[V[g]];
                                                else
                                                    n[V[g]]=M[y[g]];
                                                end;
                                            else
                                                local D,d,r=v[g],l[g],n[V[g]];
                                                local J2,C2=_(d,4294967295),_(r,4294967295);
                                                local d,r,v2,y2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                C2=_(d*v2+K(_(d*y2+r*v2,65535),16),4294967295);
                                                J2=nil;
                                                repeat
                                                    v2=C2%4294967296;
                                                    if v2~=v2 then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=v2-v2%1;
                                                until true;
                                                n[D]=J2;
                                            end;elseif e~=51 then
                                            n[v[g]]=#n[Y[g]];
                                        else
                                            local D,d,r=V[g],Y[g],n[v[g]];
                                            local J2,C2=_(d,4294967295),_(r,4294967295);
                                            local r,v2,y2,N2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                            d=_(r*y2+K(_(r*N2+v2*y2,65535),16),4294967295);
                                            C2=nil;
                                            repeat
                                                r=d%4294967296;
                                                if r~=r then
                                                    C2=0;
                                                    break;
                                                end;
                                                C2=r-r%1;
                                            until true;
                                            n[D]=C2;
                                        end;
                                    end;
                                else
                                    if e>=45 then
                                        if e<47 then
                                            if e~=46 then
                                                X=Y[g];
                                                g=V[g]+1;
                                                break;
                                            else
                                                g=if n[Y[g]]then V[g]else v[g];
                                            end;
                                        else
                                            if e<48 then
                                                n[v[g]](U(n[V[g]],1,n[V[g]].n));elseif e~=49 then
                                                n[V[g]]=n[Y[g]]+v[g];
                                            else
                                                n[Y[g]]=n[V[g]]-v[g];
                                            end;
                                        end;
                                    else
                                        if e>=42 then
                                            if e<43 then
                                                u,b=v[g],n[V[g]];
                                                n[u+1]=b;
                                                n[u]=b[l[g]];
                                            else
                                                if e~=44 then
                                                    u,b,k=Y[g],v[g],V[g];
                                                    o,W=u+k-1,u+b;
                                                    t=n[W];
                                                    Z=t.n;
                                                    x=b+Z-1;
                                                    t.n=x;
                                                    f(t,1,Z,b,t);
                                                    f(n,u+1,W-1,1,t);
                                                    c=A(n[u](U(t,1,t.n)));
                                                    f(c,1,k,u,n);
                                                else
                                                    n[Y[g]]=n[V[g]]>=v[g];
                                                end;
                                            end;
                                        else
                                            if e==41 then
                                                n[Y[g]][n[V[g]]]=y[g];
                                            else
                                                j+=F;
                                                u=if F<=0 then j>=T else j<=T;
                                                if u then
                                                    n[Y[g]]=j;
                                                    g=V[g];
                                                else
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e<20 then
                                if e>=10 then
                                    if e>=15 then
                                        if e>=17 then
                                            if e<18 then
                                                u=O[V[g]];
                                                u[5][u[4]][n[v[g]]]=n[Y[g]];
                                            else
                                                if e==19 then
                                                    n[v[g]]=B;
                                                else
                                                    g=if n[V[g]]<Y[g]then v[g]else g;
                                                end;
                                            end;
                                        else
                                            if e==16 then
                                                n[V[g]]=n[Y[g]]>=n[v[g]];
                                            else
                                                n[Y[g]]=O[v[g]];
                                            end;
                                        end;
                                    else
                                        if e>=12 then
                                            if e>=13 then
                                                if e~=14 then
                                                    if R then
                                                        for D in m,R,nil do
                                                            if R then
                                                                local d=R[D];
                                                                if d then
                                                                    d[5]=d;
                                                                    d[6]=n[D];
                                                                    d[4]=6;
                                                                    R[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for D,d in m,h,nil do
                                                            local r=d[6];
                                                            if h then
                                                                local d=h[D];
                                                                if d then
                                                                    local J2=S(r);
                                                                    f(n,D,D+r-1,1,J2);
                                                                    d[5]=J2;
                                                                    d[4]=1;
                                                                    h[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return n[v[g]](n[Y[g]],a[g]);
                                                else
                                                    n[V[g]]=n[v[g]][Y[g]];
                                                end;
                                            else
                                                n[V[g]](n[v[g]],n[Y[g]]);
                                            end;elseif e==11 then
                                            n[Y[g]]=V[g];
                                        else
                                            n[Y[g]]=n[V[g]]==n[v[g]];
                                        end;
                                    end;
                                else
                                    if e>=5 then
                                        if e<7 then
                                            if e~=6 then
                                                if R then
                                                    for D in m,R,nil do
                                                        if R then
                                                            local d=R[D];
                                                            if d then
                                                                d[5]=d;
                                                                d[6]=n[D];
                                                                d[4]=6;
                                                                R[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for D,d in m,h,nil do
                                                        local r=d[6];
                                                        if h then
                                                            local d=h[D];
                                                            if d then
                                                                local J2,C2=D+r,S(r);
                                                                f(n,D,J2-1,1,C2);
                                                                d[5]=C2;
                                                                d[4]=1;
                                                                h[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return y[g];
                                            else
                                                z=n[V[g]];
                                            end;
                                        else
                                            if e>=8 then
                                                if e==9 then
                                                    n[Y[g]]=not n[v[g]];
                                                else
                                                    n[V[g]]=n[Y[g]]>n[v[g]];
                                                end;
                                            else
                                                n[v[g]]=n[Y[g]]<=V[g];
                                            end;
                                        end;
                                    else
                                        if e>=2 then
                                            if e<3 then
                                                n[Y[g]]=N;
                                            else
                                                if e~=4 then
                                                    n[v[g]]=n[V[g]]<n[Y[g]];
                                                else
                                                    u=Y[g];
                                                    local D,d,r=j();
                                                    if D then
                                                        n[u+1]=d;
                                                        n[u+2]=r;
                                                        g=v[g];
                                                    else
                                                    end;
                                                    b,k,o=D,d,r;
                                                end;
                                            end;
                                        else
                                            if e==1 then
                                                g=if n[v[g]]~=n[V[g]]then Y[g]else g;
                                            else
                                                n[V[g]]=Y[g]+n[v[g]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e>=30 then
                                    if e>=35 then
                                        if e<37 then
                                            if e~=36 then
                                                n[Y[g]]=J[a[g]];
                                            else
                                                g=Y[g];
                                            end;
                                        else
                                            if e<38 then
                                                n[Y[g]]=A(n[V[g]](U(n[v[g]],1,n[v[g]].n)));
                                            else
                                                if e==39 then
                                                    n[V[g]]=J[v[g]];
                                                    n[V[g+1]]=y[g+1];
                                                    g+=1;
                                                else
                                                    local D,d,r=v[g],n[Y[g]],n[V[g]];
                                                    local J2,C2=_(d,4294967295),_(r,4294967295);
                                                    local r,v2,y2,N2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                    C2=_(r*y2+K(_(r*N2+v2*y2,65535),16),4294967295);
                                                    d=nil;
                                                    repeat
                                                        r=C2%4294967296;
                                                        if r~=r then
                                                            d=0;
                                                            break;
                                                        end;
                                                        d=r-r%1;
                                                    until true;
                                                    n[D]=d;
                                                end;
                                            end;
                                        end;
                                    else
                                        if e>=32 then
                                            if e>=33 then
                                                if e~=34 then
                                                    n[V[g]]=O[Y[g]][y[g]];
                                                else
                                                    B=n[V[g]];
                                                end;
                                            else
                                                n[V[g]](l[g]);
                                            end;
                                        else
                                            if e~=31 then
                                                u,b,k,o=H(z,_(P(z,14),262143),(_(P(z,28),15))),Y[g],V[g],v[g];
                                                W=o<16384 and 7 or(o<2097152 and 14 or 21);
                                                t,Z=P(o,W),_(o,K(1,W)-1);
                                                V[g]=H(k,32,(_(u,127)));
                                                Y[g]=H(b,78,(_(P(u,14),127)));
                                                N[g]=H(t,124,(_(P(u,21),127)));
                                                v[g]=H(Z,35,(_(P(u,7),127)));
                                                g=g-1;
                                            else
                                                local D,d,r=V[g],n[Y[g]],y[g];
                                                local J2,C2=_(d,4294967295),_(r,4294967295);
                                                local d,r,v2,y2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                J2=_(d*v2+K(_(d*y2+r*v2,65535),16),4294967295);
                                                d=nil;
                                                repeat
                                                    y2=J2%4294967296;
                                                    if y2~=y2 then
                                                        d=0;
                                                        break;
                                                    end;
                                                    d=y2-y2%1;
                                                until true;
                                                n[D]=d;
                                            end;
                                        end;
                                    end;
                                else
                                    if e<25 then
                                        if e>=22 then
                                            if e>=23 then
                                                if e==24 then
                                                    n[v[g]]=n[V[g]]+n[Y[g]];
                                                else
                                                    u,b,k=Y[g],v[g],V[g];
                                                    o=u+b;
                                                    n[u]=A(n[u](U(n,u+1,o)));
                                                end;
                                            else
                                                local D,d,r=V[g],v[g],l[g];
                                                local J2,C2=_(d,4294967295),_(r,4294967295);
                                                local r,v2,y2,N2=_(J2,65535),P(J2,16),_(C2,65535),P(C2,16);
                                                C2=_(r*y2+K(_(r*N2+v2*y2,65535),16),4294967295);
                                                y2=nil;
                                                repeat
                                                    d=C2%4294967296;
                                                    if d~=d then
                                                        y2=0;
                                                        break;
                                                    end;
                                                    y2=d-d%1;
                                                until true;
                                                n[D]=y2;
                                            end;
                                        else
                                            if e~=21 then
                                                n[v[g]][V[g]]=n[Y[g]];
                                            end;
                                        end;
                                    else
                                        if e>=27 then
                                            if e<28 then
                                                p,u={[6]=F,[8]=p,[5]=j,[7]=T},V[g];
                                                F,T=n[u+2]+0,n[u+1]+0;
                                                j=n[u]-F;
                                                g=Y[g];
                                            else
                                                if e~=29 then
                                                    n[v[g]]=n[V[g]]<l[g];
                                                else
                                                    u=v[g];
                                                    k=u+Y[g];
                                                    if R then
                                                        for D in m,R,nil do
                                                            if R then
                                                                local d=R[D];
                                                                if d then
                                                                    d[5]=d;
                                                                    d[6]=n[D];
                                                                    d[4]=6;
                                                                    R[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    if h then
                                                        for D,d in m,h,nil do
                                                            local r=d[6];
                                                            if h then
                                                                local d=h[D];
                                                                if d then
                                                                    local J2,C2=D+r,S(r);
                                                                    f(n,D,J2-1,1,C2);
                                                                    d[5]=C2;
                                                                    d[4]=1;
                                                                    h[D]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return n[u](U(n,u+1,k));
                                                end;
                                            end;
                                        else
                                            if e==26 then
                                                n[Y[g]]=C;
                                            else
                                                n[V[g]][n[Y[g]]]=v[g];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    g=g+1;
                end;
            else
            end;
            if X==243 then
                while true do
                    local e,D=V[g];
                    if e>=82 then
                        if e<123 then
                            if e<102 then
                                if e>=92 then
                                    if e>=97 then
                                        if e<99 then
                                            if e~=98 then
                                                n[Y[g]]=J[y[g]];
                                            else
                                                local d,r,J2=v[g],H(Y[g],(_(H(z,(_(P(z,29),7))),536870911))),C[4];
                                                local C2=H(J2[d],338268471);
                                                J2[d]=C2;
                                                J2,d=C[7],C2+1;
                                                C2=E(J2,d);
                                                local v2,y2;
                                                if C2<128 then
                                                    v2,y2=C2,d+1;
                                                else
                                                    local N2=E(J2,d+1);
                                                    if N2<128 then
                                                        v2,y2=(C2-128)*128+N2,d+2;
                                                    else
                                                        local V2=E(J2,d+2);
                                                        if V2<128 then
                                                            v2,y2=(C2-128)*128+(N2-128)+V2*16384,d+3;
                                                        else
                                                            local a2=E(J2,d+3);
                                                            v2,y2=C2-128+(N2-128)*128+(V2-128)*16384+a2%128*2097152+(a2-a2%128)*2097152,d+4;
                                                        end;
                                                    end;
                                                end;
                                                C2,d=r*16843009,y2+v2;
                                                local N2=d-v2%4;
                                                for v2=y2,N2-1,4 do
                                                    L(J2,v2,(H(Q(J2,v2),C2)));
                                                end;
                                                for C2=N2,d-1,1 do
                                                    q(J2,C2,(H(E(J2,C2),r)));
                                                end;
                                                v[g]=204;
                                                Y[g]=217;
                                                N[g]=74;
                                                V[g]=121;
                                            end;
                                        else
                                            if e<100 then
                                                n[N[g]]=l[g]*n[v[g]];
                                            else
                                                if e==101 then
                                                    u,b,k=N[g],Y[g],v[g];
                                                    o=u+b;
                                                    n[u]=A(n[u](U(n,u+1,o)));
                                                else
                                                    n[N[g]]=n[v[g]]*n[Y[g]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if e>=94 then
                                            if e<95 then
                                                local d,r,J2=v[g],N[g],C[4];
                                                local C2=H(J2[d],338268471);
                                                J2[d]=C2;
                                                d,J2=C[7],C2+1;
                                                C2=E(d,J2);
                                                local v2,y2;
                                                if C2<128 then
                                                    v2,y2=C2,J2+1;
                                                else
                                                    local N2=E(d,J2+1);
                                                    if N2<128 then
                                                        v2,y2=(C2-128)*128+N2,J2+2;
                                                    else
                                                        local V2=E(d,J2+2);
                                                        if V2<128 then
                                                            v2,y2=(C2-128)*128+(N2-128)+V2*16384,J2+3;
                                                        else
                                                            local a2=E(d,J2+3);
                                                            v2,y2=C2-128+(N2-128)*128+(V2-128)*16384+a2%128*2097152+(a2-a2%128)*2097152,J2+4;
                                                        end;
                                                    end;
                                                end;
                                                C2,J2=r*16843009,y2+v2;
                                                local N2=J2-v2%4;
                                                for v2=y2,N2-1,4 do
                                                    L(d,v2,(H(Q(d,v2),C2)));
                                                end;
                                                for C2=N2,J2-1,1 do
                                                    q(d,C2,(H(E(d,C2),r)));
                                                end;
                                                v[g]=159;
                                                N[g]=140;
                                                Y[g]=29;
                                                V[g]=121;
                                            else
                                                if e==96 then
                                                    n[N[g]]=J[v[g]];
                                                else
                                                    g=if not(v[g]<=n[Y[g]])then N[g]else g;
                                                end;
                                            end;
                                        else
                                            if e~=93 then
                                                n[Y[g]]=J;
                                            else
                                                n[N[g]]=M[l[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=87 then
                                        if e<89 then
                                            if e~=88 then
                                                O[v[g]][G[g]]=n[Y[g]];
                                            else
                                                n[Y[g]](n[v[g]],G[g]);
                                            end;
                                        else
                                            if e<90 then
                                                n[Y[g]]=B;
                                            else
                                                if e==91 then
                                                    u=O[Y[g]];
                                                    u[5][u[4]]=y[g];
                                                else
                                                    i=n[v[g]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if e<84 then
                                            if e~=83 then
                                                n[N[g]]=J[v[g]];
                                                n[Y[g+1]]=G[g+1];
                                                u=v[g+2];
                                                b,k,o=n[u],n[u+1],n[u+2];
                                                n[u]=b(k,o);
                                                g+=2;
                                            else
                                                X=N[g];
                                                g=Y[g]+1;
                                                break;
                                            end;
                                        else
                                            if e>=85 then
                                                if e==86 then
                                                    n[v[g]]=n[N[g]]==n[Y[g]];
                                                else
                                                    n[N[g]]=not n[v[g]];
                                                end;
                                            else
                                                u=v[g];
                                                k=u+Y[g];
                                                if R then
                                                    for d in m,R,nil do
                                                        if R then
                                                            local r=R[d];
                                                            if r then
                                                                r[5]=r;
                                                                r[6]=n[d];
                                                                r[4]=6;
                                                                R[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for d,r in m,h,nil do
                                                        local J2=r[6];
                                                        if h then
                                                            local r=h[d];
                                                            if r then
                                                                local C2,v2=d+J2-1,S(J2);
                                                                f(n,d,C2,1,v2);
                                                                r[5]=v2;
                                                                r[4]=1;
                                                                h[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[u](U(n,u+1,k));
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e<112 then
                                    if e>=107 then
                                        if e<109 then
                                            if e==108 then
                                                n[N[g]][l[g]]=n[v[g]];
                                            else
                                                n[v[g]](G[g],l[g]);
                                            end;
                                        else
                                            if e<110 then
                                                u=v[g];
                                                b,k,o=n[u],n[u+1],n[u+2];
                                                n[u]=b(k,o);
                                            else
                                                if e~=111 then
                                                    n[N[g]]=S(v[g]);
                                                else
                                                    n[v[g]]=#n[N[g]];
                                                end;
                                            end;
                                        end;
                                    else
                                        if e>=104 then
                                            if e>=105 then
                                                if e~=106 then
                                                    n[v[g]]=O[N[g]][l[g]];
                                                else
                                                    n[v[g]][Y[g]]=G[g];
                                                end;
                                            else
                                                u,b,k=N[g],v[g],Y[g];
                                                o,W=u+k-1,u+b;
                                                t=n[W];
                                                Z=t.n;
                                                x=b+Z-1;
                                                t.n=x;
                                                f(t,1,Z,b,t);
                                                f(n,u+1,W-1,1,t);
                                                c=A(n[u](U(t,1,t.n)));
                                                f(c,1,k,u,n);
                                            end;
                                        else
                                            if e==103 then
                                                n[N[g]]=v[g]+n[Y[g]];
                                            else
                                                n[Y[g]]=n[N[g]]>v[g];
                                            end;
                                        end;
                                    end;
                                else
                                    if e<117 then
                                        if e<114 then
                                            if e~=113 then
                                                u=O[v[g]];
                                                n[N[g]]=u[5][u[4]];
                                            else
                                                n[Y[g]+n[v[g]]]=n[N[g]];
                                            end;
                                        else
                                            if e>=115 then
                                                if e~=116 then
                                                    n[v[g]]=n[N[g]]%l[g];
                                                else
                                                    J[y[g]]=G[g];
                                                end;
                                            else
                                                u,b=v[g],n[N[g]];
                                                n[u+1]=b;
                                                n[u]=b[l[g]];
                                            end;
                                        end;
                                    else
                                        if e<120 then
                                            if e<118 then
                                                g=n[v[g]];
                                            else
                                                if e==119 then
                                                    n[N[g]]=n[Y[g]](U(n[v[g]],1,n[v[g]].n));
                                                else
                                                    u,b,k=Y[g],N[g],v[g];
                                                    o=u+b;
                                                    W=n[o];
                                                    t=W.n;
                                                    Z=b+t-1;
                                                    W.n=Z;
                                                    f(W,1,t,b,W);
                                                    f(n,u+1,o-1,1,W);
                                                    n[u]=A(n[u](U(W,1,W.n)));
                                                end;
                                            end;
                                        else
                                            if e<121 then
                                                O[Y[g]][y[g]]=G[g];
                                            else
                                                g=if e==122 then if n[N[g]]==y[g]then Y[g]else g else g;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e<143 then
                                if e<133 then
                                    if e>=128 then
                                        if e>=130 then
                                            if e<131 then
                                                n[Y[g]]=n[N[g]]+n[v[g]];
                                            else
                                                if e==132 then
                                                    u,b,k=Y[g],N[g],v[g];
                                                    o,W=n[u],u+b;
                                                    t=n[W];
                                                    f(n,u+1,W-1,k+1,o);
                                                    f(t,1,t.n,k+b,o);
                                                else
                                                    n[N[g]][v[g]]=n[Y[g]];
                                                end;
                                            end;
                                        else
                                            if e~=129 then
                                                n[N[g]]=C;
                                                n[N[g+1]]=N;
                                                n[Y[g+2]]=v;
                                                n[Y[g+3]]=Y;
                                                g+=3;
                                            else
                                                if R then
                                                    for d in m,R,nil do
                                                        if R then
                                                            local r=R[d];
                                                            if r then
                                                                r[5]=r;
                                                                r[6]=n[d];
                                                                r[4]=6;
                                                                R[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for d,r in m,h,nil do
                                                        local J2=r[6];
                                                        if h then
                                                            local r=h[d];
                                                            if r then
                                                                local C2=S(J2);
                                                                f(n,d,d+J2-1,1,C2);
                                                                r[5]=C2;
                                                                r[4]=1;
                                                                h[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            end;
                                        end;
                                    else
                                        if e<125 then
                                            if e==124 then
                                                n[Y[g]]=n[N[g]]==y[g];
                                            else
                                                n[v[g]]=n[N[g]]~=Y[g];
                                            end;
                                        else
                                            if e>=126 then
                                                if e==127 then
                                                    n[Y[g]](G[g]);
                                                else
                                                    b,u=(H(Y[g],(_(H(i,(_(P(i,29),7))),536870911)))),v[g]+1;
                                                    for d=1,N[g],1 do
                                                        b=_(H(b,(K(b,13))),536870911);
                                                        b=H(b,(P(b,13)));
                                                        b=_(H(b,(K(b,14))),536870911);
                                                        v[u]=H(v[u],(_(P(b,0),127)));
                                                        Y[u]=H(Y[u],(_(P(b,7),127)));
                                                        N[u]=H(N[u],(_(P(b,14),127)));
                                                        V[u]=H(V[u],(_(P(b,21),127)));
                                                        u=u+1;
                                                    end;
                                                    V[g]=121;
                                                end;
                                            else
                                                local d;
                                                local r=G[g];
                                                if r then
                                                    local J2=#r/3;
                                                    if J2>0 then
                                                        d={};
                                                        local C2,v2=R,h;
                                                        for y2=1,J2,1 do
                                                            local J2=(y2-1)*3;
                                                            local N2,V2=r[J2+3],r[J2+2];
                                                            if N2==1 then
                                                                C2=if not C2 then{}else C2;
                                                                local a2=C2[V2];
                                                                if not a2 then
                                                                    a2={[4]=V2,[5]=n};
                                                                    C2[V2]=a2;
                                                                else
                                                                end;
                                                                d[y2]=a2;
                                                            else
                                                                if N2==2 then
                                                                    d[y2]=n[V2];
                                                                else
                                                                    if N2==3 then
                                                                        d[y2]=O[V2];
                                                                    else
                                                                        if N2==0 then
                                                                            v2=if not v2 then{}else v2;
                                                                            local N2=v2[V2];
                                                                            if not N2 then
                                                                                N2={[5]=n,[4]=V2,[6]=r[J2+1]};
                                                                                v2[V2]=N2;
                                                                            else
                                                                            end;
                                                                            d[y2]=N2;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        R,h=C2,v2;
                                                    else
                                                    end;
                                                else
                                                end;
                                                b=l[g](d,nil,nil);
                                                s(b,M);
                                                n[v[g]]=b;
                                                u=d;
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=138 then
                                        if e>=140 then
                                            if e>=141 then
                                                if e~=142 then
                                                    local d,r,J2=Y[g],n[N[g]],n[v[g]];
                                                    local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                    local r,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                    v2=_(r*N2+K(_(r*V2+y2*N2,65535),16),4294967295);
                                                    J2=nil;
                                                    repeat
                                                        N2=v2%4294967296;
                                                        if N2~=N2 then
                                                            J2=0;
                                                            break;
                                                        end;
                                                        J2=N2-N2%1;
                                                    until true;
                                                    n[d]=J2;
                                                else
                                                    local d,r,J2=v[g],G[g];
                                                    repeat
                                                        local C2=r%4294967296;
                                                        if C2~=C2 then
                                                            J2=0;
                                                            break;
                                                        end;
                                                        J2=C2-C2%1;
                                                    until true;
                                                    n[d]=J2;
                                                end;
                                            else
                                                u,b,k,o=H(z,_(P(z,14),262143),(_(P(z,28),15))),Y[g],N[g],v[g];
                                                W=b<2097152 and 7 or 14;
                                                t,Z=P(b,W),_(b,K(1,W)-1);
                                                v[g]=H(o,19,(_(u,127)));
                                                N[g]=H(k,72,(_(P(u,14),127)));
                                                Y[g]=H(Z,65,(_(P(u,7),127)));
                                                V[g]=H(t,27,(_(P(u,21),127)));
                                                g=g-1;
                                            end;
                                        else
                                            if e~=139 then
                                                j+=F;
                                                u=if F<=0 then j>=T else j<=T;
                                                if u then
                                                    n[N[g]]=j;
                                                    g=Y[g];
                                                else
                                                end;
                                            else
                                                if R then
                                                    for d in m,R,nil do
                                                        if R then
                                                            local r=R[d];
                                                            if r then
                                                                r[5]=r;
                                                                r[6]=n[d];
                                                                r[4]=6;
                                                                R[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for d,r in m,h,nil do
                                                        local J2=r[6];
                                                        if h then
                                                            local r=h[d];
                                                            if r then
                                                                local C2=S(J2);
                                                                f(n,d,d+J2-1,1,C2);
                                                                r[5]=C2;
                                                                r[4]=1;
                                                                h[d]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[N[g]];
                                            end;
                                        end;
                                    else
                                        if e<135 then
                                            if e==134 then
                                                n[N[g]]=C;
                                            else
                                                n[Y[g]]=n[v[g]]==N[g];
                                            end;
                                        else
                                            if e<136 then
                                                g=if n[N[g]]<n[v[g]]then Y[g]else g;
                                            else
                                                if e==137 then
                                                    n[v[g]]=n[Y[g]]<=N[g];
                                                else
                                                    g=if Y[g]<n[v[g]]then N[g]else g;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e<153 then
                                    if e<148 then
                                        if e>=145 then
                                            if e>=146 then
                                                if e==147 then
                                                    n[v[g]]=i;
                                                else
                                                    j,T=p[5],p[7];
                                                    F,p=p[6],p[8];
                                                end;
                                            else
                                                z=n[v[g]];
                                            end;
                                        else
                                            if e==144 then
                                                local d,r,J2=Y[g],n[v[g]];
                                                repeat
                                                    local C2=r%4294967296;
                                                    if C2~=C2 then
                                                        J2=0;
                                                        break;
                                                    end;
                                                    J2=C2-C2%1;
                                                until true;
                                                n[d]=J2;
                                            else
                                                g=n[N[g]];
                                            end;
                                        end;
                                    else
                                        if e<150 then
                                            if e~=149 then
                                                n[Y[g]]=n[v[g]]-G[g];
                                            else
                                                n[v[g]]=n[Y[g]]-N[g];
                                            end;
                                        else
                                            if e>=151 then
                                                if e~=152 then
                                                    g=if n[Y[g]]then v[g]else N[g];
                                                else
                                                    local d,r,J2=Y[g],N[g],y[g];
                                                    local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                    local y2,N2,V2,a2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                    J2=_(y2*V2+K(_(y2*a2+N2*V2,65535),16),4294967295);
                                                    v2=nil;
                                                    repeat
                                                        r=J2%4294967296;
                                                        if r~=r then
                                                            v2=0;
                                                            break;
                                                        end;
                                                        v2=r-r%1;
                                                    until true;
                                                    n[d]=v2;
                                                end;
                                            else
                                                n[Y[g]]=O[v[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=158 then
                                        if e>=161 then
                                            if e<162 then
                                                n[v[g]]=N[g]-n[Y[g]];
                                            else
                                                if e==163 then
                                                    local d,r,J2=v[g],Y[g],n[N[g]];
                                                    local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                    local r,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                    J2=_(r*N2+K(_(r*V2+y2*N2,65535),16),4294967295);
                                                    V2=nil;
                                                    repeat
                                                        C2=J2%4294967296;
                                                        if C2~=C2 then
                                                            V2=0;
                                                            break;
                                                        end;
                                                        V2=C2-C2%1;
                                                    until true;
                                                    n[d]=V2;
                                                else
                                                    g=if n[N[g]]~=v[g]then Y[g]else g;
                                                end;
                                            end;
                                        else
                                            if e>=159 then
                                                if e~=160 then
                                                    b,u=(H(Y[g],(_(H(z,(_(P(z,29),7))),536870911)))),v[g]+1;
                                                    for d=1,N[g],1 do
                                                        b=_(H(b,(K(b,13))),536870911);
                                                        b=H(b,(P(b,13)));
                                                        b=_(H(b,(K(b,14))),536870911);
                                                        v[u]=H(v[u],(_(P(b,0),127)));
                                                        Y[u]=H(Y[u],(_(P(b,7),127)));
                                                        N[u]=H(N[u],(_(P(b,14),127)));
                                                        V[u]=H(V[u],(_(P(b,21),127)));
                                                        u=u+1;
                                                    end;
                                                    V[g]=121;
                                                else
                                                    D=p;
                                                    p,u={[6]=F,[8]=D,[5]=j,[7]=T},N[g];
                                                    F,T=n[u+2]+0,n[u+1]+0;
                                                    j=n[u]-F;
                                                    g=Y[g];
                                                end;
                                            else
                                                n[v[g]]=n[N[g]]~=l[g];
                                            end;
                                        end;
                                    else
                                        if e<155 then
                                            if e~=154 then
                                                u=n[Y[g]];
                                                n[N[g]]=A(U(u,v[g],u.n));
                                            else
                                                n[Y[g]]=V;
                                            end;
                                        else
                                            if e<156 then
                                                n[v[g]]=l[g]+G[g];
                                            else
                                                if e~=157 then
                                                    n[N[g]]=n[Y[g]]<=y[g];
                                                else
                                                    g=if n[v[g]]~=n[N[g]]then Y[g]else g;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if e>=41 then
                            if e>=61 then
                                if e<71 then
                                    if e>=66 then
                                        if e>=68 then
                                            if e<69 then
                                                g=if n[N[g]]==n[Y[g]]then v[g]else g;
                                            else
                                                if e==70 then
                                                    J[v[g]]=n[N[g]];
                                                else
                                                    n[v[g]]=n[Y[g]]~=n[N[g]];
                                                end;
                                            end;
                                        else
                                            if e==67 then
                                                n[N[g]](n[Y[g]]);
                                            else
                                                n[v[g]]={};
                                            end;
                                        end;
                                    else
                                        if e<63 then
                                            if e==62 then
                                                n[v[g]]=n[N[g]];
                                            else
                                                local d,r,J2=Y[g],v[g],N[g];
                                                local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                local r,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                v2=_(r*N2+K(_(r*V2+y2*N2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    J2=v2%4294967296;
                                                    if J2~=J2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=J2-J2%1;
                                                until true;
                                                n[d]=N2;
                                            end;elseif e<64 then
                                            n[v[g]]=-n[N[g]];elseif e~=65 then
                                            n[Y[g]]=n[v[g]]//N[g];
                                        else
                                            n[Y[g]]=y[g]-n[N[g]];
                                        end;
                                    end;
                                else
                                    if e>=76 then
                                        if e>=79 then
                                            if e>=80 then
                                                if e~=81 then
                                                    b,u=N[g],v[g]+1;
                                                    for d=1,Y[g],1 do
                                                        b=_(H(b,(K(b,13))),536870911);
                                                        b=H(b,(P(b,13)));
                                                        b=_(H(b,(K(b,14))),536870911);
                                                        v[u]=H(v[u],(_(P(b,0),127)));
                                                        Y[u]=H(Y[u],(_(P(b,7),127)));
                                                        N[u]=H(N[u],(_(P(b,14),127)));
                                                        V[u]=H(V[u],(_(P(b,21),127)));
                                                        u=u+1;
                                                    end;
                                                    V[g]=121;
                                                else
                                                    local d=Y[g];
                                                    if R then
                                                        local r=R[d];
                                                        if r then
                                                            r[5]=r;
                                                            r[6]=n[d];
                                                            r[4]=6;
                                                            R[d]=nil;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                g=if n[v[g]]==N[g]then Y[g]else g;
                                            end;
                                        else
                                            if e<77 then
                                                n[v[g]]=G[g]+n[Y[g]];elseif e==78 then
                                                n[v[g]]=n[Y[g]](G[g]);
                                            else
                                                n[Y[g]]=v[g]^n[N[g]];
                                            end;
                                        end;
                                    else
                                        if e<73 then
                                            if e==72 then
                                                local d,r,J2=v[g],n[N[g]],Y[g];
                                                local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                local J2,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                r=_(J2*N2+K(_(J2*V2+y2*N2,65535),16),4294967295);
                                                N2=nil;
                                                repeat
                                                    v2=r%4294967296;
                                                    if v2~=v2 then
                                                        N2=0;
                                                        break;
                                                    end;
                                                    N2=v2-v2%1;
                                                until true;
                                                n[d]=N2;
                                            else
                                                n[N[g]]=n[Y[g]][y[g]];
                                            end;
                                        else
                                            if e<74 then
                                                local d,r,J2=Y[g],G[g],n[v[g]];
                                                local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                local J2,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                v2=_(J2*N2+K(_(J2*V2+y2*N2,65535),16),4294967295);
                                                r=nil;
                                                repeat
                                                    y2=v2%4294967296;
                                                    if y2~=y2 then
                                                        r=0;
                                                        break;
                                                    end;
                                                    r=y2-y2%1;
                                                until true;
                                                n[d]=r;
                                            else
                                                if e==75 then
                                                    n[N[g]]=J[v[g]];
                                                    n[Y[g+1]]=G[g+1];
                                                    g+=1;
                                                else
                                                    g=if n[Y[g]]<N[g]then v[g]else g;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if e<51 then
                                    if e>=46 then
                                        if e>=48 then
                                            if e<49 then
                                                n[N[g]]=n[Y[g]]-n[v[g]];elseif e~=50 then
                                                n[v[g]]=l[g]<=G[g];
                                            else
                                                n[N[g]]=n[v[g]]%n[Y[g]];
                                            end;
                                        else
                                            if e==47 then
                                                g=if n[N[g]]~=y[g]then Y[g]else g;
                                            else
                                                local d,r,J2=Y[g],G[g],v[g];
                                                local C2,v2=_(r,4294967295),_(J2,4294967295);
                                                local y2,N2,V2,a2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                                J2=_(y2*V2+K(_(y2*a2+N2*V2,65535),16),4294967295);
                                                r=nil;
                                                repeat
                                                    y2=J2%4294967296;
                                                    if y2~=y2 then
                                                        r=0;
                                                        break;
                                                    end;
                                                    r=y2-y2%1;
                                                until true;
                                                n[d]=r;
                                            end;
                                        end;
                                    else
                                        if e>=43 then
                                            if e<44 then
                                                n[N[g]][n[v[g]]]=l[g];elseif e==45 then
                                                n[Y[g]]=n[N[g]]>=n[v[g]];
                                            else
                                                n[Y[g]]=n[v[g]][n[N[g]]];
                                            end;
                                        else
                                            if e~=42 then
                                                n[v[g]]=n[N[g]](n[Y[g]]);
                                            else
                                                u,b,k=N[g],v[g],Y[g];
                                                o=n[u];
                                                f(n,u+1,u+b,k+1,o);
                                            end;
                                        end;
                                    end;
                                else
                                    if e<56 then
                                        if e>=53 then
                                            if e<54 then
                                                n[Y[g]]=n[N[g]]*y[g];
                                            else
                                                if e==55 then
                                                    n[N[g]]=n[Y[g]]>y[g];
                                                else
                                                    u=O[N[g]];
                                                    u[5][u[4]]=n[v[g]];
                                                end;
                                            end;
                                        else
                                            if e~=52 then
                                                n[Y[g]]=n[N[g]]/v[g];
                                            else
                                                n[Y[g]]=_(n[N[g]],v[g]);
                                            end;
                                        end;
                                    else
                                        if e<58 then
                                            if e==57 then
                                                n[v[g]]=n[Y[g]]<=n[N[g]];
                                            else
                                                g=if n[Y[g]]<=N[g]then v[g]else g;
                                            end;
                                        else
                                            if e<59 then
                                                n[v[g]]=n[N[g]]+Y[g];elseif e~=60 then
                                                n[Y[g]]=n[v[g]]//n[N[g]];
                                            else
                                                local d,r,J2=v[g],H(Y[g],(_(H(i,(_(P(i,29),7))),536870911))),C[4];
                                                local C2=H(J2[d],338268471);
                                                J2[d]=C2;
                                                d,J2=C[7],C2+1;
                                                C2=E(d,J2);
                                                local v2,y2;
                                                if C2<128 then
                                                    v2,y2=C2,J2+1;
                                                else
                                                    local N2=E(d,J2+1);
                                                    if N2<128 then
                                                        v2,y2=(C2-128)*128+N2,J2+2;
                                                    else
                                                        local V2=E(d,J2+2);
                                                        if V2<128 then
                                                            v2,y2=(C2-128)*128+(N2-128)+V2*16384,J2+3;
                                                        else
                                                            local a2=E(d,J2+3);
                                                            v2,y2=C2-128+(N2-128)*128+(V2-128)*16384+a2%128*2097152+(a2-a2%128)*2097152,J2+4;
                                                        end;
                                                    end;
                                                end;
                                                C2,J2=r*16843009,y2+v2;
                                                local N2=J2-v2%4;
                                                for v2=y2,N2-1,4 do
                                                    L(d,v2,(H(Q(d,v2),C2)));
                                                end;
                                                for C2=N2,J2-1,1 do
                                                    q(d,C2,(H(E(d,C2),r)));
                                                end;
                                                v[g]=26;
                                                Y[g]=116;
                                                N[g]=79;
                                                V[g]=121;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e>=20 then
                                if e<30 then
                                    if e>=25 then
                                        if e>=27 then
                                            if e>=28 then
                                                if e~=29 then
                                                    n[Y[g]]=v;
                                                else
                                                    n[v[g]][n[N[g]]]=n[Y[g]];
                                                end;
                                            else
                                                n[N[g]]();
                                            end;elseif e~=26 then
                                            n[Y[g]]=n[N[g]]();
                                        else
                                            local d,r,J2=v[g],G[g],l[g];
                                            local C2,v2=_(r,4294967295),_(J2,4294967295);
                                            local J2,y2,N2,V2=_(C2,65535),P(C2,16),_(v2,65535),P(v2,16);
                                            r=_(J2*N2+K(_(J2*V2+y2*N2,65535),16),4294967295);
                                            y2=nil;
                                            repeat
                                                N2=r%4294967296;
                                                if N2~=N2 then
                                                    y2=0;
                                                    break;
                                                end;
                                                y2=N2-N2%1;
                                            until true;
                                            n[d]=y2;
                                        end;
                                    else
                                        if e>=22 then
                                            if e<23 then
                                                u,b,k=Y[g],v[g],N[g];
                                                o,W,t=u+k-1,u+b,A(n[u](U(n,u+1,u+b)));
                                                f(t,1,k,u,n);
                                            else
                                                if e~=24 then
                                                    O[Y[g]][y[g]]=N[g];
                                                else
                                                    n[v[g]]=n[Y[g]]/G[g];
                                                end;
                                            end;
                                        else
                                            if e~=21 then
                                                n[Y[g]](n[v[g]],n[N[g]]);
                                            else
                                                B=n[v[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=35 then
                                        if e>=38 then
                                            if e<39 then
                                                n[N[g]]=n[v[g]]%Y[g];
                                            else
                                                if e~=40 then
                                                    n[v[g]]=G[g]..n[Y[g]];
                                                else
                                                    D=p;
                                                    p,u,b={[6]=F,[8]=D,[5]=j,[7]=T},N[g],w(I);
                                                    b(J,n[u],n[u+1],n[u+2]);
                                                    g,j=v[g],b;
                                                end;
                                            end;
                                        else
                                            if e>=36 then
                                                if e~=37 then
                                                    n[Y[g]]=N[g];
                                                    n[Y[g+1]]=N[g+1];
                                                    g+=1;
                                                else
                                                    n[Y[g]]=Y;
                                                end;
                                            else
                                                n[v[g]]=n[Y[g]][N[g]];
                                            end;
                                        end;
                                    else
                                        if e<32 then
                                            if e==31 then
                                                for D=Y[g],v[g],1 do
                                                    n[D]=nil;
                                                end;
                                            else
                                                n[N[g]]=n[v[g]]..l[g];
                                            end;elseif e<33 then
                                            n[Y[g]]=H(n[v[g]],n[N[g]]);elseif e==34 then
                                            n[N[g]]=N;
                                        else
                                            if R then
                                                for D in m,R,nil do
                                                    if R then
                                                        local d=R[D];
                                                        if d then
                                                            d[5]=d;
                                                            d[6]=n[D];
                                                            d[4]=6;
                                                            R[D]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if h then
                                                for D,d in m,h,nil do
                                                    local w=d[6];
                                                    if h then
                                                        local d=h[D];
                                                        if d then
                                                            local I,r=D+w-1,S(w);
                                                            f(n,D,I,1,r);
                                                            d[5]=r;
                                                            d[4]=1;
                                                            h[D]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return n[N[g]],n[Y[g]];
                                        end;
                                    end;
                                end;
                            else
                                if e<10 then
                                    if e>=5 then
                                        if e>=7 then
                                            if e<8 then
                                                n[Y[g]]=n[v[g]]+G[g];
                                            else
                                                if e~=9 then
                                                    u,b,k,o=Y[g],v[g],H(z,_(P(z,14),262143),(_(P(z,28),15))),N[g];
                                                    W=u<16384 and 7 or(u<2097152 and 14 or 21);
                                                    t,Z=_(u,K(1,W)-1),P(u,W);
                                                    Y[g]=H(t,60,(_(P(k,7),127)));
                                                    V[g]=H(Z,42,(_(P(k,21),127)));
                                                    N[g]=H(o,44,(_(P(k,14),127)));
                                                    v[g]=H(b,58,(_(k,127)));
                                                    g=g-1;
                                                else
                                                    n[v[g]][l[g]]=G[g];
                                                end;
                                            end;
                                        else
                                            if e~=6 then
                                                n[N[g]]=n[v[g]]<n[Y[g]];
                                            else
                                                n[N[g]]=n[Y[g]]>n[v[g]];
                                            end;
                                        end;
                                    else
                                        if e<2 then
                                            if e==1 then
                                                n[Y[g]]=N[g];
                                            else
                                                if R then
                                                    for D in m,R,nil do
                                                        if R then
                                                            local d=R[D];
                                                            if d then
                                                                d[5]=d;
                                                                d[6]=n[D];
                                                                d[4]=6;
                                                                R[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for D,d in m,h,nil do
                                                        local w=d[6];
                                                        if h then
                                                            local d=h[D];
                                                            if d then
                                                                local I=S(w);
                                                                f(n,D,D+w-1,1,I);
                                                                d[5]=I;
                                                                d[4]=1;
                                                                h[D]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return y[g];
                                            end;
                                        else
                                            if e<3 then
                                                n[v[g]]=N[g]*n[Y[g]];
                                            else
                                                if e~=4 then
                                                    n[Y[g]]=G[g];
                                                else
                                                    g=N[g];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if e>=15 then
                                        if e>=17 then
                                            if e>=18 then
                                                if e~=19 then
                                                    n[Y[g]]=A(n[v[g]](n[N[g]]));
                                                else
                                                    n[Y[g]]=z;
                                                end;
                                            else
                                                n[v[g]][l[g]]=N[g];
                                            end;
                                        else
                                            if e~=16 then
                                                n[Y[g]]=N[g]==n[v[g]];
                                            else
                                                g=if not(n[Y[g]]<=n[N[g]])then v[g]else g;
                                            end;
                                        end;
                                    else
                                        if e<12 then
                                            if e==11 then
                                                n[v[g]]=n[N[g]]<Y[g];
                                            else
                                                n[v[g]]=n[Y[g]]*N[g];
                                            end;
                                        else
                                            if e<13 then
                                                n[v[g]]=n[N[g]]..n[Y[g]];
                                            else
                                                if e==14 then
                                                    u=N[g];
                                                    local y,e,D=j();
                                                    if y then
                                                        n[u+1]=e;
                                                        n[u+2]=D;
                                                        g=v[g];
                                                    else
                                                    end;
                                                    b,k,o=y,e,D;
                                                else
                                                    n[N[g]]=n;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    g=g+1;
                end;
            else
            end;
            if X==2 then
                while true do
                    local y=v[g];
                    if y>=66 then
                        if y>=99 then
                            if y<115 then
                                if y<107 then
                                    if y>=103 then
                                        if y>=105 then
                                            if y~=106 then
                                                n[V[g]]=n[Y[g]][n[N[g]]];
                                            else
                                                n[Y[g]]=n[V[g]]%n[N[g]];
                                            end;elseif y~=104 then
                                            if R then
                                                for e in m,R,nil do
                                                    if R then
                                                        local D=R[e];
                                                        if D then
                                                            D[5]=D;
                                                            D[6]=n[e];
                                                            D[4]=6;
                                                            R[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if h then
                                                for e,D in m,h,nil do
                                                    local d=D[6];
                                                    if h then
                                                        local D=h[e];
                                                        if D then
                                                            local w,I=e+d-1,S(d);
                                                            f(n,e,w,1,I);
                                                            D[5]=I;
                                                            D[4]=1;
                                                            h[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return n[Y[g]];
                                        else
                                            n[N[g]]=n[V[g]][l[g]];
                                        end;elseif y>=101 then
                                        if y==102 then
                                            n[V[g]]=n[N[g]]==l[g];
                                        else
                                            n[Y[g]]=n[V[g]]//N[g];
                                        end;elseif y==100 then
                                        n[N[g]]=Y[g]-n[V[g]];
                                    else
                                        n[Y[g]]=N[g]+n[V[g]];
                                    end;
                                else
                                    if y>=111 then
                                        if y<113 then
                                            if y~=112 then
                                                n[V[g]]=n[N[g]][Y[g]];
                                            else
                                                n[N[g]]=n[V[g]]+l[g];
                                            end;elseif y==114 then
                                            n[Y[g]]=n[V[g]]%N[g];
                                        else
                                            n[Y[g]][N[g]]=a[g];
                                        end;
                                    else
                                        if y<109 then
                                            if y~=108 then
                                                if R then
                                                    for e in m,R,nil do
                                                        if R then
                                                            local D=R[e];
                                                            if D then
                                                                D[5]=D;
                                                                D[6]=n[e];
                                                                D[4]=6;
                                                                R[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for e,D in m,h,nil do
                                                        local d=D[6];
                                                        if h then
                                                            local D=h[e];
                                                            if D then
                                                                local w=S(d);
                                                                f(n,e,e+d-1,1,w);
                                                                D[5]=w;
                                                                D[4]=1;
                                                                h[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[N[g]],n[Y[g]];
                                            else
                                                u,b,k,o=V[g],N[g],H(i,_(P(i,14),262143),(_(P(i,28),15))),Y[g];
                                                W=o<16384 and 7 or(o<2097152 and 14 or 21);
                                                t,Z=P(o,W),_(o,K(1,W)-1);
                                                Y[g]=H(Z,85,(_(P(k,14),127)));
                                                N[g]=H(b,14,(_(k,127)));
                                                V[g]=H(u,73,(_(P(k,7),127)));
                                                v[g]=H(t,21,(_(P(k,21),127)));
                                                g-=1;
                                            end;
                                        else
                                            if y==110 then
                                                J[l[g]]=n[V[g]];
                                            else
                                                g=if n[V[g]]~=n[N[g]]then Y[g]else g;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if y>=123 then
                                    if y<127 then
                                        if y<125 then
                                            if y~=124 then
                                                u,b,k=Y[g],N[g],V[g];
                                                o,W=u+k-1,u+b;
                                                t=n[W];
                                                Z=t.n;
                                                x=b+Z-1;
                                                t.n=x;
                                                f(t,1,Z,b,t);
                                                f(n,u+1,W-1,1,t);
                                                c=A(n[u](U(t,1,t.n)));
                                                f(c,1,k,u,n);
                                            else
                                                b,u=V[g],N[g]+1;
                                                for e=1,Y[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    N[u]=H(N[u],(_(P(b,0),127)));
                                                    V[u]=H(V[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    v[u]=H(v[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                v[g]=92;
                                            end;
                                        else
                                            if y==126 then
                                                u=O[Y[g]];
                                                u[5][u[4]]=n[N[g]];
                                            else
                                                n[Y[g]]=a[g];
                                            end;
                                        end;
                                    else
                                        if y>=129 then
                                            if y<130 then
                                                n[N[g]]=n[Y[g]]-a[g];elseif y==131 then
                                                local e,D,c=N[g],H(V[g],(_(H(z,(_(P(z,29),7))),536870911))),C[4];
                                                local x=H(c[e],338268471);
                                                c[e]=x;
                                                c,e=C[7],x+1;
                                                x=E(c,e);
                                                local d,w;
                                                if x<128 then
                                                    d,w=x,e+1;
                                                else
                                                    local I=E(c,e+1);
                                                    if I<128 then
                                                        d,w=(x-128)*128+I,e+2;
                                                    else
                                                        local X=E(c,e+2);
                                                        if X<128 then
                                                            d,w=(x-128)*128+(I-128)+X*16384,e+3;
                                                        else
                                                            local r=E(c,e+3);
                                                            d,w=x-128+(I-128)*128+(X-128)*16384+r%128*2097152+(r-r%128)*2097152,e+4;
                                                        end;
                                                    end;
                                                end;
                                                x,e=D*16843009,w+d;
                                                local I=e-d%4;
                                                for d=w,I-1,4 do
                                                    L(c,d,(H(Q(c,d),x)));
                                                end;
                                                for x=I,e-1,1 do
                                                    q(c,x,(H(E(c,x),D)));
                                                end;
                                                N[g]=92;
                                                V[g]=4;
                                                Y[g]=1;
                                                v[g]=92;
                                            else
                                                n[N[g]]=n[Y[g]]==V[g];
                                            end;
                                        else
                                            if y==128 then
                                                u,b,k=V[g],Y[g],N[g];
                                                o,W=n[u],u+b;
                                                t=n[W];
                                                f(n,u+1,W-1,k+1,o);
                                                f(t,1,t.n,k+b,o);
                                            else
                                                u=V[g];
                                                k=u+Y[g];
                                                if R then
                                                    for e in m,R,nil do
                                                        if R then
                                                            local D=R[e];
                                                            if D then
                                                                D[5]=D;
                                                                D[6]=n[e];
                                                                D[4]=6;
                                                                R[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for e,D in m,h,nil do
                                                        local c=D[6];
                                                        if h then
                                                            local D=h[e];
                                                            if D then
                                                                local x,d=e+c,S(c);
                                                                f(n,e,x-1,1,d);
                                                                D[5]=d;
                                                                D[4]=1;
                                                                h[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[u](U(n,u+1,k));
                                            end;
                                        end;
                                    end;
                                else
                                    if y>=119 then
                                        if y>=121 then
                                            if y==122 then
                                                g=if n[N[g]]then V[g]else Y[g];
                                            else
                                                j,T,F=p[5],p[7],p[6];
                                                p=p[8];
                                            end;
                                        else
                                            if y~=120 then
                                                n[Y[g]]=n[N[g]]*n[V[g]];
                                            else
                                                n[V[g]]=z;
                                            end;
                                        end;
                                    else
                                        if y>=117 then
                                            if y==118 then
                                                n[N[g]]=n[Y[g]]>n[V[g]];
                                            else
                                                n[N[g]]=O[Y[g]];
                                            end;elseif y~=116 then
                                            n[N[g]]=i;
                                        else
                                            n[Y[g]]=n[V[g]]>N[g];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if y>=82 then
                                if y<90 then
                                    if y>=86 then
                                        if y>=88 then
                                            if y~=89 then
                                                if R then
                                                    for e in m,R,nil do
                                                        if R then
                                                            local D=R[e];
                                                            if D then
                                                                D[5]=D;
                                                                D[6]=n[e];
                                                                D[4]=6;
                                                                R[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for e,D in m,h,nil do
                                                        local c=D[6];
                                                        if h then
                                                            local D=h[e];
                                                            if D then
                                                                local x,d=e+c,S(c);
                                                                f(n,e,x-1,1,d);
                                                                D[5]=d;
                                                                D[4]=1;
                                                                h[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                n[V[g]]=V;
                                            end;elseif y~=87 then
                                            if R then
                                                for e in m,R,nil do
                                                    if R then
                                                        local D=R[e];
                                                        if D then
                                                            D[5]=D;
                                                            D[6]=n[e];
                                                            D[4]=6;
                                                            R[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if h then
                                                for e,D in m,h,nil do
                                                    local c=D[6];
                                                    if h then
                                                        local D=h[e];
                                                        if D then
                                                            local x,d=e+c,S(c);
                                                            f(n,e,x-1,1,d);
                                                            D[5]=d;
                                                            D[4]=1;
                                                            h[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return n[V[g]](n[N[g]]);
                                        else
                                            n[V[g]]=J[Y[g]];
                                        end;elseif y<84 then
                                        if y==83 then
                                            if R then
                                                for e in m,R,nil do
                                                    if R then
                                                        local D=R[e];
                                                        if D then
                                                            D[5]=D;
                                                            D[6]=n[e];
                                                            D[4]=6;
                                                            R[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if h then
                                                for e,D in m,h,nil do
                                                    local c=D[6];
                                                    if h then
                                                        local D=h[e];
                                                        if D then
                                                            local x=S(c);
                                                            f(n,e,e+c-1,1,x);
                                                            D[5]=x;
                                                            D[4]=1;
                                                            h[e]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return G[g];
                                        else
                                            n[Y[g]][a[g]]=G[g];
                                        end;elseif y~=85 then
                                        n[V[g]]=n[Y[g]]*N[g];
                                    else
                                        if R then
                                            for e in m,R,nil do
                                                if R then
                                                    local D=R[e];
                                                    if D then
                                                        D[5]=D;
                                                        D[6]=n[e];
                                                        D[4]=6;
                                                        R[e]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        if h then
                                            for e,D in m,h,nil do
                                                local c=D[6];
                                                if h then
                                                    local D=h[e];
                                                    if D then
                                                        local x,d=e+c,S(c);
                                                        f(n,e,x-1,1,d);
                                                        D[5]=d;
                                                        D[4]=1;
                                                        h[e]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return n[N[g]](U(n[V[g]],1,n[V[g]].n));
                                    end;
                                else
                                    if y<94 then
                                        if y>=92 then
                                            if y~=93 then
                                             else
                                                p,u={[6]=F,[8]=p,[5]=j,[7]=T},N[g];
                                                F,T=n[u+2]+0,n[u+1]+0;
                                                j=n[u]-F;
                                                g=Y[g];
                                            end;
                                        else
                                            if y==91 then
                                                local e,D,c=Y[g],V[g],n[N[g]];
                                                local x,p=_(D,4294967295),_(c,4294967295);
                                                local c,d,w,I=_(x,65535),P(x,16),_(p,65535),P(p,16);
                                                p=_(c*w+K(_(c*I+d*w,65535),16),4294967295);
                                                D=nil;
                                                repeat
                                                    w=p%4294967296;
                                                    if w~=w then
                                                        D=0;
                                                        break;
                                                    end;
                                                    D=w-w%1;
                                                until true;
                                                n[e]=D;
                                            else
                                                n[V[g]]=l[g]..n[N[g]];
                                            end;
                                        end;
                                    else
                                        if y<96 then
                                            if y==95 then
                                                b,u=(H(V[g],(_(H(i,(_(P(i,29),7))),536870911)))),N[g]+1;
                                                for e=1,Y[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    N[u]=H(N[u],(_(P(b,0),127)));
                                                    V[u]=H(V[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    v[u]=H(v[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                v[g]=92;
                                            else
                                                local e,D,c=V[g],n[N[g]],n[Y[g]];
                                                local x,p=_(D,4294967295),_(c,4294967295);
                                                local c,d,w,I=_(x,65535),P(x,16),_(p,65535),P(p,16);
                                                x=_(c*w+K(_(c*I+d*w,65535),16),4294967295);
                                                D=nil;
                                                repeat
                                                    d=x%4294967296;
                                                    if d~=d then
                                                        D=0;
                                                        break;
                                                    end;
                                                    D=d-d%1;
                                                until true;
                                                n[e]=D;
                                            end;
                                        else
                                            if y<97 then
                                                n[V[g]]=A(n[Y[g]](n[N[g]]));
                                            else
                                                if y~=98 then
                                                    n[N[g]]();
                                                else
                                                    u,b=N[g],n[V[g]];
                                                    n[u+1]=b;
                                                    n[u]=b[l[g]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if y>=74 then
                                    if y>=78 then
                                        if y<80 then
                                            if y~=79 then
                                                if R then
                                                    for e in m,R,nil do
                                                        if R then
                                                            local D=R[e];
                                                            if D then
                                                                D[5]=D;
                                                                D[6]=n[e];
                                                                D[4]=6;
                                                                R[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for e,D in m,h,nil do
                                                        local c=D[6];
                                                        if h then
                                                            local D=h[e];
                                                            if D then
                                                                local x=S(c);
                                                                f(n,e,e+c-1,1,x);
                                                                D[5]=x;
                                                                D[4]=1;
                                                                h[e]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                u=N[g];
                                                return U(n,u,u+V[g]-1);
                                            else
                                                n[Y[g]]=N[g]^n[V[g]];
                                            end;elseif y==81 then
                                            n[N[g]](l[g]);
                                        else
                                            J[V[g]]=n[Y[g]];
                                        end;
                                    else
                                        if y<76 then
                                            if y==75 then
                                                b,u=(H(V[g],(_(H(z,(_(P(z,29),7))),536870911)))),N[g]+1;
                                                for e=1,Y[g],1 do
                                                    b=_(H(b,(K(b,13))),536870911);
                                                    b=H(b,(P(b,13)));
                                                    b=_(H(b,(K(b,14))),536870911);
                                                    N[u]=H(N[u],(_(P(b,0),127)));
                                                    V[u]=H(V[u],(_(P(b,7),127)));
                                                    Y[u]=H(Y[u],(_(P(b,14),127)));
                                                    v[u]=H(v[u],(_(P(b,21),127)));
                                                    u=u+1;
                                                end;
                                                v[g]=92;
                                            else
                                                local e,D,c=N[g],H(V[g],(_(H(i,(_(P(i,29),7))),536870911))),C[4];
                                                local x=H(c[e],338268471);
                                                c[e]=x;
                                                e,c=C[7],x+1;
                                                x=E(e,c);
                                                local p,d;
                                                if x<128 then
                                                    p,d=x,c+1;
                                                else
                                                    local w=E(e,c+1);
                                                    if w<128 then
                                                        p,d=(x-128)*128+w,c+2;
                                                    else
                                                        local I=E(e,c+2);
                                                        if I<128 then
                                                            p,d=(x-128)*128+(w-128)+I*16384,c+3;
                                                        else
                                                            local X=E(e,c+3);
                                                            p,d=x-128+(w-128)*128+(I-128)*16384+X%128*2097152+(X-X%128)*2097152,c+4;
                                                        end;
                                                    end;
                                                end;
                                                x,c=D*16843009,d+p;
                                                local w=c-p%4;
                                                for p=d,w-1,4 do
                                                    L(e,p,(H(Q(e,p),x)));
                                                end;
                                                for x=w,c-1,1 do
                                                    q(e,x,(H(E(e,x),D)));
                                                end;
                                                N[g]=56;
                                                V[g]=205;
                                                Y[g]=200;
                                                v[g]=92;
                                            end;
                                        else
                                            if y~=77 then
                                                n[Y[g]]=N;
                                            else
                                                n[V[g]](n[N[g]],n[Y[g]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if y<70 then
                                        if y<68 then
                                            if y~=67 then
                                                n[N[g]]=n[Y[g]]<=n[V[g]];
                                            else
                                                n[V[g]]=v;
                                            end;
                                        else
                                            if y==69 then
                                                n[Y[g]]=-n[N[g]];
                                            else
                                                g=if n[V[g]]~=Y[g]then N[g]else g;
                                            end;
                                        end;
                                    else
                                        if y<72 then
                                            if y==71 then
                                                n[V[g]][n[Y[g]]]=n[N[g]];
                                            else
                                                n[N[g]]=n[Y[g]]();
                                            end;elseif y~=73 then
                                            n[Y[g]]=C;
                                        else
                                            M[a[g]]=n[N[g]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if y<33 then
                            if y<16 then
                                if y>=8 then
                                    if y>=12 then
                                        if y>=14 then
                                            if y~=15 then
                                                n[V[g]]=Y;
                                            else
                                                g=if not(n[N[g]]<n[Y[g]])then V[g]else g;
                                            end;
                                        else
                                            if y==13 then
                                                for e=V[g],Y[g],1 do
                                                    n[e]=nil;
                                                end;
                                            else
                                                n[V[g]]=n[Y[g]]+N[g];
                                            end;
                                        end;
                                    else
                                        if y<10 then
                                            if y~=9 then
                                                n[N[g]][n[V[g]]]=l[g];
                                            else
                                                i=n[N[g]];
                                            end;
                                        else
                                            if y==11 then
                                                local e=V[g];
                                                if R then
                                                    local D=R[e];
                                                    if D then
                                                        D[5]=D;
                                                        D[6]=n[e];
                                                        D[4]=6;
                                                        R[e]=nil;
                                                    end;
                                                end;
                                            else
                                                local e,D,c=N[g],Y[g],C[4];
                                                local x=H(c[e],338268471);
                                                c[e]=x;
                                                e,c=C[7],x+1;
                                                x=E(e,c);
                                                local p,d;
                                                if x<128 then
                                                    p,d=x,c+1;
                                                else
                                                    local w=E(e,c+1);
                                                    if w<128 then
                                                        p,d=(x-128)*128+w,c+2;
                                                    else
                                                        local I=E(e,c+2);
                                                        if I<128 then
                                                            p,d=(x-128)*128+(w-128)+I*16384,c+3;
                                                        else
                                                            local X=E(e,c+3);
                                                            p,d=x-128+(w-128)*128+(I-128)*16384+X%128*2097152+(X-X%128)*2097152,c+4;
                                                        end;
                                                    end;
                                                end;
                                                x,c=D*16843009,d+p;
                                                local w=c-p%4;
                                                for p=d,w-1,4 do
                                                    L(e,p,(H(Q(e,p),x)));
                                                end;
                                                for x=w,c-1,1 do
                                                    q(e,x,(H(E(e,x),D)));
                                                end;
                                                N[g]=248;
                                                Y[g]=209;
                                                V[g]=162;
                                                v[g]=92;
                                            end;
                                        end;
                                    end;
                                else
                                    if y<4 then
                                        if y>=2 then
                                            if y==3 then
                                                n[Y[g]]=C;
                                                n[Y[g+1]]=N;
                                                n[V[g+2]]=v;
                                                n[V[g+3]]=Y;
                                                g+=3;
                                            else
                                                n[N[g]]=V[g]*n[Y[g]];
                                            end;
                                        else
                                            if y==1 then
                                                u,b,k=V[g],Y[g],N[g];
                                                o=n[u];
                                                f(n,u+1,u+b,k+1,o);
                                            else
                                                n[V[g]]=n[Y[g]]==n[N[g]];
                                            end;
                                        end;
                                    else
                                        if y>=6 then
                                            if y~=7 then
                                                local C,e,D=Y[g],a[g],N[g];
                                                local c,x=_(e,4294967295),_(D,4294967295);
                                                local e,p,d,E=_(c,65535),P(c,16),_(x,65535),P(x,16);
                                                x=_(e*d+K(_(e*E+p*d,65535),16),4294967295);
                                                E=nil;
                                                repeat
                                                    D=x%4294967296;
                                                    if D~=D then
                                                        E=0;
                                                        break;
                                                    end;
                                                    E=D-D%1;
                                                until true;
                                                n[C]=E;
                                            else
                                                local C,e,D=Y[g],n[V[g]];
                                                repeat
                                                    local c=e%4294967296;
                                                    if c~=c then
                                                        D=0;
                                                        break;
                                                    end;
                                                    D=c-c%1;
                                                until true;
                                                n[C]=D;
                                            end;
                                        else
                                            if y~=5 then
                                                g=if n[N[g]]==V[g]then Y[g]else g;
                                            else
                                                n[N[g]](a[g],n[Y[g]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if y>=24 then
                                    if y<28 then
                                        if y<26 then
                                            if y==25 then
                                                local C;
                                                local e=G[g];
                                                if e then
                                                    local D=#e/3;
                                                    if D>0 then
                                                        C={};
                                                        local c,x=R,h;
                                                        for p=1,D,1 do
                                                            local D=(p-1)*3;
                                                            local d,E=e[D+3],e[D+2];
                                                            if d==1 then
                                                                c=if not c then{}else c;
                                                                local L=c[E];
                                                                if not L then
                                                                    L={[4]=E,[5]=n};
                                                                    c[E]=L;
                                                                else
                                                                end;
                                                                C[p]=L;
                                                            else
                                                                if d==2 then
                                                                    C[p]=n[E];
                                                                else
                                                                    if d==3 then
                                                                        C[p]=O[E];
                                                                    else
                                                                        if d==0 then
                                                                            x=if not x then{}else x;
                                                                            local d=x[E];
                                                                            if not d then
                                                                                d={[5]=n,[4]=E,[6]=e[D+1]};
                                                                                x[E]=d;
                                                                            else
                                                                            end;
                                                                            C[p]=d;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        R,h=c,x;
                                                    else
                                                    end;
                                                else
                                                end;
                                                b=n[Y[g]](C,nil,nil);
                                                s(b,M);
                                                n[V[g]]=b;
                                                u=C;
                                            else
                                                g=if n[Y[g]]<=n[V[g]]then N[g]else g;
                                            end;
                                        else
                                            if y==27 then
                                                n[Y[g]]=n[V[g]]/G[g];
                                            else
                                                n[Y[g]]=n[N[g]]-V[g];
                                            end;
                                        end;
                                    else
                                        if y<30 then
                                            if y==29 then
                                                g=n[Y[g]];
                                            else
                                                n[V[g]]=n[N[g]]..l[g];
                                            end;
                                        else
                                            if y<31 then
                                                n[N[g]]=M[l[g]];elseif y~=32 then
                                                n[N[g]]=n[Y[g]]~=V[g];
                                            else
                                                n[V[g]]=n[Y[g]]>=n[N[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if y<20 then
                                        if y>=18 then
                                            if y~=19 then
                                                n[N[g]]=n[Y[g]]~=n[V[g]];
                                            else
                                                local C,e,D=N[g],n[Y[g]],V[g];
                                                local c,x=_(e,4294967295),_(D,4294967295);
                                                local e,p,d,E=_(c,65535),P(c,16),_(x,65535),P(x,16);
                                                c=_(e*d+K(_(e*E+p*d,65535),16),4294967295);
                                                e=nil;
                                                repeat
                                                    D=c%4294967296;
                                                    if D~=D then
                                                        e=0;
                                                        break;
                                                    end;
                                                    e=D-D%1;
                                                until true;
                                                n[C]=e;
                                            end;elseif y==17 then
                                            n[V[g]]=n[N[g]]..n[Y[g]];
                                        else
                                            n[N[g]]=n[Y[g]];
                                        end;elseif y>=22 then
                                        if y==23 then
                                            n[Y[g]](U(n[N[g]],1,n[N[g]].n));
                                        else
                                            if R then
                                                for C in m,R,nil do
                                                    if R then
                                                        local e=R[C];
                                                        if e then
                                                            e[5]=e;
                                                            e[6]=n[C];
                                                            e[4]=6;
                                                            R[C]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if h then
                                                for C,e in m,h,nil do
                                                    local D=e[6];
                                                    if h then
                                                        local e=h[C];
                                                        if e then
                                                            local c=S(D);
                                                            f(n,C,C+D-1,1,c);
                                                            e[5]=c;
                                                            e[4]=1;
                                                            h[C]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return l[g],n[N[g]];
                                        end;elseif y==21 then
                                        n[Y[g]]=n[V[g]](U(n[N[g]],1,n[N[g]].n));
                                    else
                                        n[N[g]][n[Y[g]]]=V[g];
                                    end;
                                end;
                            end;
                        else
                            if y<49 then
                                if y>=41 then
                                    if y>=45 then
                                        if y<47 then
                                            if y~=46 then
                                                g=if n[N[g]]~=l[g]then V[g]else g;
                                            else
                                                u,b,k,o=N[g],Y[g],H(i,_(P(i,14),262143),(_(P(i,28),15))),V[g];
                                                W=u<2097152 and 7 or 14;
                                                t,Z=_(u,K(1,W)-1),P(u,W);
                                                v[g]=H(Z,88,(_(P(k,21),127)));
                                                V[g]=H(o,5,(_(P(k,7),127)));
                                                N[g]=H(t,82,(_(k,127)));
                                                Y[g]=H(b,64,(_(P(k,14),127)));
                                                g=g-1;
                                            end;
                                        else
                                            if y~=48 then
                                                n[V[g]]=J[G[g]];
                                            else
                                                n[Y[g]]=G[g]+n[V[g]];
                                            end;
                                        end;
                                    else
                                        if y<43 then
                                            if y~=42 then
                                                local J,C,v=N[g],a[g],l[g];
                                                local e,Z=_(C,4294967295),_(v,4294967295);
                                                local C,v,D,i=_(e,65535),P(e,16),_(Z,65535),P(Z,16);
                                                e=_(C*D+K(_(C*i+v*D,65535),16),4294967295);
                                                C=nil;
                                                repeat
                                                    i=e%4294967296;
                                                    if i~=i then
                                                        C=0;
                                                        break;
                                                    end;
                                                    C=i-i%1;
                                                until true;
                                                n[J]=C;
                                            else
                                                local J,C,v=V[g],l[g],n[N[g]];
                                                local e,Z=_(C,4294967295),_(v,4294967295);
                                                local D,i,c,x=_(e,65535),P(e,16),_(Z,65535),P(Z,16);
                                                v=_(D*c+K(_(D*x+i*c,65535),16),4294967295);
                                                C=nil;
                                                repeat
                                                    Z=v%4294967296;
                                                    if Z~=Z then
                                                        C=0;
                                                        break;
                                                    end;
                                                    C=Z-Z%1;
                                                until true;
                                                n[J]=C;
                                            end;
                                        else
                                            if y~=44 then
                                                j+=F;
                                                u=if F<=0 then j>=T else j<=T;
                                                if u then
                                                    n[Y[g]]=j;
                                                    g=N[g];
                                                else
                                                end;
                                            else
                                                n[N[g]]=not n[Y[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if y<37 then
                                        if y>=35 then
                                            if y==36 then
                                                if R then
                                                    for J in m,R,nil do
                                                        if R then
                                                            local C=R[J];
                                                            if C then
                                                                C[5]=C;
                                                                C[6]=n[J];
                                                                C[4]=6;
                                                                R[J]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if h then
                                                    for J,C in m,h,nil do
                                                        local v=C[6];
                                                        if h then
                                                            local C=h[J];
                                                            if C then
                                                                local e,Z=J+v-1,S(v);
                                                                f(n,J,e,1,Z);
                                                                C[5]=Z;
                                                                C[4]=1;
                                                                h[J]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return n[Y[g]](n[N[g]],n[V[g]]);
                                            else
                                                z=n[N[g]];
                                            end;
                                        else
                                            if y==34 then
                                                n[Y[g]]=#n[V[g]];
                                            else
                                                n[Y[g]]=N[g];
                                            end;
                                        end;
                                    else
                                        if y>=39 then
                                            if y~=40 then
                                                n[Y[g]]=n[N[g]](n[V[g]]);
                                            else
                                                M[a[g]]=l[g];
                                            end;elseif y==38 then
                                            n[N[g]]=A(n[Y[g]]());
                                        else
                                            n[Y[g]]=n[N[g]]<n[V[g]];
                                        end;
                                    end;
                                end;
                            else
                                if y>=57 then
                                    if y<61 then
                                        if y>=59 then
                                            if y==60 then
                                                n[V[g]]=n[Y[g]]//n[N[g]];
                                            else
                                                g=if n[N[g]]==a[g]then Y[g]else g;
                                            end;
                                        else
                                            if y~=58 then
                                                n[N[g]][a[g]]=n[Y[g]];
                                            else
                                                u,b,k=N[g],Y[g],V[g];
                                                o=u+b;
                                                n[u]=A(n[u](U(n,u+1,o)));
                                            end;
                                        end;
                                    else
                                        if y>=63 then
                                            if y>=64 then
                                                if y==65 then
                                                    n[Y[g]]=n[N[g]]+n[V[g]];
                                                else
                                                    u,b,k=V[g],N[g],Y[g];
                                                    o,W,t=u+k-1,u+b,A(n[u](U(n,u+1,u+b)));
                                                    f(t,1,k,u,n);
                                                end;
                                            else
                                                n[Y[g]]=n[V[g]]/N[g];
                                            end;
                                        else
                                            if y==62 then
                                                n[Y[g]]={};
                                            else
                                                B=n[N[g]];
                                            end;
                                        end;
                                    end;
                                else
                                    if y>=53 then
                                        if y>=55 then
                                            if y==56 then
                                                n[V[g]]=n[Y[g]]%G[g];
                                            else
                                                u=O[V[g]];
                                                n[N[g]]=u[5][u[4]];
                                            end;
                                        else
                                            if y~=54 then
                                                local J;
                                                local C=a[g];
                                                if C then
                                                    local v=#C/3;
                                                    if v>0 then
                                                        J={};
                                                        local a,e=R,h;
                                                        for G=1,v,1 do
                                                            local v=(G-1)*3;
                                                            local Z,D=C[v+3],C[v+2];
                                                            if Z==1 then
                                                                a=if not a then{}else a;
                                                                local o=a[D];
                                                                if not o then
                                                                    o={[4]=D,[5]=n};
                                                                    a[D]=o;
                                                                else
                                                                end;
                                                                J[G]=o;
                                                            else
                                                                if Z==2 then
                                                                    J[G]=n[D];
                                                                else
                                                                    if Z==3 then
                                                                        J[G]=O[D];
                                                                    else
                                                                        if Z==0 then
                                                                            e=if not e then{}else e;
                                                                            local Z=e[D];
                                                                            if not Z then
                                                                                Z={[5]=n,[4]=D,[6]=C[v+1]};
                                                                                e[D]=Z;
                                                                            else
                                                                            end;
                                                                            J[G]=Z;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        R,h=a,e;
                                                    else
                                                    end;
                                                else
                                                end;
                                                b=l[g](J,nil,nil);
                                                s(b,M);
                                                n[N[g]]=b;
                                                u=J;
                                            else
                                                n[N[g]]=n[V[g]+n[Y[g]]];
                                            end;
                                        end;
                                    else
                                        if y>=51 then
                                            if y~=52 then
                                                n[N[g]]=n[V[g]]-n[Y[g]];
                                            else
                                                n[N[g]]=n[V[g]]~=l[g];
                                            end;
                                        else
                                            g=if y~=50 then Y[g]else if n[Y[g]]==n[V[g]]then N[g]else g;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    g=g+1;
                end;
            end;
        end;
    end;
end,[84]=buffer.writef64,[83]=function(J,J,J,J)
    return function(J,C)
        local C=J[1];
        local v=J[2];
        return function()
            local J=1;
            while true do
                local y=J<=0;
                if y then
                    return;
                else
                    local y;
                    C[5][C[4]]=C[5][C[4]]-C[5][C[4]]%2+1;
                    local C;
                    v[5][v[4]],J=(983649*v[5][v[4]]+250436497)%268435456,0;
                end;
            end;
        end;
    end;
end,W=function(J,C,v,y,N,V,a,e,Y)
    if a<=143 then
        if a<=142 then
            local G=128*(V-128)+v;
            return 226,N,Y+2,G,v,C;
        else
            return 224,N[5],Y,V,v,C;
        end;elseif a<=144 then
        local a=128*(v-128);
        local G=y-128+(a+C*16384);
        return 101,N,3+Y,V,G,C;
    else
        local C=J[95](e,2+Y);
        return C<128 and 144 or 80,N,Y,V,v,C;
    end;
end,[29]=bit32.bxor,[114]=rawset,K8=function(J,J,C,v,y,N,V,a,e,Y,G,l)
    if G<=171 then
        if G<=170 then
            local Z=(y-128)*128;
            local D=C-128+16384*e+Z;
            return 226,V+3,Y,D,a;
        else
            local e=C+(y-128)*128;
            return 174,V+2,Y,e,a;
        end;elseif G<=172 then
        local C=128*(Y-128);
        local e=J-128+16384*v+C;
        return 52,3+V,e,y,a;
    else
        local J,C=(a-128)*128,N-128;
        local v=16384*l+C+J;
        return 163,3+V,Y,y,v;
    end;
end,[75]=Rect.new,h8=function(J,C,v,y,N,V,a,e,Y,G)
    if a<=10 then
        if a<=9 then
            return 13,e[5],V,N,v;
        else
            local l=(Y*y+V)%256;
            local Z=(l*y+V)%256;
            local D=(Z*y+V)%256;
            local o=(D*y+V)%256;
            local i,j,t,W=J.L8,256*Z,D*65536,o*16777216;
            i[Y]=t+l+j+W;
            J.Y8[Y]=o;
            return 36,e,V,N,v;
        end;elseif a<=11 then
        local a=J[95](y,V+3);
        local Y,l,Z,D,o=N-128,128*(C-128),16384*(G-128),a%128*2097152,a%128;
        local C=2097152*(a-o);
        a=l+Y+Z+C+D;
        return 22,e,V+4,a,v;
    else
        local C=J[95](y,2+V);
        return not(C>=128)and 6 or 33,e,V,N,C;
    end;
end,q8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if l<=236 then
        if l<=235 then
            local Z=J[95](e,a+1);
            return 128>Z and 218 or 5,a,Y,Z,C;
        else
            return 115,a,Y,G,C+1;
        end;elseif l<=237 then
        local l,Z,D,o=J[95](e,3),a-128,128*(Y-128),16384*(v-128);
        return 141,2097152*(l%128)+2097152*(l-l%128)+(Z+o)+D,4,G,C;
    else
        V[y]=N;
        return 232,a,Y,G,C;
    end;
end,T8=function(J,C,v,y,N,V,a,e,Y)
    if V<=5 then
        if V<=4 then
            local G=J[95](e,y+2);
            return 128>G and 34 or 11,y,a,C,Y,G;
        else
            return 31,1+y,a,C,Y,N;
        end;elseif V<=6 then
        local J=(Y-128)*128;
        local e=N-128+(v*16384+J);
        return 2,y+3,a,C,e,N;elseif V<=7 then
        local J=C+128*(a-128);
        return 29,2+y,J,C,Y,N;
    else
        local J=(C-128)*128+Y;
        return 22,2+y,a,J,Y,N;
    end;
end,d=function(J)
    return true,4,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,L=function(J,C,v,y,N,V,a,e,Y,G,l)
    if N<=62 then
        local Z=J[95](y,3+C);
        local D,o,i,j=a-128,128*(V-128),(l-128)*16384,Z%128*2097152;
        return 212,o+((Z-Z%128)*2097152+(j+D))+i,C+4,v;elseif N<=63 then
        local C=J[95](y,3+V);
        local J,y,N,l=v-128,128*(Y-128),(G-128)*16384,2097152*(C%128);
        local G=(C-C%128)*2097152+l+(J+N+y);
        return 78,a,4+V,G;
    else
        e[v]=Y;
        return 169,a,V,v;
    end;
end,[51]=string.gmatch,[119]=bit32.countrz,[10]=getfenv,p8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if l<=240 then
        if l<=239 then
            local Z=J[95](y,2+e);
            return not(128>Z)and 184 or 139,G,Z,v,C;
        else
            return 238,1+G,a,v,C;
        end;elseif l<=241 then
        local J,y,e=128*(v-128),Y-128,V*16384;
        local V=y+J+e;
        return 153,G+3,a,V,C;
    else
        local J,y,V=N[3],N[1],N[5];
        local e,Y=J+y,y<=0;
        J,y=e>=V,e<=V;
        V=Y and J or not Y and y;
        N[3]=e;
        if V then
            return 154,G,a,v,e;
        else
            return 11,G,a,v,C;
        end;
    end;
end,[47]=ipairs,g=function(J,...)
    return(...)();
end,Y=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D)
    if e<=57 then
        if e<=56 then
            local o=D+(Y-128)*128;
            return 160,a,2+Z,o,N,V,G;
        else
            local D=(G-128)*128+v;
            return 238,a,2+Z,Y,N,V,D;
        end;elseif e<=58 then
        local v=J[95](C,3+Z);
        local C,e,D,o=V-128,(l-128)*128,16384*(y-128),2097152*(v%128);
        local y=e+((v-v%128)*2097152+D)+(o+C);
        return 205,a,Z+4,Y,N,y,G;
    else
        local C=Y-15233;
        local v,y,N=J[34](C),J[34](C),1+0;
        return 76,{N,nil,1-N,a,C+0},Z,v,y,V,G;
    end;
end,[127]=assert,[57]=function(J,J,J,J)
    return function(J,J)
        return function(J,C,v)
            local y,N,V,a=0,J,C,v;
            while true do
                if y<=0 then
                    J,C=game:GetService("StarterGui"),{Title=N,Text=V};
                    C.Duration=a or 5;
                    J:SetCore("SendNotification",C);
                    y=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,n8=function(J,C,v,y,N,V,a)
    if v<=24 then
        return 22,1+V,N;elseif v<=25 then
        local v=J[95](C,3+V);
        local J,C,e,Y=N-128,128*(a-128),(y-128)*16384,2097152*(v%128);
        local y=2097152*(v-v%128)+J+(Y+e)+C;
        return 31,V+4,y;
    else
        local J=a+(N-128)*128;
        return 31,2+V,J;
    end;
end,z=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D,o,i,j,t,W,b)
    if o<=21 then
        if o<=20 then
            i[0]=V;
            G[0]=Y;
            J[110](i,y);
            J[110](G,y);
            return 214,j,J[l](J,b,i,C,W,N,a,v,t,nil,Y,V,G),i;
        else
            local C=J[95](D,2);
            return C<128 and 194 or 237,W,C,i;
        end;elseif o<=22 then
        local C,v,y=e[4],e[3],e[1];
        local N,V=C+v,v<=0;
        v,C=N>=y,N<=y;
        y=V and v or not V and C;
        e[4]=N;
        if y then
            return 211,W,Y,N;
        else
            return 66,W,Y,i;
        end;
    else
        local C=J[95](D,Z+1);
        return not not(128<=C)and 81 or 10,W,C,i;
    end;
end,h=function(J,C,v,y,N,V,a,e,Y)
    if y<=126 then
        if y<=125 then
            local G=J[95](N,C+2);
            return 128>G and 204 or 58,C,V,G;
        else
            local G=J[95](N,a+1);
            return not not(G>=128)and 208 or 30,G,V,Y;
        end;elseif y<=127 then
        local a=J[95](N,2+C);
        return not(128>a)and 200 or 61,C,a,Y;elseif y<=128 then
        return 163,C+1,V,Y;
    else
        v[e]=V-V%1;
        return 236,C,V,Y;
    end;
end,[68]=function(J,J,J,J)
    return function(J,C)
        local C=J[1];
        local v=J[2];
        return function()
            local J=1;
            while true do
                local y,N=J<=1;
                if y then
                    local y=J<=0;
                    if y then
                        C[5][C[4]]=(819633*C[5][C[4]]+244429623)%268435456;
                        C[5][C[4]]=(502109*C[5][C[4]]+24734067)%268435456;
                        C[5][C[4]]=(215629*C[5][C[4]]+68169805)%268435456;
                        C[5][C[4]],J=(939095*C[5][C[4]]+73412355)%268435456,3;
                    else
                        C[5][C[4]]=(679187*C[5][C[4]]+120050333)%268435456;
                        local y;
                        v[5][v[4]]=(1*v[5][v[4]]+219002608)%268435456;
                        C[5][C[4]]=(989637*C[5][C[4]]+88840889)%268435456;
                        C[5][C[4]],J=(439439*C[5][C[4]]+163880733)%268435456,2;
                    end;
                else
                    local v=J<=2;
                    if v then
                        C[5][C[4]]=(319193*C[5][C[4]]+225475755)%268435456;
                        C[5][C[4]]=(193107*C[5][C[4]]+183469067)%268435456;
                        C[5][C[4]]=(817309*C[5][C[4]]+7484973)%268435456;
                        C[5][C[4]],J=(742967*C[5][C[4]]+91858415)%268435456,0;
                    else
                        return;
                    end;
                end;
            end;
        end;
    end;
end,_8=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D)
    if Y<=196 then
        if Y<=195 then
            local o,i,j=128*(e-128),N-128,v*16384;
            local v=i+o+j;
            return 148,G,a,3+y,D,l,v;
        else
            local v=128*(a-128);
            return 212,G,y-128+(16384*C+v),3+Z,D,l,e;
        end;elseif Y<=197 then
        local C,v=J[82](V,y),4+y;
        local N,Y,Z,o=J[82](V,v),4+v,D-D%1,1+0;
        return 242,{o,G,Z-o,nil,C+0},a,C,N,Y,e;
    else
        return 112,G,a,1+y,D,l,e;
    end;
end,[55]=function(J,J,J)
    return function(J,C,C,C)
        local C=J[1];
        local v=J[2];
        local y=J[3];
        local N=J[4];
        local V=J[5];
        return function()
            local J=1;
            while true do
                local a=J<=0;
                if a then
                    return;
                else
                    local a,e=true;
                    C[5][C[4]]=a;
                    local C,C=v[5][v[4]][nil];
                    y[5][y[4]](296053504,4);
                    local C,v=207920478;
                    N[5][N[4]]=C;
                    V[5][V[4]]();
                    J=0;
                end;
            end;
        end;
    end;
end,[94]=buffer.copy,[58]=buffer.readi8,R8=function(J,C,v,y,N,V,a,e)
    if v<=256 then
        if v<=255 then
            local Y=128*(y-128);
            local G=C-128+16384*e+Y;
            return 121,N+3,G,e,a;
        else
            return 153,1+N,y,e,a;
        end;elseif v<=257 then
        return 226,1+N,y,e,a;elseif v<=258 then
        local C=J[95](V,N);
        return not(C>=128)and 256 or 54,N,y,C,a;
    else
        local C=J[95](V,N+1);
        return not(C<128)and 16 or 171,N,y,e,C;
    end;
end,k6=function(J,...)
    local C,v,y,N,V,a,e,Y,G,l,Z,D=J:X8();
    local o,i,j,t,W,b,u,k,n,T,c,z=v,y,J[76](...),N,V,a,e,Y,G,l,Z,D;
    while C do
        if o<=17 then
            if o<=8 then
                if o<=3 then
                    a,Z,y,v,l,Y=J:I8(c,T,k,u,t,b,n,z,W,o);
                    if a==1 then
                        o,t,W,T,c=Z,y,v,l,Y;elseif a==2 then
                        return t;
                    end;
                else
                    o,W,u,k,n,T=J:T8(k,c,W,T,o,u,t,n);
                end;elseif o<=12 then
                o,i,W,k,c=J:h8(n,c,t,k,W,o,i,b,T);elseif o<=14 then
                o,k,n,T=J:x8(n,T,W,t,o,k);
            else
                o,i,t,W,u,k=J:a8(i,W,o,u,t,n,k);
            end;elseif o<=26 then
            if o<=21 then
                o,W,u,n,T=J:B8(T,u,k,o,W,n,t);elseif o<=23 then
                o,i,k,n=J:W8(b,k,n,i,o);
            else
                o,W,T=J:n8(t,o,z,T,W,c);
            end;elseif o<=31 then
            e=J[76](J:C8(n,i,k,W,u,t,T,o,b,J:D8(j)));
            local C,v,y,N,V,a,Y,G=J:D8(e);
            o,i,t,W,b,u,k,n=C,v,y,N,V,a,Y,G;elseif o<=33 then
            o,W,n=J:H8(T,t,W,c,o,n);
        else
            o,W,b,k,z=J:b8(t,W,k,n,i,o,T,z,b);
        end;
    end;
end,P=function(J,J,C,v,y,N,V,a)
    if J<=60 then
        local J=C+128*(y-128);
        return 164,a+2,N,J;
    else
        local J,C=(N-128)*128,V-128;
        local N=v*16384+(C+J);
        return 97,a+3,N,y;
    end;
end,g6=function(J,C,v,y)
    local N,V,a,e,Y,G,l,Z=J[24],J[39],J[3],7,C,y,v;
    while true do
        if e<=3 then
            if e<=1 then
                if e<=0 then
                    e=N(Y,"[:][^%a%A]-(%d+)[^%s%S]*[\10\13:][^%s%S]?")and 1 or 2;
                else
                    v=G[l];
                    if v then
                        e,G,l,Z=5,V,"LPH:",v;
                    else
                        e,G,l=3,V,"LPH:";
                    end;
                end;elseif e<=2 then
                V(Y,0);
                e=4;
            else
                e,Z=5,"?";
            end;elseif e<=5 then
            if e<=4 then
                return;
            else
                G(l..Z..": "..Y,0);
                e=4;
            end;elseif e<=6 then
            V(Y,1);
            e=4;
        else
            e=a(Y)=="string"and 0 or 6;
        end;
    end;
end,U=function(J,C,v,y,N,V,a,e,Y)
    if v<=49 then
        if v<=48 then
            local G,l=128*(V-128),e-128;
            local e=G+16384*Y+l;
            return 258,3+y,e,C,N;
        else
            local e=J[95](a,1+y);
            return not(e<128)and 161 or 85,y,V,e,N;
        end;elseif v<=50 then
        local v=J[95](a,2+y);
        return not(128<=v)and 7 or 167,y,V,C,v;
    else
        return 149,y+1,V,C,N;
    end;
end,[74]=bit32.bor,J8=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if C<=244 then
        if C<=243 then
            local D,o=128*(v-128),l-128;
            local l=16384*a+o+D;
            return 59,3+G,l,y,V;
        else
            local a=J[95](e,3+G);
            local J,e,l,D,o=V-128,(Y-128)*128,(N-128)*16384,2097152*(a%128),a%128;
            local N=2097152*(a-o);
            o=J+D+(N+e+l);
            return 148,G+4,v,y,o;
        end;elseif C<=245 then
        return not not(Y>=128)and 104 or 43,G,v,y,V;
    else
        local J=128*(y-128)+Z;
        return 258,2+G,v,J,V;
    end;
end,c=function(J,C,v,y,N,V,a,e,Y)
    if C<=91 then
        local C,G,l=y[5],y[1],y[3];
        local Z,D=C+G,G<=0;
        C,G=Z>=l,Z<=l;
        l=D and C or not D and G;
        y[5]=Z;
        if l then
            return 158,Y,Z,N;
        else
            return 79,Y,e,N;
        end;
    else
        local C=J[95](a,3+Y);
        local J,y,a,G=N-128,(v-128)*128,16384*(V-128),C%128*2097152;
        local v=(C-C%128)*2097152+a+(y+(J+G));
        return 258,4+Y,e,v;
    end;
end,[100]=8.97065861E8,S=function(J,C,v,y,N,V,a,e,Y)
    if e<=102 then
        if e<=101 then
            local G=J[95](y,Y);
            return not(G>=128)and 128 or 187,Y,G,C,N;
        else
            local G=J[95](y,1+Y);
            return not not(G>=128)and 1 or 229,Y,v,C,G;
        end;elseif e<=103 then
        return 33,1+a,v,C,N;
    else
        local a=J[95](y,3+Y);
        local J,y,e,G,l=C-128,(V-128)*128,16384*(N-128),a%128*2097152,a%128;
        local C=(a-l)*2097152;
        l=y+G+(J+e+C);
        return 164,Y+4,v,l,N;
    end;
end,a8=function(J,C,v,y,N,V,a,e)
    if y<=15 then
        local Y=J[95](V,3+v);
        local G,l,Z,D=N-128,(e-128)*128,16384*(a-128),Y%128*2097152;
        local a=2097152*(Y-Y%128)+D+(G+Z)+l;
        return 29,C,V,4+v,a,e;elseif y<=16 then
        local y=1+0;
        return 36,{C,y,0-y,nil,255+0},213,29,N,e;
    else
        local y=J[95](V,1+v);
        return 128>y and 7 or 30,C,V,v,N,y;
    end;
end,[109]=bit32.countlz,[36]=next,m=function(J,C,v,y,N,V,a,e,Y)
    if Y<=86 then
        if Y<=85 then
            local G=128*(N-128)+v;
            return 64,C,a,e+2,G;
        else
            local v=J[95](V,1+y);
            return v<128 and 87 or 113,C,a,v,N;
        end;elseif Y<=87 then
        return 251,C,e+128*(a-128),2+y,N;
    else
        return 227,C[4],a,e,N;
    end;
end,N=function(J,C,v,y,N,V,a,e,Y,G)
    if y<=17 then
        if y<=16 then
            local l=J[95](Y,2+V);
            return not not(l>=128)and 116 or 47,V,C,l,v,G;
        else
            local l=J[95](Y,1+V);
            return 128>l and 188 or 145,V,C,a,l,G;
        end;elseif y<=18 then
        local J=e+(C-128)*128;
        return 112,V+2,J,a,v,G;
    else
        local J=N+(G-128)*128;
        return 78,2+V,C,a,v,J;
    end;
end,B8=function(J,C,v,y,N,V,a,e)
    if N<=19 then
        if N<=18 then
            local Y=128*(v-128);
            local G=y-128+(a*16384+Y);
            return 29,3+V,G,a,C;
        else
            local y=J[95](e,V);
            return not not(y>=128)and 1 or 5,V,v,a,y;
        end;elseif N<=20 then
        local y=(a-128)*128+C;
        return 2,V+2,v,y,C;
    else
        local y=J[95](e,1+V);
        return y<128 and 8 or 4,V,v,y,C;
    end;
end,[77]=buffer.fromstring,[117]=rawget,x8=function(J,C,v,y,N,V,a)
    if V<=13 then
        local V=J[95](N,y);
        return not(V<128)and 14 or 32,7,V,v;
    else
        local v=J[95](N,y+1);
        return not(v>=128)and 20 or 12,a,C,v;
    end;
end,J=function(J,C,v,y,N,V,a,e,Y,G,l)
    if l<=41 then
        if l<=40 then
            local Z=J[95](y,G);
            return not not(128<=Z)and 186 or 9,G,v,Z,N,a;
        else
            local Z=J[95](y,3+G);
            local D,o,i,j,t=v-128,(Y-128)*128,(C-128)*16384,2097152*(Z%128),Z%128;
            local C=2097152*(Z-t);
            t=i+(j+(o+D)+C);
            return 149,4+G,t,V,N,a;
        end;elseif l<=42 then
        local C=J[95](y,1+G);
        return not(128>C)and 72 or 60,G,v,V,N,C;
    else
        local J,C=(N-128)*128,a-128;
        local y=e*16384+C+J;
        return 164,3+G,v,V,y,a;
    end;
end,[111]=pcall,r8=function(J,C,v)
    local y=J[95](v,1+C);
    return not(128<=y)and 10 or 23,y;
end,H8=function(J,C,v,y,N,V,a)
    if V<=32 then
        return 2,y+1,a;
    else
        local V=J[95](v,3+y);
        local J,v,e,Y=a-128,128*(C-128),16384*(N-128),2097152*(V%128);
        local C=(V-V%128)*2097152+(J+v)+(Y+e);
        return 2,y+4,C;
    end;
end,s=function(J,C,v,y,N,V,a,e,Y,G,l)
    if Y<=45 then
        if Y<=44 then
            local Z,D,o,i=J[95](N,3+C),l-128,128*(a-128),16384*(y-128);
            local a=2097152*(Z%128)+(o+(i+2097152*(Z-Z%128)+D));
            return 59,v,C+4,a,y,e;
        else
            return 185,v[3],C,l,y,e;
        end;elseif Y<=46 then
        local a=J[95](N,C);
        return not(128<=a)and 24 or 130,v,C,l,a,e;
    else
        local J,N=(e-128)*128,G-128;
        local a=V*16384+J+N;
        return 174,v,3+C,l,y,a;
    end;
end,[62]=unpack,I=function(J,C,v,y,N,V,a,e,Y,G)
    if a<=118 then
        if a<=117 then
            local l=J[95](C,2+y);
            return not(128<=l)and 36 or 228,y,v,l,G,V;
        else
            local l=J[95](C,y+3);
            local Z,D,o,i=V-128,(Y-128)*128,16384*(N-128),2097152*(l%128);
            local N=o+(l-l%128)*2097152+(i+(Z+D));
            return 64,y+4,v,e,G,N;
        end;elseif a<=119 then
        local N=J[95](C,y+1);
        return not not(N>=128)and 117 or 166,y,N,e,G,V;
    else
        local N=J[95](C,y+1);
        return not not(128<=N)and 99 or 142,y,v,e,N,V;
    end;
end,[70]=bit32.lrotate,[124]=coroutine.yield,[23]=string.find,[16]=pairs,L8={},[98]=3.831011312E9,[0]=buffer.readu16,K6=function(J,J,C)
    return J[5][J[4]+C];
end,[66]=function(J,J,J,J,J)
    return function(J)
        return function()
            return{};
        end;
    end;
end,[123]=buffer.len,[110]=setmetatable,[26]=buffer.readi16,[3]=type,[81]=buffer.readf32,[45]=string.char,[39]=error,z8=function(J,C,v,y,N,V,a,e,Y,G)
    if N<=224 then
        if N<=223 then
            local l=128*(G-128)+C;
            return 176,a,V+2,l,Y,e,v;
        else
            local C=J[95](y,V);
            return not(128<=C)and 189 or 42,a,V,G,Y,e,C;
        end;elseif N<=225 then
        return 205,a,V+1,G,Y,e,v;
    else
        local C,N,e=J[82](y,V),V+4,1+0;
        local J=1-e;
        return 115,{e,C+0,a,J,nil},N,G,1,{},v;
    end;
end,w=function(J,C,v,y,N,V,a,e)
    if a<=1 then
        if a<=0 then
            local Y=J[95](v,2+e);
            return not(Y<128)and 123 or 172,Y,y,V,N;
        else
            local Y=J[95](v,e+2);
            return not not(Y>=128)and 244 or 195,C,y,V,Y;
        end;elseif a<=2 then
        local a=J[95](v,e+1);
        return a<128 and 12 or 75,C,a,V,N;
    else
        local V=J[95](v,e);
        return not(128>V)and 17 or 77,C,y,V,N;
    end;
end,p=function(J,C,v,y,N,V,a,e,Y)
    if Y<=37 then
        if Y<=36 then
            local G,l=(y-128)*128,a-128;
            local Z=v*16384+(G+l);
            return 84,C+3,N,Z,a,V;
        else
            local v=J[95](e,C+1);
            return not(v>=128)and 19 or 71,C,N,y,a,v;
        end;elseif Y<=38 then
        local v=J[95](e,C+2);
        return not not(v>=128)and 89 or 146,C,v,y,a,V;
    else
        local v=J[95](e,C+2);
        return not not(v>=128)and 216 or 210,C,N,y,v,V;
    end;
end,j8=function(J,C,v,y,N,V,a,e,Y,G)
    if V<=228 then
        if V<=227 then
            local l=J[95](y,v);
            return not(l>=128)and 95 or 259,v,N,G,l,a;
        else
            local l,Z,D,o=J[95](y,v+3),G-128,(Y-128)*128,16384*(e-128);
            local Y=l%128*2097152+((l-l%128)*2097152+o)+Z+D;
            return 84,v+4,N,Y,e,a;
        end;elseif V<=229 then
        local V=C+(a-128)*128;
        return 148,v+2,N,G,e,V;
    else
        local C=J[95](y,v+2);
        return not not(128<=C)and 254 or 219,v,C,G,e,a;
    end;
end,G=function(J,...)
    (...)[...]=nil;
end,k={},[2]=coroutine.close,[101]=buffer.writeu32,[41]=coroutine.isyieldable,Z=function(J,C,v,y,N,V,a,e,Y,G,l)
    if G<=98 then
        if G<=97 then
            N[C]=l;
            return 15,e,V,a;
        else
            local C,N,l=y[1],y[4],y[3];
            local Z,D=C+N,N<=0;
            C,N=Z>=l,Z<=l;
            l=D and C or not D and N;
            y[1]=Z;
            if l then
                return 74,e,V,Z;
            else
                return 143,e,V,a;
            end;
        end;elseif G<=99 then
        local C=J[95](v,Y+2);
        return not(C>=128)and 170 or 202,e,C,a;
    else
        local C=J[95](v,1+Y);
        return not(128<=C)and 182 or 165,C,V,a;
    end;
end,[27]=select,i=function(J,C,v,y,N,V,a)
    if C<=94 then
        if C<=93 then
            y[N]=a-a%1;
            return 199,v,N,a;
        else
            local y,e=J[82](V,v),4+v;
            local J=y/2;
            if not(y%2==0)then
                return 162,e,J,a;
            else
                return 129,e,N,J;
            end;
        end;elseif C<=95 then
        return 174,1+v,N,a;
    else
        return 46,1+v,N,a;
    end;
end,[89]=4.115663074E9,[86]=string.unpack,c8=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D,o)
    if Y<=19 then
        if Y<=18 then
            local i,j,t,W=(v+e)%256,J[5](l),e*16843009,l-l%4;
            local e,l=W-1,4+0;
            local b=0-l;
            return 25,{e+0,nil,l,G,b},i,Z,213,29,j,t,W;
        else
            return 18,G,v,Z+1,y,N,o,D,a;
        end;elseif Y<=20 then
        J[101](o,C,(J[29](J[82](V,C+Z),D,J.L8[v])));
        return 25,G,J.Y8[v],Z,y,N,o,D,a;
    else
        return 4,G,v,Z,y,N,o,D,a;
    end;
end,D=function(J,C,v,y,N,V,a,e,Y,G)
    if y<=151 then
        if y<=150 then
            return not not(a>=128)and 41 or 155,C,V,G,v;
        else
            local a=J[95](N,V+3);
            local l,Z,D,o,i=G-128,(v-128)*128,16384*(e-128),a%128*2097152,a%128;
            local e=(a-i)*2097152;
            a=D+Z+(l+e+o);
            return 153,C,V+4,a,v;
        end;elseif y<=152 then
        local y=J[95](N,Y);
        return not(128>y)and 86 or 6,y,V,G,v;
    else
        local v=J[95](N,V);
        return v<128 and 257 or 120,C,V,G,v;
    end;
end,R=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D,o,i,j,t,W,b,u)
    if l<=53 then
        if l<=52 then
            D[y]=Y;
            return 91,D,a,y,i;
        else
            return 59,D,1+a,y,i;
        end;elseif l<=54 then
        local l=J[95](C,a+1);
        return not(l>=128)and 179 or 159,D,a,y,l;
    else
        t[0]=b;
        u[0]=v;
        W[0]=Z;
        y[0]=G;
        J[110](t,Y);
        J[110](u,Y);
        J[110](W,Y);
        J[110](y,Y);
        return 214,j,a,J[i](J,N,v,u,b,G,y,nil,o,Z,V,t,W,D,e),i;
    end;
end,U8=function(J,C,v,y,N,V,a,e,Y)
    if Y<=252 then
        if Y<=251 then
            local G,l,Z=J[34](e),J[34](e),1+0;
            local D=1-Z;
            return 91,{Z,a,e+0,nil,D},G,C,l;elseif not not(C~=1)then
            return 214,a,e,N,N;
        else
            return 247,a,e,C,N;
        end;elseif Y<=253 then
        return 64,a,e,C+1,N;
    else
        local Y,G,l,Z=J[95](v,3+C),N-128,128*(y-128),(V-128)*16384;
        local J=l+(2097152*(Y%128)+(Y-Y%128)*2097152+(Z+G));
        return 112,a,e,C+4,J;
    end;
end,H=function(J,C,v,y,N,V,a)
    if C<=159 then
        if C<=158 then
            local e=J[95](a,v);
            return not(128>e)and 209 or 203,a,e,V,N;
        else
            local e=J[95](a,v+2);
            return not(e>=128)and 241 or 151,a,y,e,N;
        end;elseif C<=160 then
        local C=J[95](a,v);
        if not(C>=128)then
            return 168,C,y,V,N;
        else
            return 69,a,C,V,N;
        end;
    else
        local C=J[95](a,v+2);
        return not(128<=C)and 67 or 118,a,y,V,C;
    end;
end,[87]=bit32.bnot,b8=function(J,C,v,y,N,V,a,e,Y,G)
    if a<=34 then
        local l,Z=128*(y-128),N-128;
        local N=e*16384+l+Z;
        return 22,v+3,G,N,Y;elseif a<=35 then
        local N=J[95](C,v+2);
        return N<128 and 0 or 25,v,G,y,N;
    else
        local J,C,N=V[3],V[2],V[5];
        local a,e=J+C,C<=0;
        C,J=a>=N,a<=N;
        N=e and C or not e and J;
        V[3]=a;
        if N then
            return 10,v,a,y,Y;
        else
            return 28,v,G,y,Y;
        end;
    end;
end,[6394]=Vector2.new,[76]=table.pack,d8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if N<=200 then
        if N<=199 then
            return 217,v,a,l,V+1;
        else
            local Z=J[95](G,3+v);
            local D,o,i,j=V-128,(y-128)*128,(e-128)*16384,2097152*(Z%128);
            local e=o+(D+(2097152*(Z-Z%128)+i))+j;
            return 97,v+4,a,l,e;
        end;elseif N<=201 then
        local N=(a-128)*128;
        local e=C-128+(N+Y*16384);
        return 46,3+v,e,l,V;
    else
        local C=J[95](G,3+v);
        local J,N,e,Y,G=l-128,(V-128)*128,(y-128)*16384,2097152*(C%128),C%128;
        local y=2097152*(C-G);
        G=J+N+Y+y+e;
        return 226,4+v,a,G,V;
    end;
end,e8=function(J,C,v,y,N,V,a,e,Y,G,l,Z,D)
    if C<=208 then
        if C<=207 then
            local o,i=(l-128)*128,G-128;
            local G=a*16384+(o+i);
            return 78,3+Z,v,y,e,G;
        else
            local a=J[95](N,2+V);
            return not(128<=a)and 196 or 62,Z,a,y,e,l;
        end;elseif C<=209 then
        local C=J[95](N,1+Z);
        return C<128 and 192 or 0,Z,v,C,e,l;
    else
        local J,C,N=128*(e-128),Y-128,16384*D;
        local V=C+J+N;
        return 176,3+Z,v,y,V,l;
    end;
end,G6=function(J,C,v,y)
    local N=J[124];
    N();
    for J,V in C,v,y do
        N(true,J,V);
    end;
end,[7]=buffer.writestring,[31]=tonumber,i8=function(J,C,v,y,N,V,a,e,Y,G)
    if Y<=22 then
        local Y=(V*v+N)%256;
        J[92](G,C,(J[29](Y,y,(J[95](a,e+C)))));
        return 7,Y,N;
    else
        local C=J[95](a,2+e);
        return not(128>C)and 6 or 26,V,C;
    end;
end,[44]=xpcall,u8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if Y<=167 then
        if Y<=166 then
            local Z=(C-128)*128+V;
            return 84,2+a,Z,v,e;
        else
            local V=J[95](l,a+3);
            local J,l,Z,D=e-128,128*(y-128),16384*(N-128),2097152*(V%128);
            local y=2097152*(V-V%128)+l+(J+D+Z);
            return 238,a+4,C,v,y;
        end;elseif Y<=168 then
        return 73,a+1,C,v,e;
    else
        local J,y,N=G[3],G[4],G[2];
        local V,Y=J+y,y<=0;
        J,y=V>=N,V<=N;
        N=Y and J or not Y and y;
        G[3]=V;
        if N then
            return 25,a,C,V,e;
        else
            return 215,a,C,v,e;
        end;
    end;
end,[65]=string.sub,C=function(J,J,C,v,y,N,V,a,e)
    if J<=155 then
        if J<=154 then
            e[V]=v;
            return 242,y,C;
        else
            local v,V=128*(C-128),a-128;
            local a=v+16384*N+V;
            return 149,3+y,a;
        end;elseif J<=156 then
        return 258,1+y,C;
    else
        return 231,1+y,C;
    end;
end,V8=function(J,C,v,y,N,V,a,e,Y)
    if C<=216 then
        if C<=215 then
            return 20,v[5],y,e,V,Y;
        else
            local G=J[95](a,3+y);
            local J,a,l,Z=e-128,(V-128)*128,16384*(N-128),2097152*(G%128);
            local D=J+(G-G%128)*2097152+Z+l+a;
            return 176,v,y+4,D,V,Y;
        end;elseif C<=217 then
        local J,C,a=v[2],v[5],v[1];
        local G,l=J+C,C<=0;
        J,C=G>=a,G<=a;
        a=l and J or not l and C;
        v[2]=G;
        if a then
            return 108,v,y,e,V,G;
        else
            return 45,v,y,e,V,Y;
        end;
    else
        local J=N+128*(V-128);
        return 231,v,y+2,e,J,Y;
    end;
end,[12]=bit32.rshift,[21]=table.concat,s8=function(J,C,v,y,N,V,a,e,Y,G)
    if C<=248 then
        if C<=247 then
            local l=J[95](N,V);
            return not(128>l)and 126 or 124,l,a,e,G;
        else
            local l=J[95](N,3+a);
            local Z,D,o,i,j=e-128,128*(G-128),16384*(v-128),2097152*(l%128),l%128;
            local t=2097152*(l-j);
            j=Z+D+(i+t+o);
            return 138,Y,a+4,j,G;
        end;elseif C<=249 then
        local C,l=(G-128)*128,v-128;
        local v=y*16384+(C+l);
        return 231,Y,a+3,e,v;
    else
        local C=J[95](N,V);
        return not(C>=128)and 103 or 27,C,a,e,G;
    end;
end,[126]=function(J,C,v,y,N,V,a,e,e,Y,G,G,l,Z,D,o,o)
    local o,i,j,t,W,b,u,k,n,T,c,z,B=J[34],J[10],J[88],J[12],J[33],J[29],J[25],J[76],J[62],J[95],J[101],J[82],J[92];
    return function(h,F)
        local F,x,R,p,O,S,g,_,P,K,H,f,A=o,i,j,t,W,b,u,k,n,T,c,z,B;
        return function(...)
            local o,i,j;
            local t,W,b,u,k,n=4237279811;
            local T=F(Z);
            local Z,c,z,B;
            local F=x();
            local x,U;
            if D==217 then
                x,U=e,D;
                while true do
                    local m=V[x];
                    if m>=23 then
                        if m<34 then
                            if m<28 then
                                if m>=25 then
                                    if m<26 then
                                        T[33]=T[4]+G[x+2];
                                        T[31]=J[74];
                                        T[V[x+1]]=y[x+2];
                                        T[31]=T[31](T[32],T[33]);
                                        local s,d=l[x],T[31];
                                        local E,L=R(s,4294967295),R(d,4294967295);
                                        local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                        s=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            local E=s%4294967296;
                                            if E~=E then
                                                d=0;
                                                break;
                                            end;
                                            d=E-E%1;
                                        until true;
                                        T[7]=d;
                                        T[33]=T[4]+y[x];
                                        T[31]=J[29];
                                        T[32]=G[x];
                                        W=V[x+2];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        local E,L,Q=Y[x+1],T[31],R(50319422,4294967295);
                                        local q,w,I=R(L,4294967295),R(Q,65535),p(Q,16);
                                        s,d=R(q,65535),p(q,16);
                                        L=R(w*s+O(R(w*d+I*s,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            s=L%4294967296;
                                            if s~=s then
                                                d=0;
                                                break;
                                            end;
                                            d=s-s%1;
                                        until true;
                                        T[E]=d;
                                        T[v[x+1]]=T[7]+T[4];
                                        T[4]=T[6]+T[4];
                                        d,L=T[N[x+1]];
                                        repeat
                                            E=d%4294967296;
                                            if E~=E then
                                                L=0;
                                                break;
                                            end;
                                            L=E-E%1;
                                        until true;
                                        T[4]=L;
                                        x=Y[x+2]-2+2;
                                    else
                                        if m~=27 then
                                            W=30;
                                            T[2]=J[V[x+2]];
                                            T[3]=J[V[x+1]];
                                            T[Y[x+1]]=J[100];
                                            T[6]=J[v[x+2]];
                                            T[7]=J[54];
                                            local s,d,E=Y[x],T[2];
                                            repeat
                                                local L=d%4294967296;
                                                if L~=L then
                                                    E=0;
                                                    break;
                                                end;
                                                E=L-L%1;
                                            until true;
                                            T[s]=E;
                                            d,s=T[3];
                                            repeat
                                                E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[3]=s;
                                            s,E=T[4];
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            T[4]=E;
                                            T[N[x+1]]=J[29];
                                            T[v[x]]=N[x+2];
                                            T[31]=T[1];
                                            B,n,k=T[W],T[31],T[32];
                                            T[W]=B(n,k);
                                            T[Y[x+2]]=T[30];
                                            E,s=T[6];
                                            repeat
                                                d=E%4294967296;
                                                if d~=d then
                                                    s=0;
                                                    break;
                                                end;
                                                s=d-d%1;
                                            until true;
                                            T[6]=s;
                                            x=v[x+1]-2+2;
                                        else
                                            W=30;
                                            T[3]=2*T[3];
                                            T[V[x+1]]=1-T[3];
                                            T[32]=T[3]*T[2];
                                            T[30]=T[7];
                                            T[31]=T[21];
                                            B,n,k=T[W],T[31],T[32];
                                            T[W]=B(n,k);
                                            T[8]=not T[30];
                                            T[30]=J[29];
                                            T[32]=v[x+1];
                                            T[Y[x]]=T[1];
                                            x=v[x]-1+1;
                                        end;
                                    end;
                                else
                                    if m==24 then
                                        T[3]=1+T[3];
                                        T[4]=T[4]-1023;
                                        T[4]=V[x+1]^T[4];
                                        T[3]=T[3]*T[4];
                                        T[2]=2*T[2];
                                        T[2]=1-T[v[x]];
                                        T[Y[x]]=T[N[x+1]]*T[3];
                                        T[8]=T[21]~=T[2];
                                        x=(if T[8]then N[x]-1 else v[x+1]-1)+1;
                                    else
                                        T[2]=F[l[x]];
                                        T[2]=T[2](T[21]);
                                        T[8]=T[2]~=G[x];
                                        x=v[x];
                                    end;
                                end;
                            else
                                if m>=31 then
                                    if m<32 then
                                        T[31]=T[4]+l[x];
                                        T[V[x+1]]=J[88];
                                        T[V[x+2]]=G[x];
                                        W=N[x+2];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        local s,d=y[x+2],T[29];
                                        local E,L=R(s,4294967295),R(d,4294967295);
                                        local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                        d=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                        s=nil;
                                        repeat
                                            local E=d%4294967296;
                                            if E~=E then
                                                s=0;
                                                break;
                                            end;
                                            s=E-E%1;
                                        until true;
                                        T[4]=s;
                                        T[4]=T[7]+T[v[x]];
                                        T[N[x+1]]=T[6]+T[4];
                                        d,s=T[4];
                                        repeat
                                            local E=d%4294967296;
                                            if E~=E then
                                                s=0;
                                                break;
                                            end;
                                            s=E-E%1;
                                        until true;
                                        T[4]=s;
                                        T[6]=T[3];
                                        s,d=T[6];
                                        repeat
                                            local E=s%4294967296;
                                            if E~=E then
                                                d=0;
                                                break;
                                            end;
                                            d=E-E%1;
                                        until true;
                                        T[6]=d;
                                        T[10]=T[6]+l[x+2];
                                        local E,L,Q=v[x+1],T[10],R(6946478,4294967295);
                                        local q,w,I=R(L,4294967295),R(Q,65535),p(Q,16);
                                        s,d=R(q,65535),p(q,16);
                                        L=R(w*s+O(R(w*d+I*s,65535),16),4294967295);
                                        s=nil;
                                        repeat
                                            d=L%4294967296;
                                            if d~=d then
                                                s=0;
                                                break;
                                            end;
                                            s=d-d%1;
                                        until true;
                                        T[E]=s;
                                        x=Y[x+1]-2+2;
                                    else
                                        if m==33 then
                                         else
                                            T[V[x+3]]=T[3]+y[x];
                                            local s,d=y[x+1],x+1;
                                            local E,L=T[V[d]],R(s,4294967295);
                                            local Q,q,w=R(E,4294967295),R(L,65535),p(L,16);
                                            E,d=R(Q,65535),p(Q,16);
                                            s=R(q*E+O(R(q*d+w*E,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            T[6]=E;
                                            T[V[x+2]]=G[x+2]+T[6];
                                            T[33]=T[3]+l[x];
                                            T[31]=J[74];
                                            T[32]=G[x+1];
                                            W=v[x+2];
                                            B,n,k=T[W],T[W+1],T[W+2];
                                            T[W]=B(n,k);
                                            E,d=l[x+3],x+3;
                                            local L,Q=T[N[d]],R(E,4294967295);
                                            s,E,d=R(L,4294967295),R(Q,65535),p(Q,16);
                                            local Q,q=R(s,65535),p(s,16);
                                            s=R(E*Q+O(R(E*q+d*Q,65535),16),4294967295);
                                            L=nil;
                                            repeat
                                                E=s%4294967296;
                                                if E~=E then
                                                    L=0;
                                                    break;
                                                end;
                                                L=E-E%1;
                                            until true;
                                            T[6]=L;
                                            T[33]=T[3]+G[x];
                                            T[31]=J[Y[x+1]];
                                            T[32]=y[x+3];
                                            x=Y[x+2]-3+3;
                                        end;
                                    end;
                                else
                                    if m>=29 then
                                        if m==30 then
                                            W,B,n,k=Y[x],N[x],v[x],S(t,R(p(t,14),262143),(R(p(t,28),15)));
                                            z=n<16384 and 7 or(n<2097152 and 14 or 21);
                                            o,c=p(n,z),R(n,O(1,z)-1);
                                            v[x]=S(c,64,(R(k,127)));
                                            V[x]=S(o,69,(R(p(k,21),127)));
                                            N[x]=S(B,87,(R(p(k,14),127)));
                                            Y[x]=S(W,54,(R(p(k,7),127)));
                                            x=x-1;
                                        else
                                            W=30;
                                            T[V[x+1]]=T[29]+T[3];
                                            T[2]=T[2]+T[3];
                                            local s,d=T[2];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[2]=d;
                                            T[V[x+2]]=T[2];
                                            s,d=T[v[x+1]];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[3]=d;
                                            T[N[x]]=T[3]+y[x];
                                            s,d=G[x+2],T[10];
                                            local E,L=R(s,4294967295),R(d,4294967295);
                                            local s,Q,q,w=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            d=R(s*q+O(R(s*w+Q*q,65535),16),4294967295);
                                            q=nil;
                                            repeat
                                                Q=d%4294967296;
                                                if Q~=Q then
                                                    q=0;
                                                    break;
                                                end;
                                                q=Q-Q%1;
                                            until true;
                                            T[6]=q;
                                            T[4]=y[x+2]+T[6];
                                            T[10]=G[x+1];
                                            t=T[10];
                                            T[32]=T[3]+l[x+1];
                                            T[30]=J[74];
                                            T[31]=105857202;
                                            B,n,k=T[W],T[31],T[32];
                                            T[W]=B(n,k);
                                            x=Y[x+2]-2+2;
                                        end;
                                    else
                                        t,W=T[12],30;
                                        T[V[x+3]]=T[10]+T[6];
                                        local s,d,E=V[x+4],T[V[x+1]];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        s,E=T[2];
                                        repeat
                                            d=s%4294967296;
                                            if d~=d then
                                                E=0;
                                                break;
                                            end;
                                            E=d-d%1;
                                        until true;
                                        T[2]=E;
                                        T[13]=T[V[x+2]]+y[x];
                                        s,E=G[x+3],x+3;
                                        local L,Q=T[Y[E]],R(s,4294967295);
                                        s,E,d=R(L,4294967295),R(Q,65535),p(Q,16);
                                        local Q,q=R(s,65535),p(s,16);
                                        s=R(E*Q+O(R(E*q+d*Q,65535),16),4294967295);
                                        L=nil;
                                        repeat
                                            d=s%4294967296;
                                            if d~=d then
                                                L=0;
                                                break;
                                            end;
                                            L=d-d%1;
                                        until true;
                                        T[12]=L;
                                        T[N[x+4]]=y[x+4]+T[12];
                                        T[Y[x]]=T[2]+G[x+2];
                                        T[30]=J[N[x+1]];
                                        T[31]=l[x+4];
                                        B,n,k=T[W],T[31],T[32];
                                        T[W]=B(n,k);
                                        d,E,s=v[x+3],Y[x+2],x+2;
                                        local Q,q=T[v[s]],R(E,4294967295);
                                        E,s,L=R(Q,4294967295),R(q,65535),p(q,16);
                                        local q,w=R(E,65535),p(E,16);
                                        Q=R(s*q+O(R(s*w+L*q,65535),16),4294967295);
                                        E=nil;
                                        repeat
                                            L=Q%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[d]=E;
                                        x=v[x+1]-4+4;
                                    end;
                                end;
                            end;
                        else
                            if m>=40 then
                                if m<43 then
                                    if m<41 then
                                        T[V[x+1]]=l[x+1]+T[V[x+3]];
                                        T[V[x+2]]=T[6]+G[x+4];
                                        T[V[x+4]]=J[74];
                                        T[v[x+1]]=l[x+4];
                                        T[30]=T[30](T[31],T[32]);
                                        W=30;
                                        local s,d=y[x+4],x+3;
                                        local E,L=T[N[d]],R(s,4294967295);
                                        local Q,q,w=R(E,4294967295),R(L,65535),p(L,16);
                                        d,E=R(Q,65535),p(Q,16);
                                        s=R(q*d+O(R(q*E+w*d,65535),16),4294967295);
                                        E=nil;
                                        repeat
                                            d=s%4294967296;
                                            if d~=d then
                                                E=0;
                                                break;
                                            end;
                                            E=d-d%1;
                                        until true;
                                        T[12]=E;
                                        T[32]=T[6]+y[x+2];
                                        T[Y[x]]=J[88];
                                        T[31]=G[x];
                                        B,n,k=T[W],T[31],T[32];
                                        T[W]=B(n,k);
                                        E,d,s=v[x+3],l[x+2],T[30];
                                        local L,Q=R(d,4294967295),R(s,4294967295);
                                        local q,w,I,M=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                        s=R(q*I+O(R(q*M+w*I,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            local L=s%4294967296;
                                            if L~=L then
                                                d=0;
                                                break;
                                            end;
                                            d=L-L%1;
                                        until true;
                                        T[E]=d;
                                        T[N[x+1]]=T[N[x+2]]+T[6];
                                        T[12]=l[x+3];
                                        x=v[x]-4+4;elseif m==42 then
                                        T[21]=F[G[x+3]];
                                        T[2]=J[98];
                                        T[V[x+3]]=J[89];
                                        T[4]=J[100];
                                        T[6]=J[115];
                                        T[V[x+1]]=J[V[x+2]];
                                        local s,d,E=Y[x+1],T[Y[x+3]];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        E,d,s=v[x+2],T[3];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                s=0;
                                                break;
                                            end;
                                            s=L-L%1;
                                        until true;
                                        T[E]=s;
                                        d,E=T[4];
                                        repeat
                                            s=d%4294967296;
                                            if s~=s then
                                                E=0;
                                                break;
                                            end;
                                            E=s-s%1;
                                        until true;
                                        T[3]=E;
                                        d,E,s=v[x],T[N[x+1]];
                                        repeat
                                            local L=E%4294967296;
                                            if L~=L then
                                                s=0;
                                                break;
                                            end;
                                            s=L-L%1;
                                        until true;
                                        T[d]=s;
                                        d,s=T[N[x]];
                                        repeat
                                            E=d%4294967296;
                                            if E~=E then
                                                s=0;
                                                break;
                                            end;
                                            s=E-E%1;
                                        until true;
                                        T[6]=s;
                                        U=Y[x+2];
                                        x=N[x+2]+1;
                                        break;
                                    else
                                        U=N[x];
                                        x=v[x]+1;
                                        break;
                                    end;
                                else
                                    if m>=44 then
                                        if m==45 then
                                            local s,d=l[x+4],T[30];
                                            local E,L=R(s,4294967295),R(d,4294967295);
                                            local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            d=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[6]=s;
                                            T[V[x+4]]=T[3]+y[x+3];
                                            T[30]=J[29];
                                            T[31]=V[x+3];
                                            T[30]=T[30](T[31],T[32]);
                                            s,d=nil;
                                            s,W,d=y[x+4],30,T[30];
                                            local E,L=R(s,4294967295),R(d,4294967295);
                                            local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            d=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[3]=s;
                                            T[3]=T[6]+T[3];
                                            T[3]=T[4]+T[3];
                                            d,s=T[3];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[3]=s;
                                            T[4]=T[V[x+1]];
                                            d,s=T[4];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[4]=s;
                                            T[12]=T[4]+l[x+3];
                                            s,d=T[12],R(130276637,4294967295);
                                            local E,L,Q=R(s,4294967295),R(d,65535),p(d,16);
                                            d,s=R(E,65535),p(E,16);
                                            local E=R(L*d+O(R(L*s+Q*d,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                d=E%4294967296;
                                                if d~=d then
                                                    s=0;
                                                    break;
                                                end;
                                                s=d-d%1;
                                            until true;
                                            T[10]=s;
                                            T[6]=y[x]+T[10];
                                            T[32]=T[4]+G[x+1];
                                            T[V[x+2]]=J[74];
                                            T[31]=l[x+1];
                                            T[W]=T[W](T[31],T[32]);
                                            local L,Q,q,w=G[x+4],T[30];
                                            q,W,w=R(L,4294967295),30,R(Q,4294967295);
                                            E,d,s,Q=R(q,65535),p(q,16),R(w,65535),p(w,16);
                                            L=R(E*s+O(R(E*Q+d*s,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                Q=L%4294967296;
                                                if Q~=Q then
                                                    d=0;
                                                    break;
                                                end;
                                                d=Q-Q%1;
                                            until true;
                                            T[10]=d;
                                            T[32]=T[Y[x]]+l[x+2];
                                            T[30]=J[88];
                                            T[N[x+2]]=y[x+1];
                                            B,n,k=T[W],T[31],T[32];
                                            T[W]=B(n,k);
                                            d,s=y[x+2],T[30];
                                            E,Q=R(d,4294967295),R(s,4294967295);
                                            local d,q,w,I=R(E,65535),p(E,16),R(Q,65535),p(Q,16);
                                            s=R(d*w+O(R(d*I+q*w,65535),16),4294967295);
                                            Q=nil;
                                            repeat
                                                L=s%4294967296;
                                                if L~=L then
                                                    Q=0;
                                                    break;
                                                end;
                                                Q=L-L%1;
                                            until true;
                                            T[4]=Q;
                                            T[N[x+3]]=T[N[x]]+T[4];
                                            T[4]=T[6]+T[4];
                                            x=x+4;
                                        else
                                            W=32;
                                            T[32]=J[V[x+2]];
                                            T[34]=l[x+1];
                                            T[V[x+1]]=T[v[x]];
                                            B,n,k=T[W],T[33],T[34];
                                            T[W]=B(n,k);
                                            T[N[x+2]]=T[N[x]]+T[N[x+1]];
                                            T[3]=T[30]+T[3];
                                            T[2]=T[Y[x+2]]+T[3];
                                            local s,d=T[2];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[2]=d;
                                            T[v[x+2]]=T[2];
                                            d,s=T[3];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[3]=s;
                                            x=v[x+1]-2+2;
                                        end;
                                    else
                                        T[31]=T[1];
                                        W=V[x+1];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        local s,d,E=N[x+1],T[v[x+1]],R(220626869,4294967295);
                                        local L,Q,q=R(d,4294967295),R(E,65535),p(E,16);
                                        E,d=R(L,65535),p(L,16);
                                        L=R(Q*E+O(R(Q*d+q*E,65535),16),4294967295);
                                        Q=nil;
                                        repeat
                                            q=L%4294967296;
                                            if q~=q then
                                                Q=0;
                                                break;
                                            end;
                                            Q=q-q%1;
                                        until true;
                                        T[s]=Q;
                                        T[8]=T[8]+T[10];
                                        T[7]=T[7]+T[8];
                                        E,q,L=Y[x+1],T[7];
                                        repeat
                                            Q=q%4294967296;
                                            if Q~=Q then
                                                L=0;
                                                break;
                                            end;
                                            L=Q-Q%1;
                                        until true;
                                        T[E]=L;
                                        T[7]=G[x];
                                        x=Y[x]-1+1;
                                    end;
                                end;
                            else
                                if m>=37 then
                                    if m>=38 then
                                        if m==39 then
                                            local s,d=T[6];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[4]=d;
                                            d,s=T[10];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[6]=s;
                                            T[29]=J[V[x+1]];
                                            T[V[x+2]]=l[x+1];
                                            T[29]=T[29](T[30],T[31]);
                                            W,T[30]=30,J[29];
                                            T[32]=y[x+2];
                                            T[31]=T[2];
                                            T[W]=T[W](T[31],T[32]);
                                            T[2]=T[29]+T[30];
                                            T[2]=27100756+T[2];
                                            T[29]=J[29];
                                            T[v[x]]=l[x];
                                            T[30]=T[3];
                                            W=N[x+2];
                                            B,n,k=T[W],T[W+1],T[W+2];
                                            T[W]=B(n,k);
                                            d,s=v[x+1],T[1];
                                            local E,L=R(d,4294967295),R(s,4294967295);
                                            local s,Q,q,w=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            E=R(s*q+O(R(s*w+Q*q,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                d=E%4294967296;
                                                if d~=d then
                                                    w=0;
                                                    break;
                                                end;
                                                w=d-d%1;
                                            until true;
                                            T[3]=w;
                                            T[3]=T[N[x]]+l[x+2];
                                            T[30]=J[74];
                                            x=N[x+1]-2+2;
                                        else
                                            T[7]=l[x+4]+T[8];
                                            T[31]=T[3]+y[x+1];
                                            T[29]=J[74];
                                            T[V[x+3]]=l[x];
                                            T[29]=T[29](T[30],T[31]);
                                            local s,d,E=V[x+2],l[x+1],x+1;
                                            local L,Q=T[V[E]],R(d,4294967295);
                                            local q,w,I=R(L,4294967295),R(Q,65535),p(Q,16);
                                            E,L=R(q,65535),p(q,16);
                                            d=R(w*E+O(R(w*L+I*E,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                L=d%4294967296;
                                                if L~=L then
                                                    E=0;
                                                    break;
                                                end;
                                                E=L-L%1;
                                            until true;
                                            T[s]=E;
                                            T[V[x+4]]=T[3]+G[x];
                                            T[29]=J[N[x+1]];
                                            T[30]=y[x+2];
                                            W=N[x+2];
                                            B,n,k=T[W],T[W+1],T[W+2];
                                            T[W]=B(n,k);
                                            s,d=G[x+3],T[29];
                                            L,E=R(s,4294967295),R(d,4294967295);
                                            local Q,q,w,I=R(L,65535),p(L,16),R(E,65535),p(E,16);
                                            d=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                            L=nil;
                                            repeat
                                                s=d%4294967296;
                                                if s~=s then
                                                    L=0;
                                                    break;
                                                end;
                                                L=s-s%1;
                                            until true;
                                            T[3]=L;
                                            T[3]=T[8]+T[3];
                                            T[3]=T[7]+T[3];
                                            L,s=T[3];
                                            repeat
                                                E=L%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[3]=s;
                                            T[6]=T[6]*67108864;
                                            T[3]=T[6]+T[Y[x+3]];
                                            T[3]=T[3]/y[x+4];
                                            T[7]=G[x+4];
                                            t=T[7];
                                            x=Y[x+2]-4+4;
                                        end;
                                    else
                                        W=31;
                                        B,n,k=T[W],T[32],T[33];
                                        T[W]=B(n,k);
                                        local s,d,E=V[x+1],y[x+1],T[31];
                                        local L,Q=R(d,4294967295),R(E,4294967295);
                                        local q,w,I,M=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                        E=R(q*I+O(R(q*M+w*I,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            local L=E%4294967296;
                                            if L~=L then
                                                d=0;
                                                break;
                                            end;
                                            d=L-L%1;
                                        until true;
                                        T[s]=d;
                                        T[3]=T[6]+T[3];
                                        T[3]=T[4]+T[3];
                                        d,E,s=V[x+2],T[3];
                                        repeat
                                            local L=E%4294967296;
                                            if L~=L then
                                                s=0;
                                                break;
                                            end;
                                            s=L-L%1;
                                        until true;
                                        T[d]=s;
                                        T[4]=T[2];
                                        s,d,E=N[x+1],T[4];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        T[8]=T[4]+l[x];
                                        s,E=T[8],R(50319421,4294967295);
                                        local L,Q,q=R(s,4294967295),R(E,65535),p(E,16);
                                        d,E=R(L,65535),p(L,16);
                                        s=R(Q*d+O(R(Q*E+q*d,65535),16),4294967295);
                                        E=nil;
                                        repeat
                                            d=s%4294967296;
                                            if d~=d then
                                                E=0;
                                                break;
                                            end;
                                            E=d-d%1;
                                        until true;
                                        T[7]=E;
                                        T[Y[x+1]]=l[x+2]+T[7];
                                        x=v[x]-2+2;
                                    end;
                                else
                                    if m>=35 then
                                        if m~=36 then
                                            W=30;
                                            local s,d=T[4];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[4]=d;
                                            T[V[x+1]]=J[v[x+1]];
                                            T[32]=311518478;
                                            T[31]=T[1];
                                            B,n,k=T[W],T[31],T[32];
                                            T[W]=B(n,k);
                                            T[Y[x]]=T[Y[x+1]];
                                            T[6]=T[2];
                                            d,s=T[6];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[6]=s;
                                            T[13]=T[6]+G[x];
                                            d,s=y[x],T[13];
                                            local E,L=R(d,4294967295),R(s,4294967295);
                                            local d,Q,q,w=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            s=R(d*q+O(R(d*w+Q*q,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            T[12]=E;
                                            x=N[x+1]-1+1;
                                        else
                                            B,W=N[x],v[x]+1;
                                            for s=1,Y[x],1 do
                                                B=R(S(B,(O(B,13))),536870911);
                                                B=S(B,(p(B,13)));
                                                B=R(S(B,(O(B,14))),536870911);
                                                v[W]=S(v[W],(R(p(B,0),127)));
                                                Y[W]=S(Y[W],(R(p(B,7),127)));
                                                N[W]=S(N[W],(R(p(B,14),127)));
                                                V[W]=S(V[W],(R(p(B,21),127)));
                                                W=W+1;
                                            end;
                                            V[x]=33;
                                        end;
                                    else
                                        local s,d=T[7];
                                        repeat
                                            local E=s%4294967296;
                                            if E~=E then
                                                d=0;
                                                break;
                                            end;
                                            d=E-E%1;
                                        until true;
                                        T[7]=d;
                                        T[30]=J[29];
                                        T[32]=G[x+2];
                                        T[V[x+1]]=T[V[x+2]];
                                        T[30]=T[30](T[31],T[32]);
                                        W,T[31]=31,J[29];
                                        T[33]=G[x+1];
                                        T[32]=T[3];
                                        B,n,k=T[W],T[32],T[33];
                                        T[W]=B(n,k);
                                        T[2]=T[Y[x+2]]+T[31];
                                        T[2]=l[x]+T[2];
                                        T[3]=y[x+1];
                                        t=T[Y[x+1]];
                                        T[30]=J[29];
                                        T[v[x]]=y[x+2];
                                        x=N[x]-2+2;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if m<11 then
                            if m<5 then
                                if m>=2 then
                                    if m<3 then
                                        W,B={},20;
                                        J:f6(W,0,...);
                                        g(W,1,3,B,T);
                                        T[V[x+1]]=G[x+1];
                                        t=T[2];
                                        T[6]=J[29];
                                        T[3]=54170103;
                                        T[4]=0;
                                        T[v[x+1]]=T[6];
                                        x=N[x]-1+1;
                                    else
                                        if m==4 then
                                            T[7]=F[y[x+1]];
                                            T[2]=J[98];
                                            T[3]=J[89];
                                            T[4]=J[V[x+1]];
                                            T[6]=J[115];
                                            T[Y[x+1]]=J[54];
                                            T[12]=y[x];
                                            t=T[12];
                                            local s,d=T[Y[x]];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[30]=d;
                                            d,s=T[3];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[2]=s;
                                            s,d=T[4];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[3]=d;
                                            x=N[x]-1+1;
                                        else
                                            T[31]=J[74];
                                            T[32]=l[x];
                                            T[31]=T[31](T[32],T[33]);
                                            W=31;
                                            local s,d=y[x],T[31];
                                            local E,L=R(s,4294967295),R(d,4294967295);
                                            local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            s=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[8]=d;
                                            T[33]=T[2]+G[x+4];
                                            T[31]=J[29];
                                            T[V[x+3]]=G[x+1];
                                            B,n,k=T[W],T[32],T[33];
                                            T[W]=B(n,k);
                                            s,d=T[31],R(427443599,4294967295);
                                            local E,L,Q=R(s,4294967295),R(d,65535),p(d,16);
                                            d,s=R(E,65535),p(E,16);
                                            local E=R(L*d+O(R(L*s+Q*d,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                s=E%4294967296;
                                                if s~=s then
                                                    d=0;
                                                    break;
                                                end;
                                                d=s-s%1;
                                            until true;
                                            T[2]=d;
                                            T[2]=T[V[x+1]]+T[2];
                                            T[2]=T[7]+T[V[x+4]];
                                            s,E=T[V[x+2]];
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            T[2]=E;
                                            T[Y[x+2]]=T[N[x+3]]*v[x+2];
                                            T[2]=T[Y[x+3]]+T[2];
                                            T[2]=T[Y[x+4]]/y[x+3];
                                            T[2]=1+T[2];
                                            T[4]=T[N[x+2]]-1023;
                                            T[4]=2^T[4];
                                            T[2]=T[2]*T[4];
                                            T[3]=2*T[3];
                                            T[3]=1-T[3];
                                            T[2]=T[v[x+4]]*T[2];
                                            T[7]=T[22]~=T[2];
                                            x=(if T[7]then v[x+1]-4 else N[x]-4)+4;
                                        end;
                                    end;
                                else
                                    if m~=1 then
                                        W,T[2]=28,T[28]+T[29];
                                        T[V[x+1]]=y[x]+T[2];
                                        T[28]=J[29];
                                        T[30]=y[x+1];
                                        T[29]=T[3];
                                        T[W]=T[W](T[29],T[30]);
                                        W=29;
                                        T[29]=J[29];
                                        T[31]=l[x+1];
                                        T[30]=T[N[x]];
                                        B,n,k=T[W],T[30],T[31];
                                        T[W]=B(n,k);
                                        T[30]=J[29];
                                        T[32]=l[x];
                                        x=N[x+1]-1+1;
                                    else
                                        T[31]=T[6];
                                        W=V[x+2];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        T[3]=T[29]+T[V[x+1]];
                                        T[3]=T[28]+T[N[x]];
                                        T[Y[x+1]]=T[2]+T[3];
                                        local s,d,E=Y[x],T[v[x+1]];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        T[v[x+2]]=T[3];
                                        s,E,d=N[x+2],T[2];
                                        repeat
                                            local L=E%4294967296;
                                            if L~=L then
                                                d=0;
                                                break;
                                            end;
                                            d=L-L%1;
                                        until true;
                                        T[s]=d;
                                        T[7]=T[2]+G[x+1];
                                        s,E=l[x+2],T[7];
                                        local d,L=R(s,4294967295),R(E,4294967295);
                                        local s,E,Q,q=R(d,65535),p(d,16),R(L,65535),p(L,16);
                                        L=R(s*Q+O(R(s*q+E*Q,65535),16),4294967295);
                                        E=nil;
                                        repeat
                                            s=L%4294967296;
                                            if s~=s then
                                                E=0;
                                                break;
                                            end;
                                            E=s-s%1;
                                        until true;
                                        T[6]=E;
                                        x=v[x]-2+2;
                                    end;
                                end;
                            else
                                if m<8 then
                                    if m<6 then
                                        T[32]=V[x+1];
                                        T[31]=T[1];
                                        T[30]=T[30](T[31],T[32]);
                                        local s,d=G[x],x+1;
                                        local E,L=T[v[d]],R(s,4294967295);
                                        local Q,q,w=R(E,4294967295),R(L,65535),p(L,16);
                                        d,s=R(Q,65535),p(Q,16);
                                        E=R(q*d+O(R(q*s+w*d,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            s=E%4294967296;
                                            if s~=s then
                                                d=0;
                                                break;
                                            end;
                                            d=s-s%1;
                                        until true;
                                        T[10]=d;
                                        T[30]=J[88];
                                        T[32]=135223351;
                                        T[31]=T[1];
                                        W=Y[x];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        s,d=y[x],T[30];
                                        local L,Q=R(s,4294967295),R(d,4294967295);
                                        local q,w,I,M=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                        E=R(q*I+O(R(q*M+w*I,65535),16),4294967295);
                                        s=nil;
                                        repeat
                                            d=E%4294967296;
                                            if d~=d then
                                                s=0;
                                                break;
                                            end;
                                            s=d-d%1;
                                        until true;
                                        T[12]=s;
                                        T[10]=T[N[x+1]]+T[12];
                                        x=Y[x+1]-1+1;
                                    else
                                        if m==7 then
                                            T[7]=210441552+T[V[x+1]];
                                            T[31]=T[6]+y[x+2];
                                            T[29]=J[V[x+2]];
                                            T[30]=G[x+2];
                                            W=Y[x];
                                            T[W]=T[W](T[W+1],T[W+2]);
                                            local s,d;
                                            s,W,d=y[x+1],29,T[v[x]];
                                            local E,L=R(s,4294967295),R(d,4294967295);
                                            local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                            d=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[8]=s;
                                            T[31]=T[6]+G[x];
                                            T[29]=J[29];
                                            T[30]=l[x+1];
                                            B,n,k=T[W],T[30],T[31];
                                            T[W]=B(n,k);
                                            d,s=T[N[x+1]],R(6946479,4294967295);
                                            local E,L,Q=R(d,4294967295),R(s,65535),p(s,16);
                                            d,s=R(E,65535),p(E,16);
                                            local E=R(L*d+O(R(L*s+Q*d,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                s=E%4294967296;
                                                if s~=s then
                                                    d=0;
                                                    break;
                                                end;
                                                d=s-s%1;
                                            until true;
                                            T[6]=d;
                                            x=Y[x+2]-2+2;
                                        else
                                            B,W=(S(Y[x],(R(S(t,(R(p(t,29),7))),536870911)))),v[x]+1;
                                            for s=1,N[x],1 do
                                                B=R(S(B,(O(B,13))),536870911);
                                                B=S(B,(p(B,13)));
                                                B=R(S(B,(O(B,14))),536870911);
                                                v[W]=S(v[W],(R(p(B,0),127)));
                                                Y[W]=S(Y[W],(R(p(B,7),127)));
                                                N[W]=S(N[W],(R(p(B,14),127)));
                                                V[W]=S(V[W],(R(p(B,21),127)));
                                                W=W+1;
                                            end;
                                            V[x]=33;
                                        end;
                                    end;
                                else
                                    if m<9 then
                                        local s,d,E=V[x+1],T[4];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        d,s=T[V[x+2]];
                                        repeat
                                            E=d%4294967296;
                                            if E~=E then
                                                s=0;
                                                break;
                                            end;
                                            s=E-E%1;
                                        until true;
                                        T[4]=s;
                                        E,s,d=N[x+2],T[7];
                                        repeat
                                            local L=s%4294967296;
                                            if L~=L then
                                                d=0;
                                                break;
                                            end;
                                            d=L-L%1;
                                        until true;
                                        T[E]=d;
                                        T[28]=J[29];
                                        T[v[x+1]]=l[x+2];
                                        T[28]=T[28](T[29],T[30]);
                                        T[29]=J[29];
                                        T[31]=l[x+1];
                                        T[v[x]]=T[2];
                                        W=Y[x];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        x=N[x+1]-2+2;
                                    else
                                        if m==10 then
                                            T[29]=T[29](T[30],T[31]);
                                            W=29;
                                            local s,d=G[x],x+1;
                                            local E,L=T[V[d]],R(s,4294967295);
                                            local Q,q,w=R(E,4294967295),R(L,65535),p(L,16);
                                            s,d=R(Q,65535),p(Q,16);
                                            E=R(q*s+O(R(q*d+w*s,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                s=E%4294967296;
                                                if s~=s then
                                                    d=0;
                                                    break;
                                                end;
                                                d=s-s%1;
                                            until true;
                                            T[2]=d;
                                            T[2]=T[V[x+3]]+T[2];
                                            T[V[x+2]]=T[4]+T[2];
                                            d,s=T[2];
                                            repeat
                                                E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[2]=s;
                                            T[4]=T[3];
                                            s,d,E=v[x+1],T[4];
                                            repeat
                                                local L=d%4294967296;
                                                if L~=L then
                                                    E=0;
                                                    break;
                                                end;
                                                E=L-L%1;
                                            until true;
                                            T[s]=E;
                                            T[8]=T[4]+l[x+2];
                                            s,d=l[x],T[8];
                                            local L,Q=R(s,4294967295),R(d,4294967295);
                                            local q,w,I,M=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                            E=R(q*I+O(R(q*M+w*I,65535),16),4294967295);
                                            d=nil;
                                            repeat
                                                s=E%4294967296;
                                                if s~=s then
                                                    d=0;
                                                    break;
                                                end;
                                                d=s-s%1;
                                            until true;
                                            T[7]=d;
                                            T[6]=y[x]+T[v[x+2]];
                                            T[31]=T[N[x+3]]+l[x+1];
                                            T[29]=J[74];
                                            T[30]=G[x+2];
                                            B,n,k=T[W],T[30],T[31];
                                            T[W]=B(n,k);
                                            E,d=l[x+3],T[29];
                                            local L,Q=R(E,4294967295),R(d,4294967295);
                                            local q,w,I,M=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                            s=R(q*I+O(R(q*M+w*I,65535),16),4294967295);
                                            E=nil;
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    E=0;
                                                    break;
                                                end;
                                                E=d-d%1;
                                            until true;
                                            T[7]=E;
                                            x=v[x+3]-3+3;
                                        else
                                            W,T[V[x+2]]=29,T[8]+T[6];
                                            T[6]=T[7]+T[V[x+1]];
                                            local s,d,E=v[x+2],T[v[x+1]];
                                            repeat
                                                local L=d%4294967296;
                                                if L~=L then
                                                    E=0;
                                                    break;
                                                end;
                                                E=L-L%1;
                                            until true;
                                            T[s]=E;
                                            E,s=T[3];
                                            repeat
                                                d=E%4294967296;
                                                if d~=d then
                                                    s=0;
                                                    break;
                                                end;
                                                s=d-d%1;
                                            until true;
                                            T[3]=s;
                                            T[10]=T[3]+G[x+2];
                                            T[29]=J[29];
                                            T[31]=Y[x+2];
                                            T[30]=T[Y[x]];
                                            B,n,k=T[W],T[30],T[31];
                                            T[W]=B(n,k);
                                            T[1]=T[Y[x+1]];
                                            E,d=G[x+1],T[N[x]];
                                            local L,Q=R(E,4294967295),R(d,4294967295);
                                            local d,E,q,w=R(L,65535),p(L,16),R(Q,65535),p(Q,16);
                                            Q=R(d*q+O(R(d*w+E*q,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                L=Q%4294967296;
                                                if L~=L then
                                                    s=0;
                                                    break;
                                                end;
                                                s=L-L%1;
                                            until true;
                                            T[8]=s;
                                            x=v[x]-2+2;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if m<17 then
                                if m>=14 then
                                    if m<15 then
                                        W=N[x];
                                        B,n,k=T[W],T[W+1],T[W+2];
                                        T[W]=B(n,k);
                                        T[1]=T[30];
                                        T[2]=l[x];
                                        t=T[2];
                                        x=v[x];
                                    else
                                        if m==16 then
                                            T[2]=T[2]+l[x];
                                            T[2]=T[V[x+2]]+T[V[x+1]];
                                            local s,d=T[2];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[2]=d;
                                            T[6]=T[6]*v[x];
                                            T[2]=T[6]+T[N[x]];
                                            T[2]=T[Y[x+1]]/y[x+1];
                                            T[2]=1+T[2];
                                            T[Y[x+2]]=T[4]-1023;
                                            T[4]=2^T[4];
                                            T[2]=T[2]*T[N[x+1]];
                                            x=N[x+2]-2+2;
                                        else
                                            local s,d=T[6];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[6]=d;
                                            d,s=T[V[x+1]];
                                            repeat
                                                local E=d%4294967296;
                                                if E~=E then
                                                    s=0;
                                                    break;
                                                end;
                                                s=E-E%1;
                                            until true;
                                            T[2]=s;
                                            T[10]=T[Y[x]]+l[x+1];
                                            d,s=T[10],R(427443598,4294967295);
                                            local E,L,Q=R(d,4294967295),R(s,65535),p(s,16);
                                            s,d=R(E,65535),p(E,16);
                                            E=R(L*s+O(R(L*d+Q*s,65535),16),4294967295);
                                            s=nil;
                                            repeat
                                                L=E%4294967296;
                                                if L~=L then
                                                    s=0;
                                                    break;
                                                end;
                                                s=L-L%1;
                                            until true;
                                            T[8]=s;
                                            T[10]=G[x];
                                            t=T[10];
                                            T[7]=y[x+1]+T[8];
                                            T[33]=T[2]+y[x];
                                            x=N[x+1]-1+1;
                                        end;
                                    end;
                                else
                                    if m<12 then
                                        W,t=31,T[V[x+2]];
                                        T[V[x+1]]=T[6]+G[x];
                                        local s,d=l[x],T[10];
                                        local E,L=R(s,4294967295),R(d,4294967295);
                                        local Q,q,w,I=R(E,65535),p(E,16),R(L,65535),p(L,16);
                                        s=R(Q*w+O(R(Q*I+q*w,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            local E=s%4294967296;
                                            if E~=E then
                                                d=0;
                                                break;
                                            end;
                                            d=E-E%1;
                                        until true;
                                        T[8]=d;
                                        T[7]=407259483+T[8];
                                        T[33]=T[6]+l[x+1];
                                        T[31]=J[74];
                                        T[32]=G[x+1];
                                        B,n,k=T[W],T[32],T[33];
                                        T[W]=B(n,k);
                                        d,s=T[v[x]],R(2,4294967295);
                                        local E,L,Q=R(d,4294967295),R(s,65535),p(s,16);
                                        d,s=R(E,65535),p(E,16);
                                        local E=R(L*d+O(R(L*s+Q*d,65535),16),4294967295);
                                        s=nil;
                                        repeat
                                            d=E%4294967296;
                                            if d~=d then
                                                s=0;
                                                break;
                                            end;
                                            s=d-d%1;
                                        until true;
                                        T[6]=s;
                                        T[6]=T[N[x+2]]+y[x+2];
                                        T[6]=T[7]+T[6];
                                        x=v[x+1]-2+2;
                                    else
                                        if m~=13 then
                                            W,T[29]=29,J[V[x+1]];
                                            T[N[x+1]]=187480298;
                                            T[30]=T[1];
                                            B,n,k=T[W],T[30],T[31];
                                            T[W]=B(n,k);
                                            T[1]=T[29];
                                            T[29]=J[88];
                                            T[Y[x+1]]=G[x];
                                            T[31]=T[2];
                                            x=v[x+1]-1+1;
                                        else
                                            T[31]=T[4];
                                            T[30]=T[30](T[31],T[32]);
                                            T[31]=J[29];
                                            T[33]=G[x];
                                            T[32]=T[V[x+1]];
                                            W=v[x+1];
                                            T[W]=T[W](T[W+1],T[W+2]);
                                            W,T[32]=32,J[29];
                                            T[34]=276668829;
                                            T[33]=T[1];
                                            B,n,k=T[W],T[33],T[34];
                                            T[W]=B(n,k);
                                            T[v[x]]=T[32];
                                            x=Y[x+1]-1+1;
                                        end;
                                    end;
                                end;
                            else
                                if m>=20 then
                                    if m>=21 then
                                        if m~=22 then
                                            W=V[x+1];
                                            B,n,k=T[W],T[W+1],T[W+2];
                                            T[W]=B(n,k);
                                            T[1]=T[2];
                                            T[2]=J[98];
                                            T[3]=J[V[x+2]];
                                            T[Y[x]]=J[N[x]];
                                            T[6]=J[N[x+1]];
                                            T[7]=y[x+1];
                                            t=T[7];
                                            T[7]=J[Y[x+1]];
                                            local s,d=T[2];
                                            repeat
                                                local E=s%4294967296;
                                                if E~=E then
                                                    d=0;
                                                    break;
                                                end;
                                                d=E-E%1;
                                            until true;
                                            T[29]=d;
                                            local d,E,L=Y[x+2],T[3];
                                            repeat
                                                s=E%4294967296;
                                                if s~=s then
                                                    L=0;
                                                    break;
                                                end;
                                                L=s-s%1;
                                            until true;
                                            T[d]=L;
                                            x=v[x]-2+2;
                                        else
                                            W=29;
                                            T[4]=G[x+1]+T[6];
                                            T[31]=T[2]+y[x+2];
                                            T[29]=J[74];
                                            T[30]=G[x+2];
                                            B,n,k=T[W],T[30],T[31];
                                            T[W]=B(n,k);
                                            local s,d=y[x],x+2;
                                            local E,L=T[V[d]],R(s,4294967295);
                                            local Q,q,w=R(E,4294967295),R(L,65535),p(L,16);
                                            L,E=R(Q,65535),p(Q,16);
                                            d=R(q*L+O(R(q*E+w*L,65535),16),4294967295);
                                            w=nil;
                                            repeat
                                                s=d%4294967296;
                                                if s~=s then
                                                    w=0;
                                                    break;
                                                end;
                                                w=s-s%1;
                                            until true;
                                            T[6]=w;
                                            T[2]=T[2]+l[x];
                                            T[8]=l[x+1];
                                            t=T[8];
                                            x=v[x+1]-2+2;
                                        end;
                                    else
                                        W,T[3]=30,T[3]+T[10];
                                        local s,d,E=V[x+1],T[3];
                                        repeat
                                            local L=d%4294967296;
                                            if L~=L then
                                                E=0;
                                                break;
                                            end;
                                            E=L-L%1;
                                        until true;
                                        T[s]=E;
                                        T[30]=J[29];
                                        T[32]=G[x+1];
                                        T[31]=T[4];
                                        T[W]=T[W](T[31],T[32]);
                                        W=31;
                                        T[31]=J[29];
                                        T[33]=G[x];
                                        T[Y[x]]=T[v[x]];
                                        B,n,k=T[W],T[32],T[33];
                                        T[W]=B(n,k);
                                        T[v[x+1]]=T[30]+T[31];
                                        x=Y[x+1]-1+1;
                                    end;
                                else
                                    if m<18 then
                                        W=31;
                                        T[6]=T[2];
                                        local s,d=T[6];
                                        repeat
                                            local E=s%4294967296;
                                            if E~=E then
                                                d=0;
                                                break;
                                            end;
                                            d=E-E%1;
                                        until true;
                                        T[6]=d;
                                        d,s=T[1],R(220626868,4294967295);
                                        local E,L,Q=R(d,4294967295),R(s,65535),p(s,16);
                                        d,s=R(E,65535),p(E,16);
                                        local E=R(L*d+O(R(L*s+Q*d,65535),16),4294967295);
                                        d=nil;
                                        repeat
                                            s=E%4294967296;
                                            if s~=s then
                                                d=0;
                                                break;
                                            end;
                                            d=s-s%1;
                                        until true;
                                        T[7]=d;
                                        T[7]=T[V[x+1]]+l[x];
                                        T[31]=J[74];
                                        T[33]=208745945;
                                        T[32]=T[1];
                                        B,n,k=T[W],T[32],T[33];
                                        T[W]=B(n,k);
                                        s,d=G[x],x+1;
                                        local l,L=T[v[d]],R(s,4294967295);
                                        E,s,d=R(l,4294967295),R(L,65535),p(L,16);
                                        local L,Q=R(E,65535),p(E,16);
                                        l=R(s*L+O(R(s*Q+d*L,65535),16),4294967295);
                                        E=nil;
                                        repeat
                                            d=l%4294967296;
                                            if d~=d then
                                                E=0;
                                                break;
                                            end;
                                            E=d-d%1;
                                        until true;
                                        T[8]=E;
                                        T[30]=J[29];
                                        T[32]=208745945;
                                        x=N[x+1]-1+1;
                                    else
                                        x=if m==19 then if T[Y[x]]then N[x]else v[x]else v[x];
                                    end;
                                end;
                            end;
                        end;
                    end;
                    x=x+1;
                end;
            else
                x,U=e,D;
            end;
            if U==240 then
                while true do
                    local e,l=Y[x];
                    if e<19 then
                        if e>=9 then
                            if e>=14 then
                                if e<16 then
                                    if e~=15 then
                                        B,W=(S(V[x],(R(S(t,(R(p(t,29),7))),536870911)))),v[x]+1;
                                        for D=1,N[x],1 do
                                            B=R(S(B,(O(B,13))),536870911);
                                            B=S(B,(p(B,13)));
                                            B=R(S(B,(O(B,14))),536870911);
                                            v[W]=S(v[W],(R(p(B,0),127)));
                                            V[W]=S(V[W],(R(p(B,7),127)));
                                            N[W]=S(N[W],(R(p(B,14),127)));
                                            Y[W]=S(Y[W],(R(p(B,21),127)));
                                            W=W+1;
                                        end;
                                        Y[x]=19;
                                    else
                                        k,W,n,B,z=33,33,1,2,35;
                                        o=_(T[W](P(T,34,35)));
                                        g(o,1,n,W,T);
                                        T[3]=T[N[x]]+T[33];
                                        T[4]=y[x];
                                        t=T[4];
                                        T[3]=T[31]+T[3];
                                        T[2]=T[2]+T[3];
                                        local D,U=T[2];
                                        repeat
                                            local m=D%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        T[2]=U;
                                        T[3]=T[2];
                                    end;
                                else
                                    if e>=17 then
                                        if e==18 then
                                            T[Y[x+1]]=T[10]+T[6];
                                            T[6]=T[8]+T[6];
                                            local D,U=T[6];
                                            repeat
                                                local m=D%4294967296;
                                                if m~=m then
                                                    U=0;
                                                    break;
                                                end;
                                                U=m-m%1;
                                            until true;
                                            T[6]=U;
                                            U,D=T[2];
                                            repeat
                                                local m=U%4294967296;
                                                if m~=m then
                                                    D=0;
                                                    break;
                                                end;
                                                D=m-m%1;
                                            until true;
                                            T[2]=D;
                                            T[12]=T[2]+G[x+1];
                                            D,U=y[x+2],T[12];
                                            local m,s=R(D,4294967295),R(U,4294967295);
                                            local D,U,d,E=R(m,65535),p(m,16),R(s,65535),p(s,16);
                                            s=R(D*d+O(R(D*E+U*d,65535),16),4294967295);
                                            m=nil;
                                            repeat
                                                d=s%4294967296;
                                                if d~=d then
                                                    m=0;
                                                    break;
                                                end;
                                                m=d-d%1;
                                            until true;
                                            T[10]=m;
                                            T[8]=G[x+2]+T[10];
                                            T[34]=T[2]+a[x];
                                            T[32]=J[Y[x+2]];
                                            T[33]=a[x+1];
                                            x=v[x]-2+2;
                                        else
                                            T[2](a[x]);
                                            x=N[x];
                                        end;
                                    else
                                        t=T[2];
                                        x=V[x];
                                    end;
                                end;
                            else
                                if e<11 then
                                    if e==10 then
                                        W=38;
                                        T[40]=v[x];
                                        l=b;
                                        b,j,i={[5]=u,[8]=l,[6]=j,[7]=i},T[40]+0,T[39]+0;
                                        u=T[W]-j;
                                        x=V[x];
                                    else
                                        T[Y[x+2]]=F[G[x+1]];
                                        T[Y[x+1]]=T[v[x+1]](T[22]);
                                        T[7]=T[2]~=a[x+2];
                                        T[2]=y[x+2];
                                        t=T[2];
                                        T[v[x]]=a[x+1];
                                        t=T[N[x+2]];
                                        x=N[x]-2+2;
                                    end;
                                else
                                    if e<12 then
                                        W=23;
                                        T[Y[x+2]]=F[y[x]];
                                        T[2]=T[2][G[x+2]];
                                        T[3]=F[G[x+1]];
                                        T[23]=T[Y[x+1]][a[x]];
                                        T[25]=5;
                                        g(_(T[W](P(T,24,25))),1,1,W,T);
                                        T[27]=h[N[x]];
                                        B=T[27];
                                        T[27]=B;
                                        T[26]=B[y[x+2]];
                                        W,n=V[x+1],V[x+2];
                                        k=W+2;
                                        B,n,k,T[W]=2,1,24,_(T[W](P(T,W+1,k)));
                                        W=24;
                                        T[24]=T[2];
                                        T[25]=T[23];
                                        o=T[26];
                                        c=o.n;
                                        Z=B+c-1;
                                        o.n=Z;
                                        g(o,1,c,B,o);
                                        g(T,25,25,1,o);
                                        z=_(T[W](P(o,1,o.n)));
                                        g(z,1,n,W,T);
                                        x=v[x+1]-2+2;
                                    else
                                        if e~=13 then
                                            W=25;
                                            T[Y[x+3]]=a[x+2];
                                            T[41]=y[x+3];
                                            T[25]=T[Y[x+1]];
                                            B,k=Y[x+2],T[W];
                                            g(T,26,W+B,1,k);
                                            T[2]=F[G[x]];
                                            T[v[x]]=T[V[x]][y[x+1]];
                                            T[3]=#T[V[x+1]];
                                            T[3]=T[3]*N[x+1];
                                            T[v[x+2]]=T[V[x+3]](T[3]);
                                            T[39]=#T[N[x+2]];
                                            T[38]=1;
                                            x,n=N[x+3]-3+3,0;
                                        else
                                            T[Y[x+2]]=T[20];
                                            W,B=Y[x+1],T[27];
                                            T[W+1]=B;
                                            T[W]=B[G[x+3]];
                                            W,B=26,Y[x+3];
                                            z=W+B;
                                            g(_(T[W](P(T,27,W+B))),1,1,W,T);
                                            n=1;
                                            T[30]=h[v[x+3]];
                                            B=T[30];
                                            T[30]=B;
                                            T[29]=B[a[x+1]];
                                            W,T[2]=29,T[v[x+1]]-1;
                                            T[2]=T[2]%T[6];
                                            T[31]=T[2]+1;
                                            B=N[x+1];
                                            z,o=W+B,_(T[W](P(T,30,W+B)));
                                            g(o,1,n,W,T);
                                            T[v[x+2]]=T[26]+T[29];
                                            T[N[x]]=T[v[x]]%256;
                                            T[2]=F[G[x+2]];
                                            T[V[x+3]]=T[2][a[x+2]];
                                            x,k=V[x]-3+3,29;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e<4 then
                                if e>=2 then
                                    if e~=3 then
                                        local D,U,m=v[x],S(V[x],(R(S(t,(R(p(t,29),7))),536870911))),C[4];
                                        local s=S(m[D],338268471);
                                        m[D]=s;
                                        D,m=C[7],s+1;
                                        s=K(D,m);
                                        local C,d;
                                        if s<128 then
                                            C,d=s,m+1;
                                        else
                                            local E=K(D,m+1);
                                            if E<128 then
                                                C,d=(s-128)*128+E,m+2;
                                            else
                                                local L=K(D,m+2);
                                                if L<128 then
                                                    C,d=(s-128)*128+(E-128)+L*16384,m+3;
                                                else
                                                    local Q=K(D,m+3);
                                                    C,d=s-128+(E-128)*128+(L-128)*16384+Q%128*2097152+(Q-Q%128)*2097152,m+4;
                                                end;
                                            end;
                                        end;
                                        m,s=U*16843009,d+C;
                                        local E=s-C%4;
                                        for C=d,E-1,4 do
                                            H(D,C,(S(f(D,C),m)));
                                        end;
                                        for C=E,s-1,1 do
                                            A(D,C,(S(K(D,C),U)));
                                        end;
                                        v[x]=76;
                                        V[x]=131;
                                        N[x]=253;
                                        Y[x]=19;
                                    else
                                        z,W,B,n=34,32,2,Y[x+2];
                                        k=W+n-1;
                                        g(_(T[W](P(T,33,34))),1,n,W,T);
                                        W=32;
                                        local C,D,K=Y[x+1],a[x+2],T[32];
                                        local H,f=R(D,4294967295),R(K,4294967295);
                                        local A,U,m,s=R(H,65535),p(H,16),R(f,65535),p(f,16);
                                        K=R(A*m+O(R(A*s+U*m,65535),16),4294967295);
                                        D=nil;
                                        repeat
                                            local H=K%4294967296;
                                            if H~=H then
                                                D=0;
                                                break;
                                            end;
                                            D=H-H%1;
                                        until true;
                                        T[C]=D;
                                        T[34]=T[4]+G[x+2];
                                        T[32]=J[29];
                                        T[33]=a[x+1];
                                        n=v[x+2];
                                        k,o=W+n-1,_(T[W](P(T,33,34)));
                                        g(o,1,n,W,T);
                                        D,K,C=N[x+1],T[V[x]],R(5259639,4294967295);
                                        local H,f,A=R(K,4294967295),R(C,65535),p(C,16);
                                        C,K=R(H,65535),p(H,16);
                                        local H=R(f*C+O(R(f*K+A*C,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            K=H%4294967296;
                                            if K~=K then
                                                C=0;
                                                break;
                                            end;
                                            C=K-K%1;
                                        until true;
                                        T[D]=C;
                                        T[v[x+1]]=T[8]+T[4];
                                        T[4]=T[v[x]]+T[4];
                                        H,D=T[4];
                                        repeat
                                            C=H%4294967296;
                                            if C~=C then
                                                D=0;
                                                break;
                                            end;
                                            D=C-C%1;
                                        until true;
                                        T[4]=D;
                                        x=x+2;
                                    end;
                                else
                                    if e~=1 then
                                        W=h[V[x]];
                                        T[N[x]]=W[5][W[4]];
                                    else
                                        W=38;
                                        T[39]=T[1];
                                        B=Y[x+1];
                                        z=W+B;
                                        local C,D;
                                        C,D,B=T[W],W+B,2;
                                        g(_(C(P(T,39,D))),1,1,W,T);
                                        T[1]=T[38];
                                        T[7][T[3]]=T[Y[x+2]];
                                        T[v[x+1]]=T[36]%16;
                                        T[3]=T[3]+1;
                                        T[3]=T[4][T[v[x+2]]];
                                        T[N[x+2]][T[V[x+1]]]=T[3];
                                        T[V[x+2]]=J[29];
                                        T[40]=83887637;
                                        T[39]=T[N[x]];
                                        W,n=V[x],v[x];
                                        k,z,o=W+n-1,W+B,_(T[W](P(T,W+1,W+B)));
                                        g(o,1,n,W,T);
                                        T[1]=T[38];
                                        x=N[x+1]-2+2;
                                    end;
                                end;
                            else
                                if e>=6 then
                                    if e>=7 then
                                        if e~=8 then
                                            z,W,B,k=34,32,2,32;
                                            T[34]=T[Y[x+2]]+Y[x+1];
                                            T[V[x]]=J[74];
                                            T[33]=G[x];
                                            g(_(T[W](P(T,33,34))),1,1,W,T);
                                            n=1;
                                            local C=V[x+2];
                                            W=32;
                                            local D,K=a[x+1],T[32];
                                            local H,f=R(D,4294967295),R(K,4294967295);
                                            local A,U,m,s=R(H,65535),p(H,16),R(f,65535),p(f,16);
                                            K=R(A*m+O(R(A*s+U*m,65535),16),4294967295);
                                            D=nil;
                                            repeat
                                                local H=K%4294967296;
                                                if H~=H then
                                                    D=0;
                                                    break;
                                                end;
                                                D=H-H%1;
                                            until true;
                                            T[C]=D;
                                            T[34]=T[N[x+1]]+25885071;
                                            T[32]=J[88];
                                            T[N[x+2]]=y[x+2];
                                            o=_(T[W](P(T,33,34)));
                                            g(o,1,n,W,T);
                                            D,C=y[x],T[32];
                                            local H,f=R(D,4294967295),R(C,4294967295);
                                            local A,U,m,s=R(H,65535),p(H,16),R(f,65535),p(f,16);
                                            D=R(A*m+O(R(A*s+U*m,65535),16),4294967295);
                                            K=nil;
                                            repeat
                                                C=D%4294967296;
                                                if C~=C then
                                                    K=0;
                                                    break;
                                                end;
                                                K=C-C%1;
                                            until true;
                                            T[3]=K;
                                            x=v[x+1]-2+2;
                                        else
                                            x=if T[V[x]]then N[x]else v[x];
                                        end;
                                    else
                                        W=31;
                                        T[33]=G[x];
                                        T[Y[x+1]]=T[3];
                                        g(_(T[W](P(T,32,33))),1,1,W,T);
                                        n,W=1,32;
                                        T[Y[x+2]]=J[29];
                                        T[34]=G[x+2];
                                        T[33]=T[4];
                                        B=v[x+1];
                                        z,o=W+B,_(T[W](P(T,33,W+B)));
                                        g(o,1,n,W,T);
                                        T[33]=J[29];
                                        T[35]=G[x+1];
                                        T[V[x+2]]=T[6];
                                        x,k=V[x+1]-2+2,32;
                                    end;
                                else
                                    if e==5 then
                                        u,i,j,b=b[5],b[7],b[6],b[8];
                                        T[2]=h[V[x+4]];
                                        T[Y[x+2]]=#T[Y[x+3]];
                                        T[4]={};
                                        T[Y[x+5]]=y[x+4];
                                        T[Y[x+1]]=G[x+3];
                                        T[28]=a[x+1];
                                        T[29]=a[x+6];
                                        T[Y[x+6]]=y[x+6];
                                        T[Y[x+4]]=y[x+2];
                                        T[32]=y[x+5];
                                        T[N[x+5]]=G[x+2];
                                        T[34]=y[x+1];
                                        T[N[x]]=a[x];
                                        T[N[x+1]]=a[x+2];
                                        T[37]=a[x+5];
                                        T[38]=G[x+4];
                                        T[39]=y[x+3];
                                        x=v[x]-6+6;
                                    else
                                        W=32;
                                        T[2]=h[V[x]];
                                        T[Y[x+1]]=#T[2];
                                        T[N[x]]=1;
                                        T[34]=1;
                                        T[24]=305419896;
                                        l=b;
                                        b,j,i={[5]=u,[8]=l,[6]=j,[7]=i},T[34]+0,T[33]+0;
                                        u=T[W]-j;
                                        x=v[x]-1+1;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if e>=29 then
                            if e<34 then
                                if e>=31 then
                                    if e>=32 then
                                        if e==33 then
                                            B,n=2,1;
                                            T[Y[x+1]]=J[29];
                                            T[N[x+1]]=365735477;
                                            T[33]=T[1];
                                            W=V[x+1];
                                            k,z,o=W+n-1,W+B,_(T[W](P(T,W+1,W+B)));
                                            g(o,1,n,W,T);
                                            T[1]=T[32];
                                            T[6]=T[2];
                                            local C,D,K=v[x+1],T[6];
                                            repeat
                                                local H=D%4294967296;
                                                if H~=H then
                                                    K=0;
                                                    break;
                                                end;
                                                K=H-H%1;
                                            until true;
                                            T[C]=K;
                                            T[V[x]]=G[x];
                                            t=T[10];
                                            x=x+1;
                                        else
                                            k,W=25,23;
                                            T[Y[x+1]]=F[y[x]];
                                            T[23]=T[2][G[x]];
                                            T[25]=7;
                                            o=_(T[W](P(T,24,25)));
                                            g(o,1,1,W,T);
                                            W=23;
                                            T[2]=T[23];
                                            T[8]=F[a[x]];
                                            T[23]=T[8][a[x+1]];
                                            T[25]=y[x+1];
                                            T[W]=_(T[W](P(T,24,k)));
                                            T[24]=T[Y[x+2]];
                                            T[25]=T[2];
                                            T[26]=T[23];
                                            x,B,n,z=V[x+2]-2+2,2,1,25;
                                        end;
                                    else
                                        W=32;
                                        T[34]=426669095;
                                        T[33]=T[1];
                                        n=Y[x+1];
                                        k,o=W+n-1,_(T[W](P(T,33,34)));
                                        g(o,1,n,W,T);
                                        T[1]=T[Y[x+2]];
                                        T[2]=T[N[x+2]]+T[2];
                                        T[2]=T[2]/a[x+2];
                                        T[2]=v[x+1]+T[2];
                                        T[4]=T[v[x+2]]-N[x];
                                        T[4]=2^T[4];
                                        T[2]=T[2]*T[v[x]];
                                        x,B,z=V[x+1]-2+2,2,34;
                                    end;
                                else
                                    if e~=30 then
                                        n,B=1,2;
                                        T[3]=Y[x+1]*T[3];
                                        T[3]=1-T[V[x+1]];
                                        T[23]=T[3]*T[2];
                                        W=v[x];
                                        k,z=W+n-1,W+B;
                                        local C,D,K;
                                        C,D,K,B=T[W],W+1,W+B,2;
                                        g(_(C(P(T,D,K))),1,n,W,T);
                                        n=1;
                                        W,T[7]=32,not T[21];
                                        T[32]=J[29];
                                        T[34]=111790602;
                                        T[33]=T[1];
                                        o=_(T[W](P(T,33,34)));
                                        g(o,1,n,W,T);
                                        T[1]=T[32];
                                        T[V[x]]=G[x+1];
                                        x,k,z=v[x+1]-1+1,32,34;
                                    else
                                        T[2]=F[a[x+1]];
                                        T[2]=T[2][a[x]];
                                        return T[Y[x+1]](T[N[x+1]]);
                                    end;
                                end;
                            else
                                if e<36 then
                                    if e==35 then
                                        k,W,z,B=32,32,34,2;
                                        g(_(T[W](P(T,33,34))),1,1,W,T);
                                        W,n=32,1;
                                        local C,D=y[x+2],T[32];
                                        local F,K=R(C,4294967295),R(D,4294967295);
                                        local H,f,A,U=R(F,65535),p(F,16),R(K,65535),p(K,16);
                                        D=R(H*A+O(R(H*U+f*A,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            local F=D%4294967296;
                                            if F~=F then
                                                C=0;
                                                break;
                                            end;
                                            C=F-F%1;
                                        until true;
                                        T[10]=C;
                                        T[34]=T[Y[x+2]]+G[x];
                                        T[Y[x+1]]=J[88];
                                        T[33]=G[x+1];
                                        o=_(T[W](P(T,33,34)));
                                        g(o,1,n,W,T);
                                        C,D=a[x+1],T[32];
                                        local F,K=R(C,4294967295),R(D,4294967295);
                                        local H,f,A,U=R(F,65535),p(F,16),R(K,65535),p(K,16);
                                        D=R(H*A+O(R(H*U+f*A,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            local F=D%4294967296;
                                            if F~=F then
                                                C=0;
                                                break;
                                            end;
                                            C=F-F%1;
                                        until true;
                                        T[2]=C;
                                        T[2]=T[10]+T[v[x]];
                                        T[2]=T[v[x+1]]+T[2];
                                        local C,F,K=V[x],T[2];
                                        repeat
                                            D=F%4294967296;
                                            if D~=D then
                                                K=0;
                                                break;
                                            end;
                                            K=D-D%1;
                                        until true;
                                        T[C]=K;
                                        T[6]=T[6]*67108864;
                                        T[32]=J[29];
                                        x=V[x+2]-2+2;
                                    else
                                        u,i,j,b=b[5],b[7],b[6],b[8];
                                        x=V[x];
                                    end;
                                else
                                    if e<37 then
                                        W=h[V[x]];
                                        T[2]=W[5][W[4]];
                                        T[3]=y[x+1];
                                        t=T[3];
                                        T[Y[x+1]](G[x+1]);
                                        x=V[x+1]-1+1;
                                    else
                                        if e==38 then
                                            W,B,n=24,2,Y[x+2];
                                            k,o=W+n-1,T[26];
                                            c=o.n;
                                            Z=B+c-1;
                                            o.n=Z;
                                            g(o,1,c,B,o);
                                            g(T,25,25,1,o);
                                            c=_(T[W](P(o,1,o.n)));
                                            g(c,1,n,W,T);
                                            n,W=1,h[N[x]];
                                            W,T[36]=36,W[5][W[4]];
                                            T[39]=T[24]%256;
                                            T[Y[x+1]]=530808732;
                                            T[40]=270847616;
                                            o=_(T[W](P(T,37,40)));
                                            g(o,1,n,W,T);
                                            T[2]=T[28]*N[x+1];
                                            T[v[x+2]]=T[V[x+2]]-V[x];
                                            T[8]=T[36]//N[x+2];
                                            T[8]=T[8]+1;
                                            T[V[x+1]]=T[4][T[8]];
                                            T[38]=J[29];
                                            T[v[x+1]]=83887637;
                                            x,B,k,z=v[x]-2+2,4,36,40;
                                        else
                                            n,B,k,z,W=1,2,32,34,32;
                                            local C,Z=T[Y[x+1]];
                                            repeat
                                                local D=C%4294967296;
                                                if D~=D then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=D-D%1;
                                            until true;
                                            T[3]=Z;
                                            T[V[x+1]]=T[3]+25885071;
                                            local D,h,F=N[x+1],y[x],T[8];
                                            Z,C=R(h,4294967295),R(F,4294967295);
                                            local h,F,K,H=R(Z,65535),p(Z,16),R(C,65535),p(C,16);
                                            Z=R(h*K+O(R(h*H+F*K,65535),16),4294967295);
                                            H=nil;
                                            repeat
                                                h=Z%4294967296;
                                                if h~=h then
                                                    H=0;
                                                    break;
                                                end;
                                                H=h-h%1;
                                            until true;
                                            T[D]=H;
                                            T[N[x]]=y[x+1]+T[6];
                                            T[32]=J[29];
                                            T[34]=168497176;
                                            T[33]=T[1];
                                            o=_(T[W](P(T,33,34)));
                                            g(o,1,n,W,T);
                                            T[1]=T[32];
                                            x=x+1;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if e<24 then
                                if e<21 then
                                    if e==20 then
                                        z,B,W=34,2,32;
                                        T[12]=T[6]+47681720;
                                        local C,Z=G[x+2],T[12];
                                        local D,h=R(C,4294967295),R(Z,4294967295);
                                        local F,K,H,f=R(D,65535),p(D,16),R(h,65535),p(h,16);
                                        C=R(F*H+O(R(F*f+K*H,65535),16),4294967295);
                                        Z=nil;
                                        repeat
                                            local D=C%4294967296;
                                            if D~=D then
                                                Z=0;
                                                break;
                                            end;
                                            Z=D-D%1;
                                        until true;
                                        T[10]=Z;
                                        T[8]=a[x+3]+T[10];
                                        T[34]=T[6]+47681720;
                                        T[32]=J[74];
                                        T[Y[x+3]]=y[x+1];
                                        n=Y[x+1];
                                        k=W+n-1;
                                        g(_(T[W](P(T,33,34))),1,n,W,T);
                                        W=32;
                                        C,Z=y[x+3],x+2;
                                        local D,h=T[Y[Z]],R(C,4294967295);
                                        local F,K,H=R(D,4294967295),R(h,65535),p(h,16);
                                        Z,C=R(F,65535),p(F,16);
                                        D=R(K*Z+O(R(K*C+H*Z,65535),16),4294967295);
                                        Z=nil;
                                        repeat
                                            C=D%4294967296;
                                            if C~=C then
                                                Z=0;
                                                break;
                                            end;
                                            Z=C-C%1;
                                        until true;
                                        T[10]=Z;
                                        T[34]=T[V[x+1]]+47681720;
                                        T[6]=y[x+2];
                                        t=T[6];
                                        T[32]=J[29];
                                        T[33]=a[x+2];
                                        n=N[x];
                                        k,o=W+n-1,_(T[W](P(T,33,34)));
                                        g(o,1,n,W,T);
                                        C,Z=G[x+3],T[32];
                                        local h,F=R(C,4294967295),R(Z,4294967295);
                                        local K,H,f,A=R(h,65535),p(h,16),R(F,65535),p(F,16);
                                        D=R(K*f+O(R(K*A+H*f,65535),16),4294967295);
                                        Z=nil;
                                        repeat
                                            C=D%4294967296;
                                            if C~=C then
                                                Z=0;
                                                break;
                                            end;
                                            Z=C-C%1;
                                        until true;
                                        T[6]=Z;
                                        x=N[x+1]-3+3;
                                    else
                                    end;
                                else
                                    if e<22 then
                                        B,W=v[x],N[x]+1;
                                        for C=1,V[x],1 do
                                            B=R(S(B,(O(B,13))),536870911);
                                            B=S(B,(p(B,13)));
                                            B=R(S(B,(O(B,14))),536870911);
                                            v[W]=S(v[W],(R(p(B,0),127)));
                                            V[W]=S(V[W],(R(p(B,7),127)));
                                            N[W]=S(N[W],(R(p(B,14),127)));
                                            Y[W]=S(Y[W],(R(p(B,21),127)));
                                            W=W+1;
                                        end;
                                        Y[x]=19;
                                    else
                                        if e==23 then
                                            u,i,j=b[5],b[7],b[6];
                                            b=b[8];
                                        else
                                            W=38;
                                            T[38]=1;
                                            T[Y[x+1]]=v[x];
                                            T[v[x+1]]=N[x+1];
                                            l=b;
                                            b,j,i={[5]=u,[8]=l,[6]=j,[7]=i},T[40]+0,T[39]+0;
                                            u=T[W]-j;
                                            x=V[x+1]-1+1;
                                        end;
                                    end;
                                end;
                            else
                                if e>=26 then
                                    if e<27 then
                                        T[3]=T[6]+T[3];
                                        T[Y[x+1]]=T[Y[x+2]]+T[3];
                                        local C,l=T[3];
                                        repeat
                                            local Z=C%4294967296;
                                            if Z~=Z then
                                                l=0;
                                                break;
                                            end;
                                            l=Z-Z%1;
                                        until true;
                                        T[3]=l;
                                        T[4]=T[2];
                                        C,l=T[4];
                                        repeat
                                            local Z=C%4294967296;
                                            if Z~=Z then
                                                l=0;
                                                break;
                                            end;
                                            l=Z-Z%1;
                                        until true;
                                        T[4]=l;
                                        T[10]=T[4]+a[x+2];
                                        l,C=T[10],R(5259638,4294967295);
                                        local Z,D,b=R(l,4294967295),R(C,65535),p(C,16);
                                        C,l=R(Z,65535),p(Z,16);
                                        Z=R(D*C+O(R(D*l+b*C,65535),16),4294967295);
                                        b=nil;
                                        repeat
                                            D=Z%4294967296;
                                            if D~=D then
                                                b=0;
                                                break;
                                            end;
                                            b=D-D%1;
                                        until true;
                                        T[8]=b;
                                        T[N[x]]=y[x+2]+T[N[x+2]];
                                        T[34]=T[4]+a[x+1];
                                        T[N[x+1]]=J[74];
                                        T[v[x]]=y[x+1];
                                        x=V[x]-2+2;
                                    else
                                        if e==28 then
                                            u+=j;
                                            W=if j<=0 then u>=i else u<=i;
                                            if W then
                                                T[V[x]]=u;
                                                x=N[x];
                                            else
                                            end;
                                        else
                                            W=31;
                                            T[Y[x+3]]=J[29];
                                            T[Y[x+1]]=G[x+3];
                                            g(_(T[W](P(T,32,33))),1,1,W,T);
                                            W=32;
                                            T[32]=J[29];
                                            T[34]=a[x+1];
                                            T[33]=T[2];
                                            B,n=Y[x+2],V[x+2];
                                            k,z,o=W+n-1,W+B,_(T[W](P(T,33,W+B)));
                                            g(o,1,n,W,T);
                                            T[N[x+1]]=T[N[x]]+T[32];
                                            T[v[x+1]]=V[x]+T[N[x+2]];
                                            T[31]=J[29];
                                            x=V[x+3]-3+3;
                                        end;
                                    end;
                                else
                                    if e~=25 then
                                        x=v[x];
                                    else
                                        W,B,n,k=V[x],S(t,R(p(t,14),262143),(R(p(t,28),15))),N[x],v[x];
                                        z=W<16384 and 7 or(W<2097152 and 14 or 21);
                                        o,c=p(W,z),R(W,O(1,z)-1);
                                        N[x]=S(n,27,(R(p(B,14),127)));
                                        v[x]=S(k,5,(R(B,127)));
                                        Y[x]=S(o,82,(R(p(B,21),127)));
                                        V[x]=S(c,46,(R(p(B,7),127)));
                                        x=x-1;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    x=x+1;
                end;
            end;
        end;
    end;
end,_={},[11]=(0),o8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if C<=14 then
        if C<=13 then
            local Z,D=V-1,1+0;
            return 7,{v-D,Z+0,nil,G,D},Y,a;
        else
            return 31,G,Y,a;
        end;elseif C<=15 then
        local v=J[95](e,2+Y);
        return v<128 and 12 or 29,G,Y,v;elseif C<=16 then
        local C,v=J[95](e,Y),1+Y;
        J[59](N,y+V,C,l);
        return 2,G,Y,a;
    else
        return 16,G,Y+1,a;
    end;
end,M=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if C<=74 then
        if C<=73 then
            V[0]=Y;
            J[110](V,e);
            return 214,N,J[Z](J,nil,V),y,G,a;
        else
            local V=J[95](Z,v);
            return not(V<128)and 37 or 122,Y,N,y,G,V;
        end;elseif C<=75 then
        local C=J[95](Z,2+v);
        return not(128>C)and 248 or 107,Y,N,y,C,a;
    else
        local J,C,v=l[3],l[1],l[5];
        local V,e=J+C,C<=0;
        J,C=V>=v,V<=v;
        v=e and J or not e and C;
        l[3]=V;
        if v then
            return 68,Y,N,V,G,a;
        else
            return 222,Y,N,y,G,a;
        end;
    end;
end,F=function(J,C,v,y,N,V,a,e,Y)
    if a<=113 then
        local a=J[95](v,N+2);
        return not(a<128)and 180 or 83,Y,a,e;
    else
        local N=J[95](v,Y+3);
        local J,v,a,G,l=e-128,(y-128)*128,(V-128)*16384,N%128*2097152,N%128;
        local y=(N-l)*2097152;
        N=a+G+(J+(y+v));
        return 231,4+Y,C,N;
    end;
end,x=function(J,C,v,y,N,V,a,e,Y,G)
    if V<=131 then
        if V<=130 then
            local l=J[95](N,1+Y);
            return l<128 and 190 or 105,v,Y,C,l,e;
        else
            return 33,Y+128*(v-128),2+y,C,a,e;
        end;elseif V<=132 then
        local y=J[95](N,Y+1);
        return not(y<128)and 125 or 110,v,Y,C,a,y;
    else
        local y=J[95](N,3+Y);
        local J,N,V,l,Z=C-128,(G-128)*128,16384*(a-128),2097152*(y%128),y%128;
        local C=(y-Z)*2097152;
        Z=N+V+(C+l)+J;
        return 46,v,Y+4,Z,a,e;
    end;
end,O8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if V<=179 then
        if V<=178 then
            local Z=J[95](v,1+l);
            return not not(128<=Z)and 50 or 57,e,l,y,C,Z;
        else
            local Z=(y-128)*128+N;
            return 153,e,l+2,Z,C,Y;
        end;elseif V<=180 then
        local N=J[95](v,a+3);
        local V,Z,D,o,i=e-128,(l-128)*128,(G-128)*16384,2097152*(N%128),(N-N%128)*2097152;
        return 251,o+Z+(V+D)+i,a+4,y,C,Y;
    else
        local C=J[95](v,l);
        return 128>C and 240 or 178,e,l,y,C,Y;
    end;
end,u6=function(J,C,v)
    local y,N,V,a,e,Y,G,l,Z,D,o,i,j,t,W,b,u,k,n,T,c,z,B=J:d();
    local h,F,x,R,p,O,S,g,_,P,K,H,f,A,U,m,s,d,E,L,Q,q,w,I=N,V,v,C,a,e,Y,G,l,Z,D,o,i,j,t,W,b,u,k,n,T,c,z,B;
    while y do
        if h<=129 then
            if h<=64 then
                if h<=31 then
                    if h<=15 then
                        if h<=7 then
                            if h<=3 then
                                h,K,H,U,Q=J:w(K,x,H,Q,U,h,O);
                            else
                                h,p,O,A,q=J:e(A,I,w,q,x,p,O,h,S);
                            end;elseif h<=11 then
                            h,F,O,S,K,U=J:A(H,x,O,S,h,F,K,s,U,g,f);
                        else
                            h,O,S,K,f,A=J:V(S,O,x,A,H,f,F,h,K);
                        end;elseif h<=23 then
                        if h<=19 then
                            h,O,S,m,s,E=J:N(S,s,h,L,O,m,g,x,E);
                        else
                            h,p,g,d=J:z(R,f,_,S,s,A,F,g,P,H,O,x,h,d,K,m,p,U);
                        end;elseif h<=27 then
                        h,O,g,L=J:j(P,L,O,S,x,g,h);
                    else
                        h,p,O,_,E=J:Q(O,p,S,h,E,x,_);
                    end;elseif h<=47 then
                    if h<=39 then
                        if h<=35 then
                            h,F,O,S,P=J:q(P,x,S,O,h,F);
                        else
                            h,O,P,H,f,L=J:p(O,A,H,P,L,f,x,h);
                        end;elseif h<=43 then
                        h,O,S,U,d,E=J:J(P,S,x,d,U,E,L,g,O,h);
                    else
                        h,F,O,g,K,A=J:s(O,F,K,x,m,P,A,h,U,g);
                    end;elseif h<=55 then
                    if h<=51 then
                        h,O,H,Q,I=J:U(Q,h,O,I,H,x,f,A);
                    else
                        h,p,O,g,A=J:R(x,U,g,R,m,O,K,_,S,h,H,p,d,A,P,L,f,E,s);
                    end;elseif h<=59 then
                    h,F,O,g,P,U,q=J:Y(x,w,d,P,U,F,h,g,q,s,O,_);elseif h<=61 then
                    h,O,U,d=J:P(h,E,s,d,U,m,O);
                else
                    h,p,O,E=J:L(S,E,x,h,O,p,s,L,Q,g);
                end;elseif h<=96 then
                if h<=80 then
                    if h<=72 then
                        if h<=68 then
                            h,F,O,g,H,U,L=J:l(s,U,L,g,h,O,Q,H,x,q,F);
                        else
                            h,x,O,P,L,Q=J:y(h,_,P,O,L,Q,x);
                        end;elseif h<=76 then
                        h,p,g,K,f,E=J:M(h,O,K,g,S,E,R,p,f,F,x);
                    else
                        h,F,O,U=J:E(h,s,x,d,U,O,F,E);
                    end;elseif h<=88 then
                    if h<=84 then
                        h,F,p,O,P,H,f,A=J:t(A,S,p,h,f,H,g,P,x,O,F);
                    else
                        h,F,p,O,L=J:m(F,Q,S,L,x,p,O,h);
                    end;elseif h<=92 then
                    if h<=90 then
                        h,O,g=J:o(g,P,x,O,h,_);
                    else
                        h,O,g,H=J:c(h,f,F,H,A,x,g,O);
                    end;
                else
                    h,O,U,s=J:i(h,O,m,U,x,s);
                end;elseif h<=112 then
                if h<=104 then
                    if h<=100 then
                        h,K,m,d=J:Z(A,x,F,H,m,d,K,O,h,U);
                    else
                        h,O,s,d,L=J:S(d,s,x,L,E,S,h,O);
                    end;elseif h<=108 then
                    h,O,K,f,U,s=J:v(h,s,O,U,f,H,K,x);
                else
                    h,F,O,S,g,U,s=J:r(d,F,E,S,s,O,U,h,g,x);
                end;elseif h<=120 then
                if h<=116 then
                    if h<=114 then
                        h,O,g,H=J:F(g,x,f,S,A,h,H,O);
                    else
                        h,O,A,s=J:X(A,s,U,O,x,m,F,h);
                    end;
                else
                    h,O,f,A,U,L=J:I(x,f,O,q,L,h,A,Q,U);
                end;elseif h<=124 then
                h,O,_,H=J:T(_,O,H,x,h,S,K,P);
            else
                h,O,s,d=J:h(O,m,h,x,s,S,U,d);
            end;elseif h<=194 then
            if h<=161 then
                if h<=145 then
                    if h<=137 then
                        if h<=133 then
                            h,p,O,P,H,s=J:x(P,p,S,x,h,H,s,O,K);
                        else
                            h,x,O,S,g,U=J:a(S,U,x,m,h,g,O,_);
                        end;elseif h<=141 then
                        h,x,R,p,O,g,_,H=J:B(h,g,x,S,H,O,_,P,p,R,K);
                    else
                        h,F,O,A,U,d=J:W(d,U,s,F,A,h,x,O);
                    end;elseif h<=153 then
                    if h<=149 then
                        h,F,O,g,H,E,L=J:n(_,h,x,P,H,F,E,L,g,O);
                    else
                        h,p,O,f,A=J:D(p,A,h,x,O,P,U,S,f);
                    end;elseif h<=157 then
                    h,O,S=J:C(h,S,U,O,P,d,g,m);
                else
                    h,x,_,U,q=J:H(h,O,_,q,U,x);
                end;elseif h<=177 then
                if h<=169 then
                    if h<=165 then
                        h,F,O,H,U,s,d,E=J:b(E,h,s,F,H,x,U,d,O);
                    else
                        h,O,H,E,q=J:u8(H,E,w,I,f,O,q,h,F,x);
                    end;elseif h<=173 then
                    h,O,_,A,s=J:K8(P,U,K,A,d,O,s,m,_,h,E);
                else
                    h,F,O,U,m,s=J:G8(U,S,s,O,d,K,F,P,h,x,m);
                end;elseif h<=185 then
                if h<=181 then
                    h,p,O,f,q,w=J:O8(q,x,f,A,h,S,p,w,g,O);
                else
                    h,p,O,P,K,U=J:g8(U,P,S,p,g,O,x,K,h);
                end;elseif h<=189 then
                h,O,U,m,d=J:f8(x,O,s,m,d,U,h);
            else
                h,x,O,S,_,K=J:k8(O,h,P,H,_,S,g,K,x);
            end;elseif h<=226 then
            if h<=210 then
                if h<=202 then
                    if h<=198 then
                        h,F,p,O,U,s,E=J:_8(g,Q,O,L,x,p,E,h,F,s,S,U);
                    else
                        h,O,P,A,U=J:d8(K,O,m,h,U,P,s,H,x,A);
                    end;elseif h<=206 then
                    h,F,O,P,U,s=J:w8(d,s,h,F,P,O,x,U);
                else
                    h,O,g,P,K,E=J:e8(h,g,P,x,S,Q,K,H,L,E,O,f);
                end;elseif h<=218 then
                if h<=214 then
                    B,N,G,t=J:A8(m,O,x,d,U,h,S);
                    if B==1 then
                        h,O,S=N,G,t;elseif B==2 then
                        return g,p,O;
                    end;
                else
                    h,F,O,K,H,s=J:V8(h,F,O,f,H,x,K,s);
                end;elseif h<=222 then
                h,F,O,S,P=J:N8(F,S,x,h,O,g,P);
            else
                h,F,O,K,U,m,d=J:z8(H,d,x,h,O,F,m,U,K);
            end;elseif h<=242 then
            if h<=234 then
                if h<=230 then
                    h,O,P,H,A,E=J:j8(L,O,x,P,h,E,A,f,H);
                else
                    h,O,K,Q=J:Q8(x,g,F,O,h,K,Q,H);
                end;elseif h<=238 then
                h,O,S,f,U=J:q8(U,g,Q,q,E,O,x,S,f,h);
            else
                h,O,g,f,d=J:p8(d,f,x,F,U,g,S,A,O,h);
            end;elseif h<=250 then
            if h<=246 then
                h,O,g,H,E=J:J8(h,g,H,Q,E,K,x,L,O,P,f);
            else
                h,p,O,K,H=J:s8(h,f,A,x,S,O,K,p,H);
            end;elseif h<=254 then
            h,F,p,O,S=J:U8(O,x,g,S,P,F,p,h);
        else
            h,O,K,f,U=J:R8(H,h,K,O,x,U,f);
        end;
    end;
end,[112]=table.insert,[25]=table.move,[24]=string.match,[59]=buffer.fill,m8=function(J,C,v,y,N,V,a,e,Y,G)
    if V<=10 then
        if V<=9 then
            local l=J[95](Y,2+N);
            return not(128>l)and 5 or 3,N,a,e,G,l;
        else
            local Y=G+(e-128)*128;
            return 18,N,a+2,Y,G,C;
        end;elseif V<=11 then
        return 31,J[49](v),a,e,G,C;
    else
        local J,v=(G-128)*128,C-128;
        local V=y*16384+J+v;
        return 16,3+N,a,e,V,C;
    end;
end,[5]=buffer.create,[91]=function(J,C,v,y,N,V,a,a,a,e,Y,Y,G,l,Z,Z,Z)
    local Z,D,o,i,j,t,W,b,u,k,n,T,c=J[34],J[10],J[88],J[12],J[33],J[62],J[29],J[95],J[101],J[82],J[92],J[25],J[76];
    return function(z,B,B)
        local B,h,F,x,R,p,O,S,g,_,P,K,H=Z,D,o,i,j,t,W,b,u,k,n,T,c;
        return function(...)
            local Z,D,o,i,j,t,W,b,u,k=B(l),h(),a;
            local a,l,n,T,c,B=3153794876;
            while true do
                local h,f=V[o];
                if h<30 then
                    if h>=15 then
                        if h<22 then
                            if h<18 then
                                if h>=16 then
                                    if h~=17 then
                                        Z[4]=Z[4]+Z[V[o+2]];
                                        Z[12]=Y[o+1]+Z[4];
                                        Z[4]=J[29];
                                        Z[6]=G[o+2];
                                        Z[V[o+1]]=Z[9];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=5;
                                        Z[v[o+1]]=J[29];
                                        Z[7]=y[o+2];
                                        Z[6]=Z[10];
                                        j,t,W=Z[i],Z[6],Z[7];
                                        Z[i]=j(t,W);
                                        Z[e[o]]=J[N[o+2]];
                                        Z[8]=G[o+1];
                                        o=v[o]-2+2;
                                    else
                                        i=4;
                                        Z[4]=Z[12]+Z[V[o+2]];
                                        Z[V[o+1]]=Z[11]+Z[v[o+1]];
                                        local A,U=Z[4];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[10]=U;
                                        A,U=Z[7];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[7]=U;
                                        Z[6]=Z[e[o+2]]+Y[o+1];
                                        local m,s,d=v[o+2],v[o],Z[6];
                                        A,U=F(s,4294967295),F(d,4294967295);
                                        local s,E,L,Q=F(A,65535),x(A,16),F(U,65535),x(U,16);
                                        d=F(s*L+R(F(s*Q+E*L,65535),16),4294967295);
                                        s=nil;
                                        repeat
                                            E=d%4294967296;
                                            if E~=E then
                                                s=0;
                                                break;
                                            end;
                                            s=E-E%1;
                                        until true;
                                        Z[m]=s;
                                        Z[11]=G[o+1]+Z[5];
                                        Z[4]=J[N[o]];
                                        Z[6]=110729748;
                                        Z[5]=Z[e[o]];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=N[o+2]-2+2;
                                    end;
                                else
                                    i=4;
                                    local A,U=Z[4],F(478417688,4294967295);
                                    local m,s,d=F(A,4294967295),F(U,65535),x(U,16);
                                    local U,E=F(m,65535),x(m,16);
                                    A=F(s*U+R(F(s*E+d*U,65535),16),4294967295);
                                    local U;
                                    repeat
                                        local m=A%4294967296;
                                        if m~=m then
                                            U=0;
                                            break;
                                        end;
                                        U=m-m%1;
                                    until true;
                                    Z[10]=U;
                                    Z[4]=J[88];
                                    Z[6]=V[o+1];
                                    Z[5]=Z[N[o+1]];
                                    j,t,W=Z[i],Z[5],Z[6];
                                    Z[i]=j(t,W);
                                    U,A=Z[v[o]],F(478417686,4294967295);
                                    local m,s,d=F(U,4294967295),F(A,65535),x(A,16);
                                    A,U=F(m,65535),x(m,16);
                                    local m=F(s*A+R(F(s*U+d*A,65535),16),4294967295);
                                    U=nil;
                                    repeat
                                        A=m%4294967296;
                                        if A~=A then
                                            U=0;
                                            break;
                                        end;
                                        U=A-A%1;
                                    until true;
                                    Z[4]=U;
                                    Z[4]=Z[10]+Z[4];
                                    Z[4]=Z[9]+Z[4];
                                    U,A,m=e[o],Z[e[o+1]];
                                    repeat
                                        local s=A%4294967296;
                                        if s~=s then
                                            m=0;
                                            break;
                                        end;
                                        m=s-s%1;
                                    until true;
                                    Z[U]=m;
                                    o=N[o]-1+1;
                                end;
                            else
                                if h<20 then
                                    if h==19 then
                                        i=z[v[o]];
                                        Z[4]=i[5][i[4]];
                                        Z[4]=Z[N[o]]<5937;
                                    else
                                        Z[N[o]]=z[v[o]][G[o]];
                                    end;
                                else
                                    if h~=21 then
                                        Z[V[o+1]]=D[G[o+1]];
                                        Z[4]=Z[4](Z[23]);
                                        Z[v[o]]=Z[4]~=G[o];
                                        o=v[o+1]-1+1;
                                    else
                                        Z[V[o+2]]=2^Z[V[o+1]];
                                        Z[4]=Z[N[o+1]]*Z[N[o]];
                                        Z[6]=N[o+2]*Z[8];
                                        Z[v[o]]=1-Z[v[o+2]];
                                        Z[6]=Z[5]*Z[v[o+1]];
                                        Z[4]=Z[12];
                                        Z[5]=Z[23];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=4;
                                        Z[13]=not Z[4];
                                        Z[4]=J[e[o]];
                                        Z[6]=147448846;
                                        Z[5]=Z[2];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=o+2;
                                    end;
                                end;
                            end;
                        else
                            if h>=26 then
                                if h>=28 then
                                    if h~=29 then
                                     else
                                        b+=u;
                                        i=if u<=0 then b>=k else b<=k;
                                        if i then
                                            Z[v[o]]=b;
                                            o=e[o];
                                        else
                                        end;
                                    end;
                                else
                                    if h==27 then
                                        Z[5]=Y[o];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=4;
                                        local A,U=G[o+2],Z[4];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        A=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[10]=U;
                                        Z[V[o+2]]=Z[8]+V[o+1];
                                        Z[4]=J[88];
                                        Z[5]=G[o+1];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        U,A=Y[o+2],Z[4];
                                        local m,s=F(U,4294967295),F(A,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        U=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        A=nil;
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[4]=A;
                                        Z[4]=Z[10]+Z[4];
                                        Z[v[o+1]]=Z[9]+Z[4];
                                        A,U=Z[N[o+1]];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[8]=U;
                                        Z[4]=Z[7];
                                        U,A=Z[4];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[9]=A;
                                        Z[6]=Z[9]+y[o];
                                        o=o+2;
                                    else
                                        Z[6]=D[G[o]];
                                        Z[21]=Z[N[o]][y[o]];
                                    end;
                                end;
                            else
                                if h<24 then
                                    if h==23 then
                                        Z[22]=Y[o];
                                        Z[23]=Z[e[o]];
                                        Z[24]=Z[5];
                                        return Z[21](p(Z,22,24));
                                    else
                                        a=Z[4];
                                        i,Z[4]=4,J[29];
                                        Z[5]=y[o];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        local A,U=G[o],Z[4];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        U=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        A=nil;
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[4]=A;
                                        Z[V[o+2]]=Z[11]+Z[V[o+1]];
                                        Z[4]=Z[10]+Z[N[o+2]];
                                        U,A=Z[4];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[9]=A;
                                        Z[4]=Z[7];
                                        U,A=Z[4];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[10]=A;
                                        Z[6]=Z[10]+Y[o];
                                        A,U=y[o+2],Z[6];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        A=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[5]=U;
                                        Z[11]=455679560+Z[5];
                                        Z[6]=Z[10]+G[o+2];
                                        Z[e[o+1]]=J[74];
                                        o=o+2;
                                    end;
                                else
                                    if h==25 then
                                        i=4;
                                        Z[V[o+1]]=Z[N[o+1]];
                                        Z[6]=Z[N[o]]+G[o+1];
                                        Z[4]=317526586;
                                        a=Z[v[o]];
                                        Z[4]=J[74];
                                        Z[5]=465444655;
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=v[o+1]-1+1;
                                    else
                                        Z[V[o+2]]=D[G[o]];
                                        Z[V[o+1]]=J[98];
                                        Z[V[o+3]]=J[89];
                                        Z[7]=J[100];
                                        Z[10]=J[N[o]];
                                        Z[11]=J[54];
                                        local A,U=Z[4];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[5]=U;
                                        A,U=Z[v[o+2]];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[8]=U;
                                        A,U=Z[7];
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[9]=U;
                                        U,A=Z[e[o+1]];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[10]=A;
                                        U,A=Z[N[o+1]];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[11]=A;
                                        Z[4]=J[N[o+3]];
                                        Z[6]=G[o+3];
                                        i=e[o+2];
                                        j,t,W=Z[i],Z[i+1],Z[i+2];
                                        Z[i]=j(t,W);
                                        Z[5]=J[N[o+2]];
                                        o=v[o+3]-3+3;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if h<7 then
                            if h<3 then
                                if h>=1 then
                                    if h~=2 then
                                        b,k,u,l=l[5],l[7],l[6],l[8];
                                        o=v[o];
                                    else
                                        i=22;
                                        Z[22]=1;
                                        Z[N[o]]=133;
                                        Z[24]=1;
                                        f=l;
                                        l,u,k={[8]=f,[5]=b,[7]=k,[6]=u},Z[24]+0,Z[23]+0;
                                        b=Z[i]-u;
                                        o=v[o];
                                    end;
                                else
                                    local A,U,m=N[o],v[o],C[4];
                                    local s=O(m[A],338268471);
                                    m[A]=s;
                                    m,A=C[7],s+1;
                                    s=S(m,A);
                                    local d,E;
                                    if s<128 then
                                        d,E=s,A+1;
                                    else
                                        local L=S(m,A+1);
                                        if L<128 then
                                            d,E=(s-128)*128+L,A+2;
                                        else
                                            local Q=S(m,A+2);
                                            if Q<128 then
                                                d,E=(s-128)*128+(L-128)+Q*16384,A+3;
                                            else
                                                local q=S(m,A+3);
                                                d,E=s-128+(L-128)*128+(Q-128)*16384+q%128*2097152+(q-q%128)*2097152,A+4;
                                            end;
                                        end;
                                    end;
                                    s,A=U*16843009,E+d;
                                    local L=A-d%4;
                                    for d=E,L-1,4 do
                                        g(m,d,(O(_(m,d),s)));
                                    end;
                                    for s=L,A-1,1 do
                                        P(m,s,(O(S(m,s),U)));
                                    end;
                                    N[o]=203;
                                    v[o]=221;
                                    e[o]=129;
                                    V[o]=28;
                                end;
                            else
                                if h>=5 then
                                    if h==6 then
                                        Z[6]=D[G[o+2]];
                                        Z[6]=Z[6][G[o+1]];
                                        Z[6]=Z[V[o+2]]();
                                        Z[V[o+1]]=z[N[o+1]];
                                        Z[6]=Z[v[o+1]]-Z[8];
                                        Z[N[o+2]]=Z[v[o]]>=45;
                                        o=e[o]-2+2;
                                    else
                                        a=Z[4];
                                        Z[4]=J[V[o+1]];
                                        Z[6]=y[o];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i,Z[5]=5,J[N[o]];
                                        Z[7]=y[o+1];
                                        Z[6]=Z[8];
                                        j,t,W=Z[i],Z[6],Z[7];
                                        Z[i]=j(t,W);
                                        o=N[o+1]-1+1;
                                    end;
                                else
                                    if h==4 then
                                        i,j,t,W=N[o],v[o],O(a,F(x(a,14),262143),(F(x(a,28),15))),e[o];
                                        n=W<16384 and 7 or(W<2097152 and 14 or 21);
                                        T,c=F(W,R(1,n)-1),x(W,n);
                                        v[o]=O(j,72,(F(x(t,7),127)));
                                        V[o]=O(c,84,(F(x(t,21),127)));
                                        e[o]=O(T,57,(F(x(t,14),127)));
                                        N[o]=O(i,27,(F(t,127)));
                                        o=o-1;
                                    else
                                        n,i,j=9,5,4;
                                        Z[7]=Z[10];
                                        t=v[o];
                                        W,T=i+t-1,Z[n];
                                        c=T.n;
                                        B=j+c-1;
                                        T.n=B;
                                        K(T,1,c,j,T);
                                        K(Z,6,8,1,T);
                                        c=H(Z[i](p(T,1,T.n)));
                                        K(c,1,t,i,Z);
                                    end;
                                end;
                            end;
                        else
                            if h<11 then
                                if h>=9 then
                                    if h==10 then
                                        Z[V[o+1]]=Z[10]+332299432;
                                        Z[4]=J[74];
                                        Z[5]=G[o+2];
                                        i=V[o+2];
                                        Z[i]=Z[i](Z[i+1],Z[i+2]);
                                        i=4;
                                        local A,U=y[o],Z[N[o]];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        A=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[12]=U;
                                        Z[6]=Z[v[o+2]]+332299432;
                                        Z[v[o+1]]=J[88];
                                        Z[5]=G[o+1];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        A,U=Y[o+1],Z[4];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        U=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        A=nil;
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[4]=A;
                                        o=e[o]-2+2;
                                    else
                                        Z[V[o+1]]=Z[e[o]]~=G[o+1];
                                        o=v[o+1]-1+1;
                                    end;
                                else
                                    if h==8 then
                                        Z[V[o+1]]=G[o];
                                        Z[6]=Z[V[o+2]];
                                        Z[5]=Z[5](Z[6],Z[7]);
                                        Z[4]=Z[4]+Z[5];
                                        Z[14]=G[o+2]+Z[4];
                                        Z[N[o+2]]=J[29];
                                        Z[6]=y[o+1];
                                        Z[5]=Z[9];
                                        i=N[o];
                                        Z[i]=Z[i](Z[i+1],Z[i+2]);
                                        Z[v[o+2]]=J[29];
                                        Z[7]=Y[o+1];
                                        Z[6]=Z[10];
                                        i=e[o+1];
                                        j,t,W=Z[i],Z[i+1],Z[i+2];
                                        Z[i]=j(t,W);
                                        Z[6]=J[29];
                                        o=v[o]-2+2;
                                    else
                                        i=4;
                                        local A,U=Y[o+1],o+2;
                                        local m,s=Z[V[U]],F(A,4294967295);
                                        local d,E,L=F(m,4294967295),F(s,65535),x(s,16);
                                        m,U=F(d,65535),x(d,16);
                                        A=F(E*m+R(F(E*U+L*m,65535),16),4294967295);
                                        m=nil;
                                        repeat
                                            U=A%4294967296;
                                            if U~=U then
                                                m=0;
                                                break;
                                            end;
                                            m=U-U%1;
                                        until true;
                                        Z[4]=m;
                                        Z[4]=Z[10]+Z[4];
                                        Z[V[o+1]]=Z[9]+Z[4];
                                        A,U=Z[4];
                                        repeat
                                            m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[8]=U;
                                        Z[4]=e[o+2];
                                        a=Z[4];
                                        U,A=G[o],o+2;
                                        local s,d=Z[v[A]],F(U,4294967295);
                                        m,U,A=F(s,4294967295),F(d,65535),x(d,16);
                                        local d,E=F(m,65535),x(m,16);
                                        s=F(U*d+R(F(U*E+A*d,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            m=s%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[4]=U;
                                        Z[9]=Z[4]+Y[o];
                                        Z[4]=J[74];
                                        Z[6]=242643822;
                                        Z[5]=Z[2];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=v[o]-2+2;
                                    end;
                                end;
                            else
                                if h<13 then
                                    if h==12 then
                                        Z[5]=Y[o+1];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=4;
                                        local A,U=Y[o+4],Z[4];
                                        local m,s=F(A,4294967295),F(U,4294967295);
                                        local d,E,L,Q=F(m,65535),x(m,16),F(s,65535),x(s,16);
                                        A=F(d*L+R(F(d*Q+E*L,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            local m=A%4294967296;
                                            if m~=m then
                                                U=0;
                                                break;
                                            end;
                                            U=m-m%1;
                                        until true;
                                        Z[4]=U;
                                        Z[4]=Z[14]+Z[4];
                                        Z[4]=Z[11]+Z[4];
                                        U,A=Z[4];
                                        repeat
                                            local m=U%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[10]=A;
                                        local m,s,d=V[o+4],Z[7];
                                        repeat
                                            U=s%4294967296;
                                            if U~=U then
                                                d=0;
                                                break;
                                            end;
                                            d=U-U%1;
                                        until true;
                                        Z[m]=d;
                                        Z[6]=Z[7]+y[o];
                                        A,U=y[o+1],o+3;
                                        s,m=Z[V[U]],F(A,4294967295);
                                        d,U,A=F(s,4294967295),F(m,65535),x(m,16);
                                        m,s=F(d,65535),x(d,16);
                                        d=F(U*m+R(F(U*s+A*m,65535),16),4294967295);
                                        A=nil;
                                        repeat
                                            m=d%4294967296;
                                            if m~=m then
                                                A=0;
                                                break;
                                            end;
                                            A=m-m%1;
                                        until true;
                                        Z[5]=A;
                                        Z[V[o+2]]=y[o+4]+Z[5];
                                        Z[6]=Z[7]+y[o+2];
                                        Z[V[o+1]]=J[74];
                                        Z[e[o+2]]=G[o+1];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        A,d=y[o+3],Z[e[o]];
                                        m,U=F(A,4294967295),F(d,4294967295);
                                        local s,d,E,L=F(m,65535),x(m,16),F(U,65535),x(U,16);
                                        m=F(s*E+R(F(s*L+d*E,65535),16),4294967295);
                                        U=nil;
                                        repeat
                                            A=m%4294967296;
                                            if A~=A then
                                                U=0;
                                                break;
                                            end;
                                            U=A-A%1;
                                        until true;
                                        Z[14]=U;
                                        Z[e[o+4]]=J[29];
                                        o=N[o]-4+4;
                                    else
                                        local A,U,m=N[o],O(v[o],(F(O(a,(F(x(a,29),7))),536870911))),C[4];
                                        local s=O(m[A],338268471);
                                        m[A]=s;
                                        m,A=C[7],s+1;
                                        s=S(m,A);
                                        local C,d;
                                        if s<128 then
                                            C,d=s,A+1;
                                        else
                                            local E=S(m,A+1);
                                            if E<128 then
                                                C,d=(s-128)*128+E,A+2;
                                            else
                                                local L=S(m,A+2);
                                                if L<128 then
                                                    C,d=(s-128)*128+(E-128)+L*16384,A+3;
                                                else
                                                    local Q=S(m,A+3);
                                                    C,d=s-128+(E-128)*128+(L-128)*16384+Q%128*2097152+(Q-Q%128)*2097152,A+4;
                                                end;
                                            end;
                                        end;
                                        A,s=U*16843009,d+C;
                                        local E=s-C%4;
                                        for C=d,E-1,4 do
                                            g(m,C,(O(_(m,C),A)));
                                        end;
                                        for C=E,s-1,1 do
                                            P(m,C,(O(S(m,C),U)));
                                        end;
                                        N[o]=131;
                                        v[o]=36;
                                        e[o]=70;
                                        V[o]=28;
                                    end;
                                else
                                    if h==14 then
                                        Z[4]=Z[V[o+1]]+Z[4];
                                        Z[e[o+1]]=Z[11]+Z[4];
                                        local C,S=Z[4];
                                        repeat
                                            local g=C%4294967296;
                                            if g~=g then
                                                S=0;
                                                break;
                                            end;
                                            S=g-g%1;
                                        until true;
                                        Z[4]=S;
                                        Z[5]=Z[10]*N[o+1];
                                        Z[4]=Z[5]+Z[4];
                                        Z[4]=Z[4]/G[o];
                                        Z[4]=v[o+1]+Z[N[o]];
                                        Z[6]=Z[9]-v[o];
                                        Z[7]=219232802;
                                        a=Z[7];
                                        o=o+1;
                                    else
                                        i=z[N[o]];
                                        Z[6]=i[5][i[4]];
                                        Z[V[o+1]]=not Z[6];
                                        o=(if Z[4]then v[o+1]-1 else N[o+1]-1)+1;
                                    end;
                                end;
                            end;
                        end;
                    end;
                else
                    if h>=45 then
                        if h<53 then
                            if h>=49 then
                                if h>=51 then
                                    if h~=52 then
                                        local C,S,g,_=G[o+3],Z[4];
                                        g,i,_=F(C,4294967295),4,F(S,4294967295);
                                        local P,A,U,m=F(g,65535),x(g,16),F(_,65535),x(_,16);
                                        S=F(P*U+R(F(P*m+A*U,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            local g=S%4294967296;
                                            if g~=g then
                                                C=0;
                                                break;
                                            end;
                                            C=g-g%1;
                                        until true;
                                        Z[12]=C;
                                        Z[V[o+1]]=Z[7]+Y[o+3];
                                        Z[4]=J[29];
                                        Z[5]=465444655;
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        S,C=Z[V[o+3]],F(400260816,4294967295);
                                        local g,_,P=F(S,4294967295),F(C,65535),x(C,16);
                                        C,S=F(g,65535),x(g,16);
                                        local g=F(_*C+R(F(_*S+P*C,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            S=g%4294967296;
                                            if S~=S then
                                                C=0;
                                                break;
                                            end;
                                            C=S-S%1;
                                        until true;
                                        Z[4]=C;
                                        Z[4]=Z[12]+Z[4];
                                        Z[V[o+2]]=Z[11]+Z[4];
                                        g,C,S=N[o+2],Z[4];
                                        repeat
                                            local _=C%4294967296;
                                            if _~=_ then
                                                S=0;
                                                break;
                                            end;
                                            S=_-_%1;
                                        until true;
                                        Z[g]=S;
                                        Z[5]=Z[10]*N[o];
                                        Z[N[o+1]]=Z[5]+Z[4];
                                        Z[4]=Z[4]/y[o+2];
                                        Z[7]=e[o]+Z[e[o+1]];
                                        Z[4]=J[v[o]];
                                        o=v[o+3]-3+3;
                                    else
                                        Z[17]=Z[21];
                                        j=Z[17];
                                        Z[17]=j;
                                        Z[16]=j[G[o]];
                                        Z[15]=Z[16];
                                        Z[16]=Z[17];
                                        Z[17]=Z[4];
                                        Z[15]=Z[15](Z[16],Z[17]);
                                        i=z[e[o+1]];
                                        Z[4]=i[5][i[4]];
                                        i=z[N[o]];
                                        Z[5]=i[5][i[4]];
                                        Z[6]=304760595;
                                        i=5;
                                        Z[8]=522169749;
                                        Z[9]=V[o+2];
                                        K(H(Z[i](p(Z,6,9))),1,1,i,Z);
                                        t,i=1,11;
                                        Z[V[o+1]]=515463196;
                                        Z[14]=e[o+2];
                                        Z[11]=Z[4];
                                        Z[13]=Z[5];
                                        j=v[o+2];
                                        n,T=i+j,H(Z[i](p(Z,12,i+j)));
                                        K(T,1,t,i,Z);
                                        Z[7]=Z[11];
                                        o,W=v[o]-2+2,11;
                                    end;
                                else
                                    if h~=50 then
                                        o=v[o];
                                    else
                                        Z[6]=H(Z[6](p(Z,7,8)));
                                        i=4;
                                        Z[V[o+1]]=Z[V[o+2]];
                                        j=v[o+1];
                                        n=i+j;
                                        T=Z[n];
                                        c=T.n;
                                        B=j+c-1;
                                        T.n=B;
                                        K(T,1,c,j,T);
                                        K(Z,5,n-1,1,T);
                                        c=H(Z[i](p(T,1,T.n)));
                                        K(c,1,1,i,Z);
                                        i=z[e[o+1]];
                                        Z[5]=i[5][i[4]];
                                        i=z[e[o]];
                                        i,Z[N[o+1]]=9,i[5][i[4]];
                                        Z[11]=e[o+2];
                                        Z[12]=N[o];
                                        Z[13]=N[o+2];
                                        j=v[o+2];
                                        W=i+j;
                                        Z[i]=H(Z[i](p(Z,10,W)));
                                        Z[6]=515463196;
                                        Z[8]=198643661;
                                        o,t=v[o]-2+2,1;
                                    end;
                                end;
                            else
                                if h<47 then
                                    if h~=46 then
                                        K({...},1,V[o+1],21,Z);
                                        i=4;
                                        Z[4]=58318475;
                                        a=Z[4];
                                        Z[v[o+1]]=J[29];
                                        Z[N[o+1]]=N[o];
                                        Z[e[o]]=v[o];
                                        Z[4]=Z[7];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=o+1;
                                    else
                                        Z[V[o+2]]=Z[7];
                                        local C,S=Z[4];
                                        repeat
                                            local g=C%4294967296;
                                            if g~=g then
                                                S=0;
                                                break;
                                            end;
                                            S=g-g%1;
                                        until true;
                                        Z[9]=S;
                                        Z[6]=Z[V[o+4]]+y[o+3];
                                        S,C=G[o+4],o+3;
                                        local g,_=Z[V[C]],F(S,4294967295);
                                        local P,A,U=F(g,4294967295),F(_,65535),x(_,16);
                                        C,g=F(P,65535),x(P,16);
                                        S=F(A*C+R(F(A*g+U*C,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            g=S%4294967296;
                                            if g~=g then
                                                C=0;
                                                break;
                                            end;
                                            C=g-g%1;
                                        until true;
                                        Z[5]=C;
                                        Z[10]=G[o+3]+Z[5];
                                        Z[6]=Z[V[o+1]]+G[o];
                                        Z[4]=J[N[o]];
                                        Z[5]=y[o+4];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=4;
                                        S,C=Y[o+2],Z[4];
                                        local _,P=F(S,4294967295),F(C,4294967295);
                                        local A,U,m,s=F(_,65535),x(_,16),F(P,65535),x(P,16);
                                        S=F(A*m+R(F(A*s+U*m,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            g=S%4294967296;
                                            if g~=g then
                                                C=0;
                                                break;
                                            end;
                                            C=g-g%1;
                                        until true;
                                        Z[11]=C;
                                        Z[6]=Z[9]+y[o+1];
                                        Z[4]=J[29];
                                        Z[5]=y[o+2];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        S,C=G[o+1],Z[4];
                                        local _,P=F(S,4294967295),F(C,4294967295);
                                        local A,U,m,s=F(_,65535),x(_,16),F(P,65535),x(P,16);
                                        S=F(A*m+R(F(A*s+U*m,65535),16),4294967295);
                                        g=nil;
                                        repeat
                                            C=S%4294967296;
                                            if C~=C then
                                                g=0;
                                                break;
                                            end;
                                            g=C-C%1;
                                        until true;
                                        Z[4]=g;
                                        Z[4]=Z[N[o+3]]+Z[4];
                                        Z[4]=Z[10]+Z[4];
                                        o=N[o+1]-4+4;
                                    end;
                                else
                                    if h~=48 then
                                        j,t=2,1;
                                        Z[6]=Z[23];
                                        Z[V[o+3]]=Z[V[o+1]];
                                        i=V[o+2];
                                        W,n=i+t-1,i+j;
                                        T=Z[n];
                                        c=T.n;
                                        B=j+c-1;
                                        T.n=B;
                                        K(T,1,c,j,T);
                                        j=4;
                                        K(Z,i+1,n-1,1,T);
                                        c=H(Z[i](p(T,1,T.n)));
                                        K(c,1,t,i,Z);
                                        Z[e[o]]=Z[e[o+1]];
                                        i=z[N[o+1]];
                                        Z[4]=i[5][i[4]];
                                        i=z[v[o]];
                                        Z[8]=i[5][i[4]];
                                        Z[9]=198250102;
                                        Z[11]=522169749;
                                        Z[12]=7;
                                        i,t=N[o+2],v[o+2];
                                        W,n=i+t-1,i+j;
                                        local C,S,g;
                                        C,S,g,j=Z[i],i+1,i+j,4;
                                        K(H(C(p(Z,S,g))),1,t,i,Z);
                                        i,t=11,1;
                                        Z[12]=v[o+3];
                                        Z[14]=28518573;
                                        Z[11]=Z[4];
                                        Z[v[o+1]]=Z[N[o]];
                                        Z[15]=Z[e[o+2]];
                                        T=H(Z[i](p(Z,12,15)));
                                        K(T,1,t,i,Z);
                                        Z[N[o+3]]=Z[11];
                                        o,W,n=e[o+3]-3+3,11,15;
                                    else
                                        Z[N[o]]=Z[4];
                                        Z[4]=317526586;
                                        a=Z[4];
                                        o=e[o];
                                    end;
                                end;
                            end;
                        else
                            if h>=57 then
                                if h<59 then
                                    if h~=58 then
                                        Z[5]=1-Z[6];
                                        Z[V[o+1]]=Z[5]*Z[v[o]];
                                        Z[13]=Z[23]~=Z[4];
                                        o=(if Z[13]then e[o+1]-1 else N[o+1]-1)+1;
                                    else
                                        i=z[e[o]];
                                        Z[4]=i[5][i[4]];
                                        Z[V[o+1]](Y[o]);
                                        o=v[o+1]-1+1;
                                    end;
                                else
                                    if h~=60 then
                                        Z[5]=Y[o];
                                        Z[4]=Z[4](Z[5],Z[6]);
                                        i=4;
                                        local C,S=y[o],Z[4];
                                        local g,_=F(C,4294967295),F(S,4294967295);
                                        local C,S,P,A=F(g,65535),x(g,16),F(_,65535),x(_,16);
                                        g=F(C*P+R(F(C*A+S*P,65535),16),4294967295);
                                        P=nil;
                                        repeat
                                            S=g%4294967296;
                                            if S~=S then
                                                P=0;
                                                break;
                                            end;
                                            P=S-S%1;
                                        until true;
                                        Z[14]=P;
                                        Z[4]=J[29];
                                        Z[6]=351453378;
                                        Z[V[o+1]]=Z[2];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        Z[e[o]]=Z[4];
                                        Z[6]=Z[10]+y[o+1];
                                        Z[N[o+1]]=J[88];
                                        o=e[o+1]-1+1;
                                    else
                                        Z[4]=D[G[o+2]];
                                        Z[12]=Z[V[o+1]][y[o+3]];
                                        Z[V[o+3]]=D[Y[o]];
                                        Z[V[o+2]]=Z[4][y[o]];
                                        Z[11]=13;
                                        i=N[o+1];
                                        Z[i]=Z[i](Z[i+1],Z[i+2]);
                                        i=6;
                                        Z[4]=D[Y[o+3]];
                                        Z[6]=Z[4][y[o+2]];
                                        Z[8]=Z[15];
                                        j=v[o+1];
                                        W=i+j;
                                        Z[i]=H(Z[i](p(Z,7,W)));
                                        Z[e[o+1]]=Z[12];
                                        o,t=e[o+3]-3+3,1;
                                    end;
                                end;
                            else
                                if h<55 then
                                    if h==54 then
                                        i=4;
                                        Z[4]=D[G[o+2]];
                                        Z[V[o+1]]=Z[4][y[o+1]];
                                        Z[4]=D[G[o+1]];
                                        Z[4]=Z[4][Y[o]];
                                        Z[V[o+3]]=5;
                                        Z[5]=Z[7];
                                        j=Z[i];
                                        W,t,Z[i]=25,1,j(Z[5],Z[6]);
                                        Z[V[o+2]]=Z[N[o+2]];
                                        i,j=N[o+1],Z[e[o+3]];
                                        Z[i+1]=j;
                                        Z[i]=j[y[o+3]];
                                        i=23;
                                        j,Z[i]=2,H(Z[i](p(Z,24,W)));
                                        Z[N[o+3]]=Z[4];
                                        o=e[o]-3+3;
                                    else
                                        Z[V[o+2]]=473638092;
                                        Z[5]=Z[2];
                                        i=V[o+1];
                                        Z[i]=Z[i](Z[i+1],Z[i+2]);
                                        i=4;
                                        Z[2]=Z[N[o+1]];
                                        Z[6]=Z[N[o]]+G[o];
                                        Z[4]=J[88];
                                        Z[v[o]]=y[o+2];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        local C,S,g=N[o+2],G[o+2],o+1;
                                        local _,P=Z[e[g]],F(S,4294967295);
                                        local S,A,U=F(_,4294967295),F(P,65535),x(P,16);
                                        g,P=F(S,65535),x(S,16);
                                        S=F(A*g+R(F(A*P+U*g,65535),16),4294967295);
                                        _=nil;
                                        repeat
                                            P=S%4294967296;
                                            if P~=P then
                                                _=0;
                                                break;
                                            end;
                                            _=P-P%1;
                                        until true;
                                        Z[C]=_;
                                        o=v[o+1]-2+2;
                                    end;
                                else
                                    if h==56 then
                                        i=4;
                                        local C,S=y[o],o+1;
                                        local g,_=Z[V[S]],F(C,4294967295);
                                        local P,A,U=F(g,4294967295),F(_,65535),x(_,16);
                                        g,C=F(P,65535),x(P,16);
                                        S=F(A*g+R(F(A*C+U*g,65535),16),4294967295);
                                        g=nil;
                                        repeat
                                            C=S%4294967296;
                                            if C~=C then
                                                g=0;
                                                break;
                                            end;
                                            g=C-C%1;
                                        until true;
                                        Z[5]=g;
                                        Z[V[o+3]]=y[o+1]+Z[5];
                                        Z[6]=Z[9]+Y[o+2];
                                        Z[4]=J[74];
                                        Z[V[o+2]]=G[o];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        C,S=G[o+2],Z[4];
                                        local _,P=F(C,4294967295),F(S,4294967295);
                                        local A,U,m,s=F(_,65535),x(_,16),F(P,65535),x(P,16);
                                        S=F(A*m+R(F(A*s+U*m,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            g=S%4294967296;
                                            if g~=g then
                                                C=0;
                                                break;
                                            end;
                                            C=g-g%1;
                                        until true;
                                        Z[11]=C;
                                        Z[6]=Z[e[o+3]]+G[o+1];
                                        Z[v[o+2]]=281260090;
                                        o=N[o]-3+3;
                                    else
                                        Z[V[o+1]]=y[o];
                                        Z[7]=Z[11];
                                        i=V[o+2];
                                        j,t,W=Z[i],Z[i+1],Z[i+2];
                                        Z[i]=j(t,W);
                                        Z[e[o+1]]=Z[5]+Z[N[o]];
                                        Z[4]=Z[4]+Z[N[o+1]];
                                        Z[4]=Z[14]+Z[e[o+2]];
                                        local C,S=Z[4];
                                        repeat
                                            local g=C%4294967296;
                                            if g~=g then
                                                S=0;
                                                break;
                                            end;
                                            S=g-g%1;
                                        until true;
                                        Z[7]=S;
                                        Z[4]=Z[7];
                                        C,S=Z[4];
                                        repeat
                                            local g=C%4294967296;
                                            if g~=g then
                                                S=0;
                                                break;
                                            end;
                                            S=g-g%1;
                                        until true;
                                        Z[8]=S;
                                        Z[6]=Z[8]+213105956;
                                        S,C=G[o],Z[6];
                                        local g,_=F(S,4294967295),F(C,4294967295);
                                        local P,A,U,m=F(g,65535),x(g,16),F(_,65535),x(_,16);
                                        C=F(P*U+R(F(P*m+A*U,65535),16),4294967295);
                                        g=nil;
                                        repeat
                                            S=C%4294967296;
                                            if S~=S then
                                                g=0;
                                                break;
                                            end;
                                            g=S-S%1;
                                        until true;
                                        Z[5]=g;
                                        Z[9]=Y[o+2]+Z[v[o+2]];
                                        Z[6]=Z[8]+213105956;
                                        Z[4]=138299078;
                                        a=Z[4];
                                        Z[4]=J[74];
                                        o=v[o+1]-2+2;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if h<37 then
                            if h<33 then
                                if h<31 then
                                    j,i=(O(v[o],(F(O(a,(F(x(a,29),7))),536870911)))),N[o]+1;
                                    for C=1,e[o],1 do
                                        j=F(O(j,(R(j,13))),536870911);
                                        j=O(j,(x(j,13)));
                                        j=F(O(j,(R(j,14))),536870911);
                                        N[i]=O(N[i],(F(x(j,0),127)));
                                        v[i]=O(v[i],(F(x(j,7),127)));
                                        e[i]=O(e[i],(F(x(j,14),127)));
                                        V[i]=O(V[i],(F(x(j,21),127)));
                                        i=i+1;
                                    end;
                                    V[o]=28;
                                else
                                    if h~=32 then
                                        f=l;
                                        l,i={[8]=f,[5]=b,[7]=k,[6]=u},N[o];
                                        u,k=Z[i+2]+0,Z[i+1]+0;
                                        b=Z[i]-u;
                                        o=v[o];
                                    else
                                        i,b,k,u,l=22,l[5],l[7],l[6],l[8];
                                        Z[4]=D[Y[o+2]];
                                        Z[V[o+2]]=Z[4][G[o]];
                                        Z[V[o+1]]=J[29];
                                        Z[24]=275162042;
                                        Z[v[o+2]]=Z[2];
                                        j,t,W=Z[i],Z[23],Z[24];
                                        Z[i]=j(t,W);
                                        Z[v[o+1]]=Z[e[o+1]];
                                        Z[e[o+2]]=D[Y[o+1]];
                                        Z[6]=Z[5][Y[o]];
                                        Z[8]=16;
                                        o=o+2;
                                    end;
                                end;
                            else
                                if h<35 then
                                    if h~=34 then
                                        b,k,u,l=l[5],l[7],l[6],l[8];
                                        Z[V[o+1]]=#Z[21];
                                        Z[e[o+1]]=v[o];
                                        Z[24]=e[o];
                                        o=o+1;
                                    else
                                        Z[7]=Z[11];
                                        Z[6]=Z[6](Z[7],Z[8]);
                                        Z[5]=Z[5]+Z[V[o+5]];
                                        Z[4]=Z[4]+Z[5];
                                        Z[4]=Z[12]+Z[4];
                                        local C,D=Z[4];
                                        repeat
                                            local S=C%4294967296;
                                            if S~=S then
                                                D=0;
                                                break;
                                            end;
                                            D=S-S%1;
                                        until true;
                                        Z[7]=D;
                                        Z[V[o+3]]=Z[V[o+2]];
                                        C,D=Z[4];
                                        repeat
                                            local S=C%4294967296;
                                            if S~=S then
                                                D=0;
                                                break;
                                            end;
                                            D=S-S%1;
                                        until true;
                                        Z[8]=D;
                                        Z[V[o+1]]=Z[V[o+4]]+Y[o+2];
                                        C,D=Z[e[o]],F(332153350,4294967295);
                                        local S,g,_=F(C,4294967295),F(D,65535),x(D,16);
                                        D,C=F(S,65535),x(S,16);
                                        local S=F(g*D+R(F(g*C+_*D,65535),16),4294967295);
                                        C=nil;
                                        repeat
                                            D=S%4294967296;
                                            if D~=D then
                                                C=0;
                                                break;
                                            end;
                                            C=D-D%1;
                                        until true;
                                        Z[5]=C;
                                        Z[e[o+2]]=Y[o+1]+Z[5];
                                        Z[6]=Z[v[o+5]]+y[o+4];
                                        Z[4]=J[v[o+2]];
                                        Z[5]=y[o+1];
                                        i=v[o+3];
                                        Z[i]=Z[i](Z[i+1],Z[i+2]);
                                        S=e[o+1];
                                        i=4;
                                        D,C=G[o+4],Z[4];
                                        local g,_=F(D,4294967295),F(C,4294967295);
                                        local P,A,U,m=F(g,65535),x(g,16),F(_,65535),x(_,16);
                                        C=F(P*U+R(F(P*m+A*U,65535),16),4294967295);
                                        D=nil;
                                        repeat
                                            local g=C%4294967296;
                                            if g~=g then
                                                D=0;
                                                break;
                                            end;
                                            D=g-g%1;
                                        until true;
                                        Z[S]=D;
                                        Z[6]=Z[N[o+3]]+G[o+3];
                                        Z[4]=J[88];
                                        Z[5]=Y[o];
                                        j,t,W=Z[i],Z[5],Z[6];
                                        Z[i]=j(t,W);
                                        o=N[o+4]-5+5;
                                    end;
                                else
                                    if h==36 then
                                        i=4;
                                        Z[5]=#Z[V[o+1]];
                                        Z[4]=1;
                                        Z[6]=1;
                                        Z[7]=y[o];
                                        Z[N[o]]=Y[o+1];
                                        f=l;
                                        l,u,k={[8]=f,[5]=b,[7]=k,[6]=u},Z[6]+0,Z[5]+0;
                                        b=Z[i]-u;
                                        o=e[o]-1+1;
                                    else
                                        i=z[e[o]];
                                        Z[4]=i[5][i[4]];
                                        Z[4]=Z[4]+V[o+2];
                                        i=z[N[o+2]];
                                        i[5][i[4]]=Z[V[o+1]];
                                        i=z[e[o+1]];
                                        Z[4]=i[5][i[4]];
                                        Z[4]=Z[v[o+1]]%N[o+1];
                                        Z[4]=Z[4]~=0;
                                        o=(if Z[4]~=y[o+2]then N[o]-2 else o)+2;
                                    end;
                                end;
                            end;
                        else
                            if h>=41 then
                                if h>=43 then
                                    if h~=44 then
                                        i=z[N[o]];
                                        Z[4]=i[5][i[4]];
                                        Z[5]=409257164;
                                        a=Z[5];
                                        Z[V[o+1]](G[o]);
                                        o=N[o+1]-1+1;
                                    else
                                        Z[2]=Z[4];
                                        Z[4]=J[98];
                                        Z[6]=J[89];
                                        Z[7]=J[100];
                                        Z[10]=J[115];
                                        Z[11]=J[54];
                                        local J,C=Z[4];
                                        repeat
                                            local y=J%4294967296;
                                            if y~=y then
                                                C=0;
                                                break;
                                            end;
                                            C=y-y%1;
                                        until true;
                                        Z[5]=C;
                                        J,C=Z[6];
                                        repeat
                                            local y=J%4294967296;
                                            if y~=y then
                                                C=0;
                                                break;
                                            end;
                                            C=y-y%1;
                                        until true;
                                        Z[8]=C;
                                        local y,Y,l=V[o+1],Z[e[o+1]];
                                        repeat
                                            C=Y%4294967296;
                                            if C~=C then
                                                l=0;
                                                break;
                                            end;
                                            l=C-C%1;
                                        until true;
                                        Z[y]=l;
                                        y,Y=Z[10];
                                        repeat
                                            C=y%4294967296;
                                            if C~=C then
                                                Y=0;
                                                break;
                                            end;
                                            Y=C-C%1;
                                        until true;
                                        Z[10]=Y;
                                        J,C,l=e[o],Z[11];
                                        repeat
                                            y=C%4294967296;
                                            if y~=y then
                                                l=0;
                                                break;
                                            end;
                                            l=y-y%1;
                                        until true;
                                        Z[J]=l;
                                        Z[4]=405811130;
                                        o=N[o+1]-1+1;
                                    end;
                                else
                                    if h~=42 then
                                        Z[6]=64205037;
                                        Z[V[o+1]]=Z[2];
                                        i=e[o];
                                        j,t,W=Z[i],Z[i+1],Z[i+2];
                                        Z[i]=j(t,W);
                                        Z[N[o+1]]=Z[4];
                                        Z[v[o+1]]=Z[9]-N[o];
                                        Z[4]=2^Z[4];
                                        Z[v[o]]=Z[7]*Z[4];
                                        Z[6]=2*Z[8];
                                        o=e[o+1]-1+1;
                                    else
                                        local J,C=Z[4];
                                        repeat
                                            local y=J%4294967296;
                                            if y~=y then
                                                C=0;
                                                break;
                                            end;
                                            C=y-y%1;
                                        until true;
                                        Z[9]=C;
                                        Z[V[o+2]]=347998767;
                                        a=Z[4];
                                        Z[4]=Z[7];
                                        C,J=Z[V[o+1]];
                                        repeat
                                            local y=C%4294967296;
                                            if y~=y then
                                                J=0;
                                                break;
                                            end;
                                            J=y-y%1;
                                        until true;
                                        Z[10]=J;
                                        Z[N[o]]=Z[10]+N[o+2];
                                        C,J=G[o],Z[6];
                                        local y,a=F(C,4294967295),F(J,4294967295);
                                        local J,C,Y,l=F(y,65535),x(y,16),F(a,65535),x(a,16);
                                        a=F(J*Y+R(F(J*l+C*Y,65535),16),4294967295);
                                        l=nil;
                                        repeat
                                            y=a%4294967296;
                                            if y~=y then
                                                l=0;
                                                break;
                                            end;
                                            l=y-y%1;
                                        until true;
                                        Z[5]=l;
                                        Z[v[o]]=G[o+1]+Z[5];
                                        o=v[o+2]-2+2;
                                    end;
                                end;
                            else
                                if h<39 then
                                    if h==38 then
                                        return;
                                    else
                                        o=if Z[e[o]]then N[o]else v[o];
                                    end;
                                else
                                    if h~=40 then
                                        n,j,i,t=6,2,4,1;
                                        W,Z[5]=4,Z[e[o]];
                                        T=Z[n];
                                        c=T.n;
                                        B=j+c-1;
                                        T.n=B;
                                        K(T,1,c,j,T);
                                        K(Z,5,5,1,T);
                                        c=H(Z[i](p(T,1,T.n)));
                                        K(c,1,t,i,Z);
                                        Z[10]=Z[4];
                                        o=N[o];
                                    else
                                        j,i=N[o],e[o]+1;
                                        for J=1,v[o],1 do
                                            j=F(O(j,(R(j,13))),536870911);
                                            j=O(j,(x(j,13)));
                                            j=F(O(j,(R(j,14))),536870911);
                                            N[i]=O(N[i],(F(x(j,0),127)));
                                            v[i]=O(v[i],(F(x(j,7),127)));
                                            e[i]=O(e[i],(F(x(j,14),127)));
                                            V[i]=O(V[i],(F(x(j,21),127)));
                                            i=i+1;
                                        end;
                                        V[o]=28;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
                o=o+1;
            end;
        end;
    end;
end,[104]=vector.create,A8=function(J,C,v,y,N,V,a,e)
    if a<=212 then
        if a<=211 then
            C[N]=V;
            return 1,22,v,e;
        else
            local C=J[95](y,v);
            return 1,not(C<128)and 23 or 51,v,C;
        end;elseif a<=213 then
        return 1,160,1+v,e;
    else
        return 2;
    end;
end,[125]=function(J,C,C)
    return function(C,v,v)
        local v=C[1];
        local y=C[2];
        return function(C,N,V)
            local a,e=9;
            local Y,G,l,Z,D,o,i,j,t,W,b,u=C,N,V;
            while true do
                V,N=a<=14;
                if V then
                    C=a<=6;
                    if C then
                        if a<=2 then
                            if a<=0 then
                                local C=J[95](t,l+2);
                                a,j=C<128 and 26 or 2,C;elseif a<=1 then
                                local C,V,k=e[4],e[5],e[1];
                                local n,T=C+V,V<=0;
                                C,V=n>=k,n<=k;
                                k=T and C or not T and V;
                                e[4]=n;
                                if k then
                                    a,u=14,n;
                                else
                                    a=24;
                                end;
                            else
                                local C=J[95](t,l+3);
                                a,o,l=15,o-128+(i-128)*128+(j-128)*16384+C%128*2097152+(C-C%128)*2097152,l+4;
                            end;elseif a<=4 then
                            if a<=3 then
                                a,l=15,l+1;
                            else
                                local C,V,k=e[4],e[5],e[2];
                                local n,T=C+V,V<=0;
                                C,V=n>=k,n<=k;
                                k=T and C or not T and V;
                                e[4]=n;
                                if k then
                                    a,o=27,n;
                                else
                                    a=23;
                                end;
                            end;elseif a<=5 then
                            local C=J[95](t,l+1);
                            a,i=13,C;
                        else
                            a,o,l=15,(o-128)*128+i,l+2;
                        end;
                    else
                        local C=a<=10;
                        if C then
                            if a<=8 then
                                if a<=7 then
                                    local C=J[95](t,l+2);
                                    a,W=C<128 and 10 or 17,C;
                                else
                                    local C,V=221,3;
                                    N=(l+G)%256;
                                    local k,n,T=J[5](o),l*16843009,o-o%4;
                                    local c,z=T-1,4+0;
                                    local B=0-z;
                                    local h={c+0,nil,e,B,z};
                                    a,e,G,i,j,t,W,b=1,h,N,C,V,k,n,T;
                                end;elseif a<=9 then
                                local C,V=Y[4][G],Y[7];
                                local k=C+1;
                                C=J[95](V,k);
                                a,Z,D,o=C<128 and 20 or 30,V,k,C;
                            else
                                a,i,l=29,(i-128)*128+(j-128)+W*16384,l+3;
                            end;
                        else
                            local C=a<=12;
                            if C then
                                if a<=11 then
                                    local C=J[95](Z,D+3);
                                    a,o,D=8,o-128+(i-128)*128+(j-128)*16384+C%128*2097152+(C-C%128)*2097152,D+4;
                                else
                                    a,o,D=8,(o-128)*128+(i-128)+j*16384,D+3;
                                end;
                            else
                                local C=a<=13;
                                if C then
                                    a=i<128 and 6 or 0;
                                else
                                    local C,V=J[101],J[82](Z,D+u);
                                    local k;
                                    local k=v[5][v[4]][G];
                                    C(t,u,(J[29](V,k,W)));
                                    local C;
                                    N=y[5][y[4]][G];
                                    a,G=1,N;
                                end;
                            end;
                        end;
                    end;elseif a<=22 then
                    if a<=18 then
                        if a<=16 then
                            if a<=15 then
                                local C=J[95](t,l);
                                a,i=C<128 and 21 or 16,C;
                            else
                                local C=J[95](t,l+1);
                                a,j=C<128 and 28 or 7,C;
                            end;elseif a<=17 then
                            local C=J[95](t,l+3);
                            a,i,l=29,i-128+(j-128)*128+(W-128)*16384+C%128*2097152+(C-C%128)*2097152,l+4;
                        else
                            return Y,G;
                        end;elseif a<=20 then
                        if a<=19 then
                            local C=J[95](Z,D+2);
                            a,j=C<128 and 12 or 11,C;
                        else
                            a,D=8,D+1;
                        end;elseif a<=21 then
                        a,l=29,l+1;
                    else
                        local C,v=o-1,1+0;
                        local y=b-v;
                        local V={nil,C+0,e,y,v};
                        a,e=4,V;
                    end;elseif a<=26 then
                    if a<=24 then
                        if a<=23 then
                            local C=e[3];
                            Y[5]=J[49](Y);
                            local v,y,V=J:u6(Y,t);
                            local W=J[95](t,V);
                            a,e,Y,G,l,o=W<128 and 3 or 5,C,v,y,V,W;
                        else
                            local C=e[3];
                            a,e=22,C;
                        end;elseif a<=25 then
                        a,o,D=8,(o-128)*128+i,D+2;
                    else
                        a,o,l=15,(o-128)*128+(i-128)+j*16384,l+3;
                    end;elseif a<=28 then
                    if a<=27 then
                        N=(i*G+j)%256;
                        J[92](t,o,(J[29](J[95](Z,D+o),l,N)));
                        a,G=4,N;
                    else
                        a,i,l=29,(i-128)*128+j,l+2;
                    end;elseif a<=29 then
                    local C,v=J[95](t,l),l+1;
                    J[59](Z,D+o,C,i);
                    a=18;
                else
                    local C=J[95](Z,D+1);
                    a,i=C<128 and 25 or 19,C;
                end;
            end;
        end;
    end;
end,[30]=buffer.writei32,[61]=string.pack,b=function(J,C,v,y,N,V,a,e,Y,G)
    if v<=163 then
        if v<=162 then
            local l,Z=J[82](a,G),4+G;
            local D,o,i,j=J[82](a,Z),4+Z,e-e%1,1+0;
            Z=i-j;
            return 22,{l+0,nil,j,Z,N},l,V,D,o,Y,C;
        else
            local l=y-15233;
            local Z,D,o=J[34](l),J[34](l),1+0;
            local i=1-o;
            return 169,{nil,l+0,i,o,N},G,V,e,Z,D,C;
        end;elseif v<=164 then
        local v=J[95](a,G);
        return not not(v>=128)and 102 or 109,N,G,V,e,y,Y,v;
    else
        local v=J[95](a,2+G);
        return 128>v and 201 or 133,N,G,v,e,y,Y,C;
    end;
end,[105]=buffer.readi32,[35]=buffer.readbits,[38]=buffer.writebits,[5703]=Vector3.new,e=function(J,C,v,y,N,V,a,e,Y,G)
    if Y<=5 then
        if Y<=4 then
            local l=J[95](V,0);
            return not(128>l)and 136 or 13,nil,l,C,N;
        else
            local l=J[95](V,e+2);
            return not not(l>=128)and 114 or 249,a,e,l,N;
        end;elseif Y<=6 then
        return 251,a,G+1,C,N;
    else
        local J,V=(N-128)*128,y-128;
        local y=v*16384+(J+V);
        return 238,a,e+3,C,y;
    end;
end,I8=function(J,C,v,y,N,V,a,e,Y,G,l)
    if l<=1 then
        if l<=0 then
            local Z,D=(v-128)*128,C-128;
            local o=Y*16384+D+Z;
            return 1,31,V,G+3,o,C;
        else
            local Y=J[95](V,G+1);
            return 1,not(128<=Y)and 26 or 35,V,G,v,Y;
        end;elseif l<=2 then
        local Y=J[5](e);
        J[94](Y,0,V,G,e);
        local V=G+e;
        a[y]=Y;
        J[11]=V;
        return 1,3,J:l8(a,N,129)(J.k,nil,nil),G,v,C;
    else
        return 2;
    end;
end,[80]=getmetatable,B=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if C<=139 then
        if C<=138 then
            local D=J[95](y,a);
            return not not(D>=128)and 14 or 156,y,l,G,a,v,e,D;
        else
            return 33,y,l,128*(G-128)+(a-128+16384*v),3+N,v,e,V;
        end;elseif C<=140 then
        local C=J[95](y,a+3);
        local J,N,D,o,i=e-128,128*(Y-128),16384*(Z-128),C%128*2097152,(C-C%128)*2097152;
        return 73,N+(J+o)+(i+D),l,G,a+4,v,e,V;
    else
        local J;
        local C=l[5];
        if not(a~=2)then
            return 152,y,C,G,a,v,e,V;
        else
            return 90,y,l,G,a,J,C,V;
        end;
    end;
end,f6=function(J,C,v,...)
    local y=J[76](...);
    J[25](y,1,y.n,v+1,C);
end,F8=function(J,C,v)
    local y,N=C[4][v],C[7];
    C=1+y;
    y=J[95](N,C);
    return not not(y>=128)and 33 or 19,N,C,y;
end,[92]=buffer.writeu8,[106]=buffer.readf64,[88]=bit32.band,N8=function(J,C,v,y,N,V,a,e)
    if N<=220 then
        if N<=219 then
            local Y,G=(v-128)*128,a-128;
            local a=e*16384+G+Y;
            return 112,C,V+3,a,e;
        else
            return 3,C[3],V,v,e;
        end;elseif N<=221 then
        local N=J[95](y,V);
        return not not(N>=128)and 100 or 96,C,V,v,N;
    else
        return 106,C[4],V,v,e;
    end;
end,[15]=table.clear,l=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if V<=66 then
        if V<=65 then
            local D=J[95](G,a);
            return 128>D and 213 or 28,Z,a,D,Y,v,y;
        else
            return 236,Z[5],C,N,Y,a,y;
        end;elseif V<=67 then
        local C,V=(y-128)*128,e-128;
        local e=C+(l*16384+V);
        return 64,Z,a+3,N,Y,v,e;
    else
        local C=J[95](G,a);
        return not(128<=C)and 157 or 235,Z,a,N,C,v,y;
    end;
end,y=function(J,C,v,y,N,V,a,e)
    if C<=70 then
        if C<=69 then
            local Y=J[95](e,N+1);
            if not(Y<128)then
                return 191,e,N,Y,V,a;
            else
                return 135,Y,N,y,V,a;
            end;
        else
            local Y=128*(v-128);
            return 73,y-128+(16384*e+Y),N+3,y,V,a;
        end;elseif C<=71 then
        local C=J[95](e,2+N);
        return not(C<128)and 63 or 207,e,N,y,V,C;
    else
        return 245,e,N,y,J[95](e,N+2),a;
    end;
end,[115]=1.16488948E8,[93]=string.format,j=function(J,C,v,y,N,V,a,e)
    if e<=25 then
        if e<=24 then
            return 121,1+y,a,v;
        else
            local Y=J[95](V,y);
            return 128>Y and 253 or 49,y,a,Y;
        end;elseif e<=26 then
        local e=128*(a-128)+C;
        return 59,2+y,e,v;
    else
        local C=J[95](V,N+1);
        return not(128>C)and 239 or 131,C,a,v;
    end;
end,[103]=typeof,u={28935,1950823994,3832333462,4145077678,2491279411,3445259307,3779913253,4278570793,913497869},E=function(J,C,v,y,N,V,a,e,Y)
    if C<=78 then
        if C<=77 then
            return 101,e,1+a,V;
        else
            V[N]=Y;
            return 98,e,a,V;
        end;elseif C<=79 then
        return 65,e[2],a,V;
    else
        local C=J[95](y,a+3);
        local J,y,Y,G=V-128,(v-128)*128,16384*(N-128),C%128*2097152;
        local v=(C-C%128)*2097152+(G+y+Y)+J;
        return 101,e,4+a,v;
    end;
end,O=function(J,...)
    return(...)[...];
end,[43]=coroutine.wrap,[118]=buffer.tostring,S8=function(J,C,v,y,N,V,a,e)
    if N<=28 then
        if N<=27 then
            local Y=128*(e-128)+a;
            return 16,y,V+2,Y;
        else
            return 13,y[4],V,e;
        end;elseif N<=29 then
        local N=J[95](v,3+V);
        local Y,G,l,Z,D=e-128,(a-128)*128,16384*(C-128),N%128*2097152,N%128;
        local C=2097152*(N-D);
        N=Z+Y+(C+(l+G));
        return 16,y,V+4,N;
    else
        local C=J[95](v,V);
        return 128>C and 17 or 24,y,V,C;
    end;
end,v8=function(J,C,v,y,N,V,a,e)
    if e<=31 then
        N[a]=v;
        local e,Y,G=J:u6(N,y);
        local l=J[95](y,G);
        return not(128<=l)and 0 or 1,e,Y,G,l;
    else
        local J=C+(V-128)*128;
        return 30,N,a,v+2,J;
    end;
end,A=function(J,C,v,y,N,V,a,e,Y,G,l,Z)
    if V<=9 then
        if V<=8 then
            local D=J[95](v,3+y);
            local J,v,o,i=e-128,128*(C-128),16384*(Z-128),D%128*2097152;
            local C=v+((D-D%128)*2097152+(o+J))+i;
            return 121,a,y+4,N,C,G;
        else
            return 97,a,y+1,N,e,G;
        end;elseif V<=10 then
        local J=128*(N-128)+l;
        return 149,a,2+y,J,e,G;
    else
        return 199,a[2],Y,N,e,y;
    end;
end,M8=function(J,C,v,y,N,V,a,e)
    if V<=4 then
        local V=e[5];
        if not not V then
            return 14,V,a;
        else
            return 8,y,a;
        end;
    else
        local V=J[95](v,y+3);
        local J,v,e,Y,G=a-128,(C-128)*128,(N-128)*16384,2097152*(V%128),V%128;
        local C=2097152*(V-G);
        G=Y+v+(e+J+C);
        return 30,y+4,G;
    end;
end,[64]=tostring},{}):k6(...);