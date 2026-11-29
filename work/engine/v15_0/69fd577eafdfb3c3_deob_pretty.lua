return setmetatable({[108]=string.format,[37]=buffer.readu32,[32]=string.unpack,I=function(G,G,i,r,A,C,K)
    if C<=87 then
        local C,o,N=G[2],G[4],G[3];
        local Z,e=C+o,o<=0;
        local C,h,P=not e,Z>=N,Z<=N;
        o=e and h or C and P;
        G[2]=Z;
        if o then
            return 220,i[1],i[2],K,A,Z;
        else
            return 187,i[1],i[2],K,A,r;
        end;
    else
        local G,C=r+128*(A-128),2+K;
        return 276,i[1],i[2],C,G,r;
    end;
end,T1=function(G,i,r,A,C,K,o,N,Z)
    if Z<=176 then
        if Z<=175 then
            local e=K+(i-128)*128;
            return 76,r,N+2,e,K,o;
        else
            local e=G[97](C,1+N);
            return 128>e and 52 or 106,r,N,i,K,e;
        end;elseif Z<=177 then
        local C,Z,e=G[96](A,o%i+1,o%i+2),o+1,1+0;
        return 191,{Z-e,r,K+0,nil,e},N,i,K,C;
    else
        local A=G[97](o,N+1);
        return A<128 and 214 or 171,r,N,i,A,o;
    end;
end,[23]=getfenv,Vk=function(G,i,r,A,C,K,o,N,Z,e)
    if N<=26 then
        if N<=25 then
            local h=G[97](Z,1+A);
            return not(128<=h)and 24 or 12,A,C,K,h,i;
        else
            local h,P=C-20667,G[97](Z,A);
            return not(128>P)and 25 or 33,A,h,P,r,i;
        end;elseif N<=27 then
        local N=(i-128)*16384;
        local h=e+(o-128)*128+N;
        return 4,A+3,C,K,r,h;
    else
        local N,h,P,k=G[97](Z,3+A),16384*(i-128),(o-128)*2097152,128*(e-128);
        local G=N%128;
        local i=2097152*(N-N%128)+k+(P+h)+G;
        return 4,4+A,C,K,r,i;
    end;
end,ek=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=41 then
        if P<=40 then
            local k=(Z+N*A)%256;
            G[72](C,h,(G[47](K,G[97](e,i+h),k)));
            return 90,k,i,r;
        else
            local A=1+i;
            return 163,N,i,r;
        end;elseif P<=42 then
        local A,C,Z,h=G[97](e,i+3),16384*(r-128),2097152*(K-128),128*(o-128);
        local G,K=A%128,2097152*(A-A%128);
        A=h+G+(Z+(C+K));
        return 64,N,i+4,A;
    else
        local G=128*(i-128)+r;
        return 122,2+N,G,r;
    end;
end,H1=function(G,i,r,A,C,K,o,N)
    if A<=213 then
        if A<=212 then
            local Z,e,h,P=G[97](i,N+3),16384*(K-128),(o-128)*2097152,128*(C-128);
            local C,k=Z%128,(Z-Z%128)*2097152;
            Z=P+h+(k+e+C);
            return 44,r,N+4,Z,o;
        else
            local C=1+N;
            local Z=G[97](i,C);
            return not not(Z>=128)and 227 or 32,r,C,K,Z;
        end;elseif A<=214 then
        local A=128*(K-128)+i;
        return 118,r,N+2,A,o;
    else
        local r=1+N;
        local A,C,C=G[97](i,r),1+r,N+2;
        r=G[97](i,C);
        return not(r>=128)and 218 or 101,A,C,r,o;
    end;
end,[39]=buffer.writef32,[5]=type,eH=function(G,i,r,A,C,K,o,N,Z)
    if i<=236 then
        if i<=235 then
            local e,h=o+(K-128)*128,2+C;
            return 189,N[1],N[2],h,e,o,Z;
        else
            local e=C+1;
            return 194,N[1],N[2],e,K,o,Z;
        end;elseif i<=237 then
        local e=16384*(o-128);
        local h,P=(A-128)*128+e+Z,C+3;
        return 113,N[1],N[2],P,K,h,Z;elseif i<=238 then
        local i=16384*(K-128);
        local e,h=128*(o-128)+(i+A),3+C;
        return 166,N[1],N[2],h,e,o,Z;
    else
        local i=G[97](r,C+2);
        return not(128>i)and 125 or 119,N[1],N[2],C,K,o,i;
    end;
end,Bk=function(G,i,r,A,C,K,o,N,Z)
    if Z<=142 then
        if Z<=141 then
            local e,h,P,k=G[97](i,3+N),(o-128)*16384,2097152*(C-128),128*(A-128);
            local A,E=e%128,(e-e%128)*2097152;
            e=P+h+(A+E+k);
            return 72,K,r,N+4,e;
        else
            return not(117>=C)and 190 or 18,K,r,N,o;
        end;elseif Z<=143 then
        local A=(N-128)*128+i;
        return 180,K,2+r,A,o;
    else
        local A,C,Z,e=r+1,(83+K)%256,G[118](1),0;
        G[72](Z,e,(G[47](83,(C*69+79)%256,(G[97](i,e+A)))));
        return 138,not(23==G[97](Z,o)),r,N,o;
    end;
end,dH=function(G,i,r,A,C,K,o,N)
    if r<=240 then
        local Z=G[97](K,A+1);
        return not(128>Z)and 35 or 14,o[1],o[2],Z,N,i;elseif r<=241 then
        local r=G[97](K,A+2);
        return r<128 and 40 or 211,o[1],o[2],C,N,r;
    else
        local r=G[97](K,2+A);
        return 128>r and 238 or 51,o[1],o[2],C,r,i;
    end;
end,zH=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if E<=175 then
        if E<=174 then
            C[P]=i;
            C[C[4]]=r[1];
            return 1,162,k,r[1],r[2],P,Z,A;
        else
            C[P]=A;
            local z={};
            C[C[5]]=z;
            local V,_,a=G[37](N,Z),Z+4,1+0;
            local v=1-a;
            return 1,313,{k,nil,V+0,v,a},r[1],r[2],_,1,z;
        end;elseif E<=176 then
        P[N]=C[A];
        Z[0]=C[C[15]];
        i[0]=C[C[9]];
        G[15](e,K);
        G[15](P,K);
        G[15](Z,K);
        G[15](i,K);
        return 1,177,k,r[1],r[2],P,Z,A;elseif E<=177 then
        return 2;
    else
        local G,i=(A-128)*16384,(o-128)*128;
        local A,C=h+G+i,Z+3;
        return 1,189,k,r[1],r[2],P,C,A;
    end;
end,h=function(G,i,r,A,C,K,o,N,Z,e,h)
    if A<=20 then
        i[2]=i[1][7];
        local A,P=i[2][r],i[1][6];
        local r=A+1;
        A=G[97](P,r);
        return not(A<128)and 203 or 316,i[1],i[2],P,r,A,Z,e;
    else
        local G,r=16384*(e-128)+(128*(h-128)+o),3+Z;
        return 226,i[1],i[2],K,C,N,r,G;
    end;
end,i=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if e<=120 then
        local k,E,z,V=G[97](Z,3+P),16384*(C-128),(h-128)*2097152,(o-128)*128;
        local G,Z=k%128,2097152*(k-k%128);
        local h,k=V+z+E+(Z+G),P+4;
        return 37,K[1],K[2],N,A,k,h,o;elseif e<=121 then
        local G,Z=16384*(A-128),128*(P-128);
        local e,h=G+i+Z,N+3;
        return 284,K[1],K[2],h,e,P,C,o;
    else
        local G,i,Z=r[4],r[2],r[1];
        local e,h=G+i,i<=0;
        local G,i,k=not h,e>=Z,e<=Z;
        Z=h and i or G and k;
        r[4]=e;
        if Z then
            return 54,K[1],K[2],N,A,P,C,e;
        else
            return 222,K[1],K[2],N,A,P,C,o;
        end;
    end;
end,gH=function(G,i,r,A,C,K,o,N,Z,e)
    if i<=231 then
        if i<=230 then
            local h=A[A[9]];
            h[0]=A[A[8]];
            G[15](h,C);
            return 177,e[1],e[2],r,K,N;
        else
            A[K]=N;
            local A=G[97](o,r);
            return not not(A>=128)and 91 or 321,e[1],e[2],r,14,A;
        end;elseif i<=232 then
        local A,C=Z+128*(N-128),2+r;
        return 63,e[1],e[2],C,K,A;elseif i<=233 then
        local i=G[97](o,r+1);
        return not(128>i)and 259 or 283,e[1],e[2],r,i,N;
    else
        local G,i=128*(N-128)+Z,r+2;
        return 113,e[1],e[2],i,K,G;
    end;
end,[122]=tonumber,[15]=setmetatable,B=function(G,i,r,A,C,K,o,N,Z,e)
    if N<=133 then
        i[Z]=A;
        local i=G[97](o,K);
        return not(i>=128)and 15 or 80,r[1],r[2],e,C,11,i;
    else
        local G,i=128*(C-128)+Z,2+e;
        return 57,r[1],r[2],i,G,Z,A;
    end;
end,k=function(G,i,r,A,C,K,o,N)
    if N<=107 then
        local N=G[97](i,2+C);
        return not(128<=N)and 142 or 25,o[1],o[2],C,N;
    else
        local N,Z,e,h=G[97](i,3+C),16384*(A-128),(r-128)*2097152,(K-128)*128;
        local G=N%128;
        local i,r=e+(N-N%128)*2097152+(Z+G+h),4+C;
        return 53,o[1],o[2],r,i;
    end;
end,j=function(G,i,r,A,C,K,o,N,Z,e)
    if C<=1 then
        if C<=0 then
            local h=G[97](i,2+K);
            return not(h>=128)and 155 or 258,r[1],r[2],K,h,e,A;
        else
            local h=G[97](i,2+K);
            return not not(128<=h)and 136 or 27,r[1],r[2],K,Z,e,h;
        end;elseif C<=2 then
        local h=G[97](i,1+K);
        return not(h>=128)and 235 or 247,r[1],r[2],K,Z,h,A;elseif C<=3 then
        N[Z]=e;
        local C=G[97](i,K);
        return not(C>=128)and 45 or 266,r[1],r[2],K,3,C,A;
    else
        local G,i=16384*(e-128)+(o+128*(A-128)),3+K;
        return 212,r[1],r[2],i,Z,G,A;
    end;
end,y=function(G,i,r,A,C,K,o,N,Z)
    if Z<=117 then
        local e=G[97](K,1+C);
        return e<128 and 156 or 99,o[1],o[2],C,e,r;elseif Z<=118 then
        local Z=G[97](K,C+1);
        return not(Z>=128)and 328 or 285,o[1],o[2],C,A,Z;
    else
        local G=(r-128)*16384;
        local r,K=128*(i-128)+(N+G),3+C;
        return 103,o[1],o[2],K,A,r;
    end;
end,[21]=string.gmatch,Y1=function(G,G,i,r,A)
    if G<=191 then
        if G<=190 then
            return r~=132 and 127 or 85,r;
        else
            local C,K,o=i[1],i[5],i[3];
            local N,Z=C+K,K<=0;
            local K,e,h=not Z,N>=o,N<=o;
            C=Z and e or K and h;
            i[1]=N;
            if C then
                return 210,N;
            else
                return 93,r;
            end;
        end;elseif G<=192 then
        return not not(r<=172)and 88 or 209,r;
    else
        return not(92~=A)and 170 or 185,r;
    end;
end,X1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if K<=194 then
        return 189,P,Z+1,C,i;elseif K<=195 then
        local K,E,z,V=G[97](r,3+P),16384*(Z-128),2097152*(o-128),128*(N-128);
        local o=K%128;
        local _=E+((K-K%128)*2097152+z+(V+o));
        return 86,4+P,_,C,i;
    else
        h(e,C,k);
        local C,K=4,(A+i*r)%256;
        G[72](e,C,(G[47](G[97](N,P+C),K,Z)));
        C=5;
        local i=(K*r+A)%256;
        G[72](e,C,(G[47](i,G[97](N,P+C),Z)));
        return 111,P,Z,6,A+r*i;
    end;
end,Dk=function(G,i,r,A,C,K,o)
    if r<=71 then
        if r<=70 then
            return 130,i+1,A,C;
        else
            return 72,i,A,C+1;
        end;elseif r<=72 then
        return 138,A(i,K,C),A,C;
    else
        local r,N,Z,e=G[97](K,i+3),16384*(A-128),(C-128)*2097152,128*(o-128);
        local G,A=r%128,(r-r%128)*2097152;
        r=G+e+(Z+A+N);
        return 130,i+4,r,C;
    end;
end,[70]=string.byte,ck=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if i<=74 then
        local k=G[97](C,2+Z);
        return not not(128<=k)and 73 or 2,o,Z,K,C,k,A,h,P,N;elseif i<=75 then
        local i=(K-128)*16384;
        local k=128*(r-128)+i+C;
        return 86,o,3+Z,k,C,e,A,h,P,N;
    else
        local i,A,C,N,h=G[93],(Z+225)%256,G[118](r),r-1,1+0;
        local G=0-h;
        return 90,{nil,h,N+0,G,o},A,K,225,e,i,69,79,C;
    end;
end,[41]=buffer.len,AH=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=150 then
        local h,P=G[127](r),G[127](r);
        N[N[16]]=h;
        N[N[8]]=P;
        P=1+0;
        return 281,{P,1-P,C,nil,r+0},i[1],i[2],K,h,e;elseif o<=151 then
        local r=G[97](A,1+Z);
        return not not(r>=128)and 239 or 83,C,i[1],i[2],K,Z,r;
    else
        local r={[G.Pk]=function(A,K)
            local o,N,h,P,k,E,z,V,_,a,v,Y,W,p,T=G:Sk();
            local X,L,x,m,B,j,I,b,J,c,f,Q,s,R,D,w=N,h,A,K,P,k,E,z,V,_,a,v,Y,W,p,T;
            while o do
                if X<=118 then
                    if X<=58 then
                        if X<=28 then
                            if X<=13 then
                                if X<=6 then
                                    if X<=2 then
                                        X,B,j,I,c,f,Q,s,R,D,w=G:Yk(Q,B,D,I,c,J,w,f,j,R,s,X);
                                    else
                                        X,L,j,b,J,s=G:Xk(L,X,J,j,s,b,I,B);
                                    end;elseif X<=9 then
                                    X,j,I,b,J=G:hk(B,J,c,I,j,X,b);
                                else
                                    X,L,B,j,Q,s=G:Qk(X,s,c,I,Q,B,L,D,J,b,R,j,f);
                                end;elseif X<=20 then
                                if X<=16 then
                                    X,B,j=G:qk(B,b,c,j,X);
                                else
                                    X,L,B,j,I,c,f,Q,s=G:Uk(X,I,Q,B,J,f,b,c,s,L,j);
                                end;elseif X<=24 then
                                X,j,I,b=G:pk(B,X,j,J,b,I);
                            else
                                X,B,j,I,b=G:Hk(J,L,b,X,j,I,B);
                            end;elseif X<=43 then
                            if X<=35 then
                                if X<=31 then
                                    X,B,Q,s,R,D=G:Kk(f,R,Q,B,b,s,j,I,D,X,J,c);
                                else
                                    X,j,b,c,Q=G:fk(B,J,X,s,Q,f,j,c,b);
                                end;elseif X<=39 then
                                X,B,J,c,Q,s=G:gk(Q,f,R,c,B,J,j,b,D,s,X);
                            else
                                X,B,j,I=G:ek(j,I,f,s,b,c,B,Q,J,R,X);
                            end;elseif X<=50 then
                            X,L,B,j,I,b,J,c=G:dk(i,L,X,B,x,c,b,J,j,I,m);elseif X<=54 then
                            X,B,j,b,c=G:wk(c,J,X,I,B,j,b);elseif X<=56 then
                            X,B,j,Q,s,R,D=G:Fk(I,D,s,b,j,B,X,Q,R,J,c,f);
                        else
                            X,j,b,Q,s,R,D=G:bk(j,c,Q,J,b,R,s,X,D,B,f);
                        end;elseif X<=88 then
                        if X<=73 then
                            if X<=65 then
                                if X<=61 then
                                    X,L,B,f=G:sk(j,L,f,X,b,Q,B,J);
                                else
                                    X,L,B,b,J,c,f,Q,s=G:Jk(j,J,B,s,c,L,b,X,f,I,Q);
                                end;elseif X<=69 then
                                X,L,B,b,J,c,f,Q=G:Ok(D,j,w,R,X,Q,b,I,f,J,c,L,B,s);
                            else
                                X,B,j,I=G:Dk(B,X,j,I,b,J);
                            end;elseif X<=80 then
                            if X<=76 then
                                X,L,B,j,b,J,c,f,Q,s=G:ck(X,I,c,b,j,L,s,B,J,f,Q);
                            else
                                X,j,I,f=G:Lk(c,j,I,f,X,b,L,J);
                            end;elseif X<=84 then
                            X,B,j,J,c,f,Q,s,R,D,w=G:Ik(D,J,j,c,s,B,Q,X,f,R,b,w);
                        else
                            X,B,j,I,b,c,f,Q,s=G:lk(I,X,Q,s,j,b,c,B,J,f);
                        end;elseif X<=103 then
                        if X<=95 then
                            if X<=91 then
                                X,B,R=G:tk(c,D,s,I,Q,b,B,f,j,L,R,X,J);
                            else
                                X,L,B,j,I=G:mk(b,B,I,J,c,X,j,L);
                            end;elseif X<=99 then
                            X,B,j,b,Q,s,R=G:Nk(J,c,f,j,Q,b,B,R,s,I,X);
                        else
                            X,L,B,j,I,b,J=G:Zk(b,s,I,j,J,X,L,B,c);
                        end;elseif X<=110 then
                        if X<=106 then
                            X,B,j,c=G:ok(X,j,c,b,B,Q,I);elseif X<=108 then
                            X,Q,s,R,D=G:Ek(s,D,J,b,j,X,f,c,R,B,Q);
                        else
                            X,b,Q,s,R,D=G:kk(c,f,b,B,D,J,j,Q,s,X,R);
                        end;elseif X<=114 then
                        X,L,B,j,I=G:Gk(B,s,b,L,I,f,j,Q,c,J,X);
                    else
                        X,L,B,j,I,b,c,f=G:uk(R,J,X,c,I,f,B,L,j,D,b,Q,s);
                    end;elseif X<=178 then
                    if X<=148 then
                        if X<=133 then
                            if X<=125 then
                                if X<=121 then
                                    X,j,b,J,f=G:ak(j,I,J,b,f,X);
                                else
                                    X,B,c=G:yk(w,R,Q,b,f,B,s,I,c,D,J,L,X,j);
                                end;elseif X<=129 then
                                X,j,I,b,c=G:ik(J,j,X,I,c,b);
                            else
                                X,B,J,f,Q,s,R,D=G:Ck(D,b,X,B,Q,f,c,j,L,R,s,J);
                            end;elseif X<=140 then
                            X,L,B,j,b=G:rk(x,m,s,c,j,X,b,B,I,L,J,f);elseif X<=144 then
                            X,B,j,I,b=G:Bk(J,j,f,c,B,b,I,X);
                        else
                            X,L,B,j,I,R=G:vk(Q,c,J,R,I,f,L,b,j,s,X,B);
                        end;elseif X<=163 then
                        if X<=155 then
                            if X<=151 then
                                X,L,B=G:M1(f,X,L,c,B,Q,I,b,J,j);
                            else
                                X,j,I,J,Q,s,R,D=G:W1(X,Q,b,D,R,B,c,f,I,J,j,s);
                            end;elseif X<=159 then
                            if X<=157 then
                                X,B,j,I,c,f,Q,s,R,D,w=G:R1(j,B,J,w,X,Q,f,I,c,s);
                            else
                                X,B,j,I,J,c,f,Q,s,R=G:A1(c,b,Q,I,X,B,j,f,s,R,J);
                            end;
                        else
                            X,B,J,c=G:V1(B,c,X,b,J,I);
                        end;elseif X<=170 then
                        if X<=166 then
                            X,I,Q,s,R=G:x1(s,X,f,b,B,Q,j,D,J,I,R,c);
                        else
                            X,B,j,J,c,f,Q,s,R,D,w=G:_1(R,X,Q,c,w,B,J,s,D,f,b,I,j);
                        end;elseif X<=174 then
                        X,B,j,c=G:n1(D,b,s,f,I,Q,w,B,X,c,j,J,R);
                    else
                        X,L,j,I,b,J=G:T1(I,L,B,Q,b,J,j,X);
                    end;elseif X<=208 then
                    if X<=193 then
                        if X<=185 then
                            if X<=181 then
                                X,L,B,j,I,J,c,f,Q,s=G:z1(R,L,X,c,D,f,I,Q,j,J,b,s,B);elseif X<=183 then
                                X,B,j,b,J,c,f,Q,s,R,D,w=G:j1(J,f,Q,X,j,R,B,b,s,w,c,D);
                            else
                                X,B,j,b,J,c,f,Q,s,R=G:P1(J,R,Q,s,f,X,c,B,b,j);
                            end;elseif X<=189 then
                            X,j,I,b=G:S1(j,I,f,c,B,b,X,J);
                        else
                            X,c=G:Y1(X,L,c,J);
                        end;elseif X<=200 then
                        if X<=196 then
                            X,B,j,Q,s=G:X1(s,J,c,Q,X,I,b,j,f,R,B,D);
                        else
                            X,I,Q,s=G:h1(Q,J,j,I,D,R,f,c,s,B,w,b,X);
                        end;elseif X<=204 then
                        if X<=202 then
                            X,c,Q,s,R,D,w=G:Q1(j,R,f,c,D,w,Q,B,J,I,s,X,b);
                        else
                            X,b,c=G:q1(j,c,b,f,J,X);
                        end;
                    else
                        K,N,h,P=G:U1(J,b,j,w,X,f,c,D,B,Q,I,s,R);
                        if K==2 then
                            return B;elseif K==1 then
                            X,B,j=N,h,P;
                        end;
                    end;elseif X<=223 then
                    if X<=215 then
                        if X<=211 then
                            X,B,j,J,c,f,Q,s=G:p1(b,c,X,J,j,B,Q,I,f,s);
                        else
                            X,B,j,I,J=G:H1(b,B,X,c,I,J,j);
                        end;elseif X<=219 then
                        X,j,b,J,c=G:K1(c,X,j,f,b,J);elseif X<=221 then
                        X,B,j,I,c,f,Q,s,R,D,w=G:f1(c,Q,w,f,X,j,s,B,J,D,R);
                    else
                        X,j,b,J=G:g1(B,Q,b,j,c,X,J);
                    end;elseif X<=230 then
                    if X<=226 then
                        X,L,B,J,c=G:e1(B,J,Q,L,j,X,I,b,c);elseif X<=228 then
                        X,B,j,c=G:d1(I,b,J,X,j,c,B);
                    else
                        X,B,j,s=G:w1(b,X,B,s,j,L);
                    end;elseif X<=234 then
                    X,B,j,J,f=G:F1(Q,R,j,B,s,I,X,c,J,b,f,D);elseif X<=236 then
                    X,j,I,Q=G:b1(X,c,Q,b,J,L,I,j);
                else
                    X,B=G:s1(B,D,R,b,w,j,f,X,I,s,J,Q,c);
                end;
            end;
        end};
        i[1][4]=r;
        return 79,C,i[1],i[2],r,Z,e;
    end;
end,[109]=table.clear,[24]=error,[72]=buffer.writeu8,oH=function(G,i,r,A,C,K,o,N,Z)
    if Z<=305 then
        local e,h,P,k=G[97](r,3+o),(C-128)*16384,(K-128)*2097152,128*(i-128);
        local K=e%128;
        local E,z=h+(P+(e-e%128)*2097152)+(k+K),o+4;
        return 245,A[1],A[2],z,E,i;elseif Z<=306 then
        return not not(0~=N)and 223 or 140,A[1],A[2],o,C,i;
    else
        local i=G[97](r,2+o);
        return not(i<128)and 5 or 139,A[1],A[2],o,C,i;
    end;
end,n=function(G,i,r)
    local A={[1]=i};
    local C,K,o,N,Z,e,h,P,k,E,z,V,_,a=G:z(A);
    local v,Y=K,o;
    i=A[1];
    local K,o,W,p,T,X,L,x,m,B,j,I,b=A[2],r,N,Z,e,h,P,k,E,z,V,_,a;
    while C do
        if v<=163 then
            if v<=81 then
                if v<=40 then
                    if v<=19 then
                        if v<=9 then
                            if v<=4 then
                                v,i,K,X,m,B,j=G:j(x,A,j,v,X,I,p,m,B);
                                continue;elseif v<=6 then
                                v,i,K,X,B=G:P(v,A,I,X,B,j,x);
                                continue;
                            else
                                v,i,K,X,m,j=G:S(B,A,j,v,m,x,X);
                                continue;
                            end;elseif v<=14 then
                            v,i,K,X,L,B,j=G:Y(B,T,m,A,j,L,v,X,Y,x);
                            continue;
                        else
                            v,i,K,T,X,L,B,j=G:X(L,v,A,j,X,B,T,p,m,I,x);
                            continue;
                        end;elseif v<=29 then
                        if v<=24 then
                            if v<=21 then
                                v,i,K,W,p,T,X,m=G:h(A,o,v,p,W,j,T,X,m,B);
                                continue;
                            else
                                v,i,K,X,m,B=G:Q(X,I,m,j,B,v,A,x);
                                continue;
                            end;elseif v<=26 then
                            v,i,K,X,L,j=G:q(L,X,v,B,A,x,m,j);
                            continue;
                        else
                            v,i,K,X,L,m,B=G:U(m,B,j,L,I,X,p,x,A,v,T);
                            continue;
                        end;elseif v<=34 then
                        v,i,K,X,B,j=G:p(X,v,j,x,A,B,m,I);
                        continue;elseif v<=37 then
                        v,i,K,p,T,L,m,B=G:H(x,v,A,L,p,T,X,m,B);
                        continue;
                    else
                        v,i,K,X,L,B,j=G:K(X,p,b,j,B,m,I,A,x,L,v);
                        continue;
                    end;elseif v<=60 then
                    if v<=50 then
                        if v<=45 then
                            v,i,K,X,B=G:f(B,x,m,X,A,j,v);
                            continue;
                        else
                            v,i,K,X,m=G:g(T,x,m,L,B,W,A,X,v,j,o);
                            continue;
                        end;elseif v<=55 then
                        if v<=52 then
                            v,i,K,X,m=G:e(x,B,m,A,j,v,X);
                            continue;
                        else
                            v,Y,i,K,X,m,j=G:d(j,x,p,m,A,I,v,B,b,Y,X,L);
                            continue;
                        end;
                    else
                        v,i,K,X,L,B=G:w(x,X,L,T,p,B,A,m,v,j,I);
                        continue;
                    end;elseif v<=70 then
                    if v<=65 then
                        v,i,K,o,X,L,m,B,j=G:F(T,W,m,x,o,A,B,p,v,j,X,L);
                        continue;elseif v<=67 then
                        v,i,K,X,m,I=G:b(v,j,X,x,I,A,B,m);
                        continue;
                    else
                        v,i,K,X,B=G:s(B,X,A,v,j,x,I);
                        continue;
                    end;elseif v<=75 then
                    v,i,K,X,L,B,j=G:J(B,j,v,X,A,L,x);
                    continue;elseif v<=78 then
                    v,Y,i,K,o,p,T,X,L,m=G:O(x,B,j,T,Y,X,o,L,v,p,m,A);
                    continue;
                else
                    v,i,K,T,X,j=G:D(T,p,A,x,v,X,L,j);
                    continue;
                end;elseif v<=122 then
                if v<=101 then
                    if v<=91 then
                        if v<=86 then
                            if v<=83 then
                                v,i,K,X,m,B=G:c(j,m,A,v,x,X,B);
                                continue;
                            else
                                v,i,K,W,T,X,L,x,m,B=G:L(X,x,A,v,p,W,B,L,m,j,T);
                                continue;
                            end;elseif v<=88 then
                            v,i,K,X,m,B=G:I(Y,A,B,m,v,X);
                            continue;
                        else
                            v,i,K,m,B,j=G:l(v,B,m,X,j,T,x,A);
                            continue;
                        end;elseif v<=96 then
                        if v<=93 then
                            v,i,K,m,B=G:t(A,v,m,X,x);
                            continue;
                        else
                            v,i,K,X,L,m,j=G:m(L,x,v,m,X,j,A,B);
                            continue;
                        end;elseif v<=98 then
                        v,i,K,T,X,B=G:N(x,I,T,B,j,A,X,v);
                        continue;
                    else
                        v,Y,i,K,X,m,B=G:Z(x,A,L,p,B,v,X,j,m,Y);
                        continue;
                    end;elseif v<=111 then
                    if v<=106 then
                        if v<=103 then
                            v,Y,i,K,T,X,m,B=G:o(x,p,T,B,A,X,m,Y,v);
                            continue;
                        else
                            v,Y,i,K,X,m,B=G:E(v,x,L,m,j,A,p,B,Y,X);
                            continue;
                        end;elseif v<=108 then
                        v,i,K,X,B=G:k(x,j,B,X,I,A,v);
                        continue;
                    else
                        v,i,K,p,T,X,m=G:G(x,m,v,T,A,W,B,L,p,X);
                        continue;
                    end;elseif v<=116 then
                    if v<=113 then
                        v,i,K,m,B=G:u(X,A,m,x,T,v,B,p);
                        continue;
                    else
                        v,i,K,T,X,I=G:a(A,X,L,x,v,T,I,m);
                        continue;
                    end;elseif v<=119 then
                    v,i,K,X,m,B=G:y(j,B,m,X,x,A,I,v);
                    continue;
                else
                    v,i,K,p,T,X,m,j=G:i(L,Y,T,m,A,j,p,x,v,B,X);
                    continue;
                end;elseif v<=142 then
                if v<=132 then
                    if v<=127 then
                        v,i,K,T,X,L,B,I=G:C(L,A,j,X,I,v,T,B,x,p);
                        continue;
                    else
                        v,i,K,T,X,L,B=G:r(m,T,X,B,j,L,A,v,I);
                        continue;
                    end;elseif v<=137 then
                    if v<=134 then
                        v,i,K,T,L,m,B=G:B(p,A,B,L,X,x,v,m,T);
                        continue;
                    else
                        v,i,K,X,m,B,b=G:v(b,j,m,v,x,X,A,B);
                        continue;
                    end;
                else
                    v,i,K,X,L,m,B=G:MH(X,I,A,v,B,T,x,L,m,j);
                    continue;
                end;elseif v<=152 then
                if v<=147 then
                    v,i,K,T,X,L,j,I=G:WH(v<=144,B,v,X,A,m,T,j,x,L,I);
                    continue;elseif v<=149 then
                    v,i,K,m,I=G:RH(X,I,A,v,x,Y,m);
                    continue;
                else
                    v,Y,i,K,o,X,j=G:AH(A,L,x,Y,o,v,p,X,j);
                    continue;
                end;elseif v<=157 then
                v,i,K,T,X,L,I=G:VH(W,p,L,X,x,v,A,m,T,I);
                continue;
            else
                v,Y,i,K,T,X,L,m=G:xH(T,B,m,v,Y,L,A,x,X);
                continue;
            end;elseif v<=245 then
            if v<=204 then
                if v<=183 then
                    if v<=173 then
                        if v<=168 then
                            v,Y,i,K,T,X,L,m,j=G:_H(m,B,v,v<=165,A,T,p,Y,X,x,j,L,o);
                            continue;elseif v<=170 then
                            v,i,K,X,B,I=G:nH(B,j,x,X,v,I,A);
                            continue;
                        else
                            v,Y,i,K,T,m=G:TH(B,A,x,m,X,L,j,Y,v,T);
                            continue;
                        end;elseif v<=178 then
                        h,V,E,z,P,k,r,e=G:zH(L,A,m,p,o,B,x,X,W,j,T,Y,v);
                        if h==1 then
                            v,Y,i,K,T,X,m=V,E,z,P,k,r,e;
                            continue;elseif h==2 then
                            return p;
                        end;
                    else
                        v,i,K,T,X,m,B,I=G:jH(T,B,j,A,X,v,m,I,x);
                        continue;
                    end;elseif v<=193 then
                    if v<=188 then
                        v,Y,i,K,X,B,j=G:PH(X,x,I,j,Y,A,B,v);
                        continue;
                    else
                        v,i,K,T,X,L,m,B,I=G:SH(I,L,p,A,B,v,x,m,T,X);
                        continue;
                    end;elseif v<=198 then
                    if v<=195 then
                        v,i,K,T,L,m=G:YH(T,A,x,L,X,B,v,m,p);
                        continue;
                    else
                        v,i,K,X,m,I=G:XH(T,X,I,A,x,v,B,m,j);
                        continue;
                    end;elseif v<=201 then
                    v,i,K,X,L,B=G:hH(v,x,B,j,A,X,L);
                    continue;
                else
                    v,i,K,X,L=G:QH(p,X,x,W,A,Y,L,v);
                    continue;
                end;elseif v<=224 then
                if v<=214 then
                    if v<=209 then
                        v,i,K,X,L,B,I=G:qH(X,m,B,I,v,x,j,L,A);
                        continue;elseif v<=211 then
                        v,i,K,X,j=G:UH(b,v,x,I,X,j,A);
                        continue;
                    else
                        v,i,K,o,m,B=G:pH(X,B,A,o,x,v,p,m);
                        continue;
                    end;elseif v<=219 then
                    v,i,K,X,m,I=G:HH(m,X,x,v,I,B,A);
                    continue;
                else
                    v,Y,i,K,T,X,L,m,j=G:KH(T,m,v,x,A,L,B,X,Y,p,j);
                    continue;
                end;elseif v<=234 then
                if v<=229 then
                    v,i,K,T,X,L,m,B,j=G:fH(T,X,B,p,m,x,j,v,L,A);
                    continue;
                else
                    v,i,K,X,m,B=G:gH(v,X,p,o,m,x,B,j,A);
                    continue;
                end;elseif v<=239 then
                v,i,K,X,m,B,I=G:eH(v,x,j,X,m,B,A,I);
                continue;elseif v<=242 then
                v,i,K,m,j,b=G:dH(b,v,X,m,x,A,j);
                continue;
            else
                v,i,K,X,m,B=G:wH(m,B,p,T,v,x,A,X);
                continue;
            end;elseif v<=286 then
            if v<=265 then
                if v<=255 then
                    if v<=250 then
                        v,i,K,X,m,B,j=G:FH(j,v,X,I,m,A,x,B);
                        continue;
                    else
                        v,i,K,T,X,m,B=G:bH(A,T,j,I,B,v,x,m,p,X);
                        continue;
                    end;elseif v<=260 then
                    v,i,K,T,X,m,B,j=G:sH(I,m,B,L,x,X,v,j,A,T);
                    continue;
                else
                    v,i,K,T,X,L,m,B,j=G:JH(B,X,j,x,A,T,L,p,m,v);
                    continue;
                end;elseif v<=275 then
                if v<=270 then
                    v,Y,i,K,T,X,m,B,j=G:OH(x,Y,B,v,j,A,m,T,X);
                    continue;
                else
                    v,i,K,T,X,L,m,B,j=G:DH(T,m,X,j,I,L,A,x,B,p,v);
                    continue;
                end;elseif v<=280 then
                if v<=277 then
                    v,i,K,T,X,L,m=G:cH(L,v,X,x,p,m,T,A);
                    continue;
                else
                    v,i,K,T,X,L,B=G:LH(x,j,B,A,L,I,v,p,T,X,m);
                    continue;
                end;elseif v<=283 then
                v,i,K,X,L,m,B=G:IH(A,L,X,B,j,v,Y,m);
                continue;
            else
                v,Y,i,K,o,T,X,L,x,j=G:lH(T,x,j,L,X,A,v,Y,o);
                continue;
            end;elseif v<=307 then
            if v<=296 then
                if v<=291 then
                    v,i,K,T,X,L,m=G:tH(L,T,A,v,X,j,B,p,m);
                    continue;
                else
                    v,i,K,X,B,I=G:mH(x,B,m,T,A,v,j,L,X,I);
                    continue;
                end;elseif v<=301 then
                v,Y,i,K,T,X,L,m,j=G:NH(b,X,L,p,Y,m,x,v,j,T,B,A,I);
                continue;elseif v<=304 then
                v,i,K,X,L,m,B=G:ZH(p,j,x,B,X,m,v,I,A,L);
                continue;
            else
                v,i,K,X,B,I=G:oH(I,x,A,B,j,X,T,v);
                continue;
            end;elseif v<=317 then
            if v<=312 then
                v,i,K,X,L,m,B=G:EH(p,L,B,A,X,v,x,m);
                continue;
            else
                v,i,K,p,X,B=G:kH(v,p,Y,X,B,A,j);
                continue;
            end;elseif v<=322 then
            v,i,K,T,X,L,B,j=G:GH(v,X,L,p,m,A,v<=319,x,B,T,j,I);
            continue;
        else
            v,i,K,T,X,L,m,j=G:uH(X,L,m,T,x,v,A,B,j);
            continue;
        end;
        i,K=A[1],A[2];
    end;
    A[2]=K;
    A[1]=i;
end,lH=function(G,i,r,A,C,K,o,N,Z,e)
    if N<=284 then
        local h,P,k,E=(e+223)%256,G[118](i),i-1,1+0;
        return 149,{Z,nil,E,0-E,k+0},o[1],o[2],h,223,69,79,P,A;elseif N<=285 then
        local N=G[97](r,2+K);
        return 128>N and 48 or 67,Z,o[1],o[2],e,i,K,C,r,N;
    else
        local G=1+K;
        return 168,Z,o[1],o[2],e,i,G,C,r,A;
    end;
end,OH=function(G,i,r,A,C,K,o,N,Z,e)
    if C<=267 then
        if C<=266 then
            local h=G[97](i,1+e);
            return not(128<=h)and 85 or 153,r,o[1],o[2],Z,e,N,A,h;
        else
            local h=G[97](i,e+1);
            return not(128>h)and 144 or 50,r,o[1],o[2],Z,e,N,h,K;
        end;elseif C<=268 then
        local G,i=128*(A-128)+K,Z+2;
        return 18,r,o[1],o[2],i,e,N,G,K;elseif C<=269 then
        local G,i=A+(N-128)*128,2+e;
        return 226,r,o[1],o[2],Z,i,G,A,K;
    else
        return 100,r[3],o[1],o[2],Z,e,N,A,K;
    end;
end,EH=function(G,i,r,A,C,K,o,N,Z)
    if o<=309 then
        if o<=308 then
            local e=K+1;
            return 166,C[1],C[2],e,r,Z,A;
        else
            local e,h=128*(Z-128)+A,K+2;
            return 304,C[1],C[2],h,r,e,A;
        end;elseif o<=310 then
        local e=K+1;
        return 294,C[1],C[2],e,r,Z,A;elseif o<=311 then
        i[Z]=A;
        local o,Z=i[6],G[97](N,K);
        return not not(128<=Z)and 227 or 6,C[1],C[2],K,r,o,Z;
    else
        local i=G[97](N,K);
        return not(i<128)and 105 or 200,C[1],C[2],K,12,i,A;
    end;
end,N=function(G,i,r,A,C,K,o,N,Z)
    if Z<=97 then
        local Z,e,h,P=G[97](i,3+N),(C-128)*16384,2097152*(K-128),(r-128)*128;
        local G,i=Z%128,(Z-Z%128)*2097152;
        local r,K=P+G+(h+(i+e)),N+4;
        return 274,o[1],o[2],A,K,r;
    else
        local G=A+1;
        return 28,o[1],o[2],G,N,C;
    end;
end,rk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if o<=136 then
        if o<=134 then
            return 138,h[4],k,K,N;elseif o<=135 then
            local k,E,z=h[3],C(A),e+K;
            local A=G[97](P,z);
            return 128>A and 126 or 37,k,E,z,A;
        else
            return not(K<2147483648)and 167 or 116,h,Z,K,N;
        end;elseif o<=138 then
        if o<=137 then
            return 150,h,Z,1,N;
        else
            i[r]=Z;
            return 205,h,Z,K,N;
        end;elseif o<=139 then
        local G,i=128*(N-128)+P,2+K;
        return 147,h,Z,K,G;
    else
        local G,i=(N-128)*16384,128*(C-128);
        local r,A=G+P+i,K+3;
        return 147,h,Z,K,r;
    end;
end,Gk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=112 then
        if P<=111 then
            local k=r%256;
            G[72](o,Z,(G[47](G[97](A,Z+i),N,k)));
            local r,E=7,(h*k+e)%256;
            G[72](o,r,(G[47](G[97](A,r+i),N,E)));
            return 138,C,G[54](G[64](o,K),(G[64](o,4))),N,K;
        else
            return 138,C[2],N,N,K;
        end;elseif P<=113 then
        local r=h+(K-128)*128;
        return 44,C,i,N+2,r;
    else
        local r=G[97](Z,2);
        return not(128>r)and 104 or 173,C,i,N,r;
    end;
end,K1=function(G,i,r,A,C,K,o)
    if r<=217 then
        if r<=216 then
            local N,Z,e,h=G[97](K,A+3),(o-128)*16384,2097152*(i-128),128*(C-128);
            local C=N%128;
            local P=(N-N%128)*2097152+(h+(C+Z))+e;
            return 69,4+A,K,P,i;
        else
            local C=G[97](o,A+1);
            return C<128 and 175 or 54,A,C,o,i;
        end;elseif r<=218 then
        return 44,1+A,K,o,i;
    else
        local i=G[97](A,K+1);
        return i<128 and 9 or 60,A,K,o,i;
    end;
end,_H=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if C then
        if A<=164 then
            local C,z=r+(i-128)*128,e+2;
            return 17,Z,K[1],K[2],o,z,k,C,P;
        else
            local r=G[97](h,2+o);
            return not(r>=128)and 181 or 173,Z,K[1],K[2],o,e,k,i,r;
        end;elseif A<=166 then
        N[k]=i;
        local r=G[97](h,e);
        return r<128 and 302 or 43,Z,K[1],K[2],o,e,8,r,P;elseif A<=167 then
        local r,A=N[N[11]],N[N[14]];
        r[0]=N[N[9]];
        A[0]=N[N[12]];
        G[15](r,E);
        G[15](A,E);
        return 177,Z,K[1],K[2],o,e,k,i,P;
    else
        local r,A=G[127](o),G[127](o);
        N[N[8]]=r;
        N[N[9]]=A;
        A=1+0;
        return 202,{nil,1-A,A,Z,o+0},K[1],K[2],r,e,k,i,P;
    end;
end,[100]=function(G,i,r,r,A,A)
    local A,C,K;
    local o,N,Z,e,h,P,k,E,z,V,_,a,v,Y,W,p,T,X,L,x,m,B,j,I,b,J,c,f,Q,s,R,D,w,O,U,H,d,y,n,l,F,q=G[23],G[127],G[77],G[78],G[82],G[107],G[47],G[66],G[43],G.zk,G.aH,G[57],G[68],G[16],G.T,G[116],G[53],G[97],G[72],G[10],G[56],G._k,G.jk,2;
    while true do
        if I<=0 then
            b=r[q];
            J=r[r[l]];
            c=r[r[H]];
            f=r[r[d]];
            Q=r[r[O]];
            s=r[r[U]];
            R=r[r[y]];
            D=r[r[F]];
            w=r[r[n]];
            I,O=1,function(...)
                local M,t;
                local u,S,g,GR=c;
                local c,iR,rR,AR,CR,KR,oR,NR,ZR,eR,hR,PR,kR,ER,zR,VR,_R,aR,vR,YR,WR,pR,TR=b,J,o(),N(u),p,W,z,e,h,P,k,E,V,_,a,v,Y,T,X,L,x,m,B;
                local o,N,e,h,P=Z(function(...)
                    local Z,k,E,z,V,_,a,v;
                    if iR==243 then
                        while true do
                            local Y=C[c];
                            if Y>=65 then
                                if Y<98 then
                                    if Y>=81 then
                                        if Y>=89 then
                                            if Y<93 then
                                                if Y<91 then
                                                    if Y==90 then
                                                        AR[w[c]]=AR[K[c]]*R[c];
                                                    else
                                                        i[w[c]][Q[c]]=R[c];
                                                    end;elseif Y==92 then
                                                    AR[w[c]](AR[K[c]],AR[D[c]]);
                                                else
                                                    AR[K[c]]=AR[D[c]][f[c]];
                                                end;elseif Y>=95 then
                                                if Y<96 then
                                                    AR[K[c]]=AR[D[c]]==w[c];elseif Y~=97 then
                                                    AR[D[c]]=AR[w[c]]<=K[c];
                                                else
                                                    AR[D[c]](AR[w[c]]);
                                                end;elseif Y==94 then
                                                AR[w[c]]=AR[K[c]]>D[c];
                                            else
                                                AR[w[c]]=NR(AR[K[c]](AR[D[c]]));
                                            end;elseif Y>=85 then
                                            if Y>=87 then
                                                if Y~=88 then
                                                    AR[K[c]](f[c]);
                                                else
                                                    AR[D[c]]=AR[w[c]]+K[c];
                                                end;elseif Y~=86 then
                                                AR[D[c]]=AR[w[c]]*AR[K[c]];
                                            else
                                                local W,p=AR[w[c]],AR[K[c]];
                                                if W~=p then
                                                    c=D[c];
                                                end;
                                            end;elseif Y>=83 then
                                            if Y~=84 then
                                                AR[D[c]]=AR[K[c]]~=f[c];
                                            else
                                                AR[D[c]]=w[c];
                                            end;elseif Y~=82 then
                                            AR[w[c]][Q[c]]=R[c];
                                        else
                                            AR[K[c]]={};
                                        end;elseif Y<73 then
                                        if Y<69 then
                                            if Y<67 then
                                                if Y~=66 then
                                                    local W,p=AR[D[c]],f[c];
                                                    if W<p then
                                                        c=K[c];
                                                    end;
                                                else
                                                    E,_,Z=D[c],{...},w[c];
                                                    ZR(_,1,E-1,Z,AR);
                                                    AR[Z+E-1]=NR(eR(E,...));
                                                end;elseif Y~=68 then
                                                local W,p=AR[K[c]],w[c];
                                                if W<=p then
                                                    c=D[c];
                                                end;
                                            else
                                                AR[D[c]]=f[c];
                                            end;elseif Y<71 then
                                            if Y==70 then
                                                AR[K[c]]=AR[D[c]]-w[c];
                                            else
                                                AR[K[c]]=AR[D[c]]/AR[w[c]];
                                            end;elseif Y==72 then
                                            AR[w[c]]=AR[K[c]]>=AR[D[c]];
                                        else
                                            AR[K[c]]=AR[w[c]][D[c]];
                                        end;elseif Y>=77 then
                                        if Y<79 then
                                            if Y==78 then
                                                local W,p=AR[K[c]],AR[w[c]];
                                                if W<p then
                                                    c=D[c];
                                                end;
                                            else
                                                local W=K[c]<=AR[w[c]];
                                                if not W then
                                                    c=D[c];
                                                end;
                                            end;elseif Y~=80 then
                                            E=K[c]+1;
                                            for W=1,D[c],1 do
                                                _=PR(hR(w[c],W),127);
                                                w[E]=hR(w[E],_);
                                                K[E]=hR(K[E],_);
                                                D[E]=hR(D[E],_);
                                                C[E]=hR(C[E],_);
                                                E+=1;
                                            end;
                                            C[c]=120;
                                        else
                                            AR[D[c]]=AR[w[c]]<=AR[K[c]];
                                        end;elseif Y>=75 then
                                        if Y==76 then
                                            AR[K[c]]=f[c]..AR[D[c]];
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,ER,NR(AR[K[c]]);
                                        end;elseif Y==74 then
                                        i[w[c]][AR[K[c]]]=AR[D[c]];
                                    else
                                        E,_,Z=D[c],w[c],K[c];
                                        v=Z<2097152 and 7 or 14;
                                        V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                        local W,p,T=w,c,G:nk(_);
                                        W[p]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,T)+(G:Tk(2147483648,3)+G:Tk(2147483647,(_R((hR(T,3)))))));
                                        local X,L,x,m=K,c,G:nk(V),G:nk(k);
                                        X[L]=G:nk(hR(x,125)+G:Tk(1203205060,4294967295)+(G:Tk(3091762236,m)+G:Tk(3091762236,(_R(m)))));
                                        p,m,W,L=D,c,G:nk(E),G:nk(Z);
                                        p[m]=G:nk(hR(W,60)+G:Tk(1789244356,4294967295)+(G:Tk(2505722940,L)+G:Tk(2505722940,(_R(L)))));
                                        x,T,X,W=C,c,G:nk(k),G:nk(_);
                                        x[T]=G:nk(hR(X,81)+G:Tk(614947989,4294967295)+(G:Tk(3680019307,W)+G:Tk(3680019307,(_R(W)))));
                                        c-=1;
                                    end;elseif Y>=114 then
                                    if Y<122 then
                                        if Y<118 then
                                            if Y<116 then
                                                if Y~=115 then
                                                    AR[D[c]][AR[w[c]]]=Q[c];
                                                else
                                                    AR[K[c]]=D[c]+AR[w[c]];
                                                end;elseif Y~=117 then
                                                AR[w[c]]=NR(AR[D[c]]());
                                            else
                                                local W=g;
                                                if W then
                                                    for p in oR,W,nil do
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return ER,ER,K[c],NR(AR[D[c]]);
                                            end;elseif Y>=120 then
                                            if not(Y~=121)then
                                                local W,p=AR[D[c]],AR[K[c]];
                                                if W==p then
                                                    c=w[c];
                                                end;
                                            end;elseif Y~=119 then
                                            E,_,Z=w[c],D[c],K[c];
                                            v=E<16384 and 7 or(E<2097152 and 14 or 21);
                                            V,k=PR(E,zR(1,v)-1),VR(E,v);
                                            local W,p,T,X=w,c,G:nk(V),G:nk(E);
                                            W[p]=G:nk(hR(T,7)+G:Tk(316357146,4294967295)+(G:Tk(3978610150,X)+G:Tk(3978610150,(_R(X)))));
                                            X,T,p=K,c,G:nk(Z);
                                            X[T]=G:nk(hR(p,115)+G:Tk(206288842,4294967295)+(G:Tk(4088678454,p)+G:Tk(4088678454,(_R(p)))));
                                            T,p,X,W=D,c,G:nk(_),G:nk(k);
                                            T[p]=G:nk(hR(X,113)+G:Tk(1032730560,4294967295)+(G:Tk(3262236736,W)+G:Tk(3262236736,(_R(W)))));
                                            p,T,X,W=C,c,c,G:nk(k);
                                            local L=G:nk(X);
                                            p[T]=G:nk(hR(W,30)+G:Tk(372279231,4294967295)+(G:Tk(3922688065,L)+G:Tk(3922688065,(_R(L)))));
                                            c-=1;
                                        else
                                            local W=AR[D[c]]<w[c];
                                            if not W then
                                                c=K[c];
                                            end;
                                        end;elseif Y<126 then
                                        if Y<124 then
                                            if Y==123 then
                                                AR[w[c]]=AR[K[c]][AR[D[c]]];
                                            else
                                                AR[D[c]]=w[c]/AR[K[c]];
                                            end;elseif Y==125 then
                                            AR[K[c]]=AR[w[c]]();
                                        else
                                            E,_,Z=K[c],D[c],w[c];
                                            v,V=AR[E],E+_;
                                            k=AR[V];
                                            ZR(AR,E+1,V-1,Z+1,v);
                                            ZR(k,1,k[KR],Z+_,v);
                                        end;elseif Y<128 then
                                        if Y==127 then
                                            AR[K[c]]=#AR[D[c]];
                                        else
                                            AR[D[c]]=AR[K[c]]<AR[w[c]];
                                        end;elseif Y<129 then
                                        AR[K[c]]=AR[w[c]](AR[D[c]]);elseif Y~=130 then
                                        E=i[K[c]];
                                        E[3][E[5]]=AR[D[c]];
                                    else
                                        E,_,Z=D[c],w[c],K[c];
                                        v=E<16384 and 7 or(E<2097152 and 14 or 21);
                                        V,k=PR(E,zR(1,v)-1),VR(E,v);
                                        local W,p,T,X=w,c,G:nk(_),G:nk(E);
                                        W[p]=G:nk(hR(T,5)+G:Tk(632990116,4294967295)+(G:Tk(3661977180,X)+G:Tk(3661977180,(_R(X)))));
                                        p,T,W,X=K,c,G:nk(Z),G:nk(V);
                                        p[T]=G:nk(hR(W,82)+G:Tk(639901756,4294967295)+(G:Tk(3655065540,X)+G:Tk(3655065540,(_R(X)))));
                                        X,W,p=D,c,G:nk(V);
                                        X[W]=G:nk(hR(p,52)+G:Tk(1786489735,4294967295)+(G:Tk(2508477561,p)+G:Tk(2508477561,(_R(p)))));
                                        T,W,X=C,c,G:nk(k);
                                        T[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,X)+(G:Tk(2147483648,15)+G:Tk(2147483647,(_R((hR(X,15)))))));
                                        c-=1;
                                    end;elseif Y<106 then
                                    if Y<102 then
                                        if Y<100 then
                                            if Y==99 then
                                                E,_,Z=w[c],D[c],K[c];
                                                v=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                                V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                local W,p,T=w,c,G:nk(E);
                                                W[p]=G:nk(G:Tk(1433646033,T)+G:Tk(1433646033,118)+(G:Tk(1427675230,(PR(118,T)))+G:Tk(2861321264,(hR(T,118)))));
                                                local p,X,L,x=K,c,G:nk(V),G:nk(v);
                                                p[X]=G:nk(hR(L,19)+G:Tk(633244705,4294967295)+(G:Tk(3661722591,x)+G:Tk(3661722591,(_R(x)))));
                                                p,T,W=D,c,G:nk(_);
                                                p[T]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,W)+(G:Tk(2147483648,114)+G:Tk(2147483647,(_R((hR(W,114)))))));
                                                W,X,p=C,c,G:nk(k);
                                                W[X]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,p)+(G:Tk(2147483648,9)+G:Tk(2147483647,(_R((hR(p,9)))))));
                                                c-=1;
                                            else
                                                AR[D[c]][AR[w[c]]]=AR[K[c]];
                                            end;elseif Y~=101 then
                                            AR[D[c]]=AR[K[c]]==AR[w[c]];
                                        else
                                            t=S[8];
                                            GR=S[5];
                                            M=S[7];
                                            S=S[9];
                                        end;elseif Y>=104 then
                                        if Y~=105 then
                                            E,_,Z=w[c],K[c],D[c];
                                            v=E+_;
                                            AR[E]=NR(AR[E](CR(AR,E+1,v)));
                                        else
                                            local W,p=AR[D[c]],Q[c];
                                            if W==p then
                                                c=w[c];
                                            end;
                                        end;elseif Y==103 then
                                        local W=g;
                                        if W then
                                            for p in oR,W,nil do
                                                if W then
                                                    local T=W[p];
                                                    if T then
                                                        T[3]=T;
                                                        T[4]=AR[p];
                                                        T[5]=4;
                                                        W[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return kR,kR;
                                    else
                                        E,_,Z=K[c],w[c],D[c];
                                        v=_<2097152 and 7 or 14;
                                        V,k=PR(_,zR(1,v)-1),VR(_,v);
                                        local W,p,T,X=w,c,G:nk(V),G:nk(_);
                                        W[p]=G:nk(hR(T,60)+G:Tk(706049060,4294967295)+(G:Tk(3588918236,X)+G:Tk(3588918236,(_R(X)))));
                                        X,W,T=K,c,G:nk(E);
                                        X[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,T)+(G:Tk(2147483648,116)+G:Tk(2147483647,(_R((hR(T,116)))))));
                                        D[c]=G:nk(hR(G:nk(Z),39)+G:Tk(122598497,4294967295)+(G:Tk(4172368799,39)+G:Tk(4172368799,(_R(39)))));
                                        C[c]=G:nk(hR(G:nk(k),119)+G:Tk(1575500905,4294967295)+(G:Tk(2719466391,119)+G:Tk(2719466391,(_R(119)))));
                                        c-=1;
                                    end;elseif Y>=110 then
                                    if Y<112 then
                                        if Y==111 then
                                            E=i[K[c]];
                                            E[3][E[5]][R[c]]=AR[w[c]];
                                        else
                                            E=i[D[c]];
                                            E[3][E[5]][Q[c]]=w[c];
                                        end;elseif Y~=113 then
                                        AR[D[c]]=AR[w[c]]+AR[K[c]];
                                    else
                                        E,_,Z=w[c],D[c],K[c];
                                        v,V,k=E+Z-1,E+_,NR(AR[E](CR(AR,E+1,E+_)));
                                        ZR(k,1,Z,E,AR);
                                    end;elseif Y>=108 then
                                    if Y~=109 then
                                        local W,p=f[c],AR[D[c]];
                                        if W<=p then
                                            c=K[c];
                                        end;
                                    else
                                        i[w[c]][Q[c]]=AR[D[c]];
                                    end;elseif Y==107 then
                                    E,_,Z,v=w[c],t();
                                    if _ then
                                        AR[E+1]=Z;
                                        AR[E+2]=v;
                                        c=D[c];
                                    end;
                                else
                                    E,_={...},K[c];
                                    ZR(E,1,w[c],_,AR);
                                end;elseif Y>=32 then
                                if Y<48 then
                                    if Y<40 then
                                        if Y<36 then
                                            if Y<34 then
                                                if Y~=33 then
                                                    AR[D[c]]=AR[w[c]];
                                                else
                                                    E=i[w[c]];
                                                    AR[K[c]]=E[3][E[5]];
                                                end;elseif Y==35 then
                                                AR[D[c]]=NR(AR[K[c]](CR(AR[w[c]],1,AR[w[c]][KR])));
                                            else
                                                E,_,Z=D[c],K[c],w[c];
                                                v=E<2097152 and 7 or 14;
                                                V,k=PR(E,zR(1,v)-1),VR(E,v);
                                                local W,p,T=w,c,G:nk(Z);
                                                W[p]=G:nk(G:Tk(3360380904,T)+G:Tk(3360380904,81)+(G:Tk(1869172784,(aR(81,T)))+G:Tk(3360380905,(hR(T,81)))));
                                                W,p,T=K,c,G:nk(_);
                                                W[p]=G:nk(G:Tk(1160763089,T)+G:Tk(1160763089,35)+(G:Tk(1973441118,(PR(35,T)))+G:Tk(3134204208,(hR(T,35)))));
                                                p,T,W=D,c,G:nk(V);
                                                p[T]=G:nk(G:Tk(807355517,W)+G:Tk(807355517,59)+(G:Tk(2680256262,(PR(W,59)))+G:Tk(3487611780,(hR(W,59)))));
                                                W,p,T=C,c,G:nk(k);
                                                W[p]=G:nk(G:Tk(20760715,T)+G:Tk(20760715,68)+(G:Tk(4253445866,(aR(T,68)))+G:Tk(20760716,(hR(T,68)))));
                                                c-=1;
                                            end;elseif Y<38 then
                                            if Y==37 then
                                                local W,p,T=r,D[c],K[c];
                                                local X=W[W[4]];
                                                W=X[7];
                                                local L=hR(W[p],494377466);
                                                W[p]=L;
                                                p,W=X[6],L+1;
                                                L=vR(p,W);
                                                local x,m;
                                                if L<128 then
                                                    x,m=L,W+1;
                                                else
                                                    X=vR(p,W+1);
                                                    if X<128 then
                                                        x,m=(L-128)*128+X,W+2;
                                                    else
                                                        local B=vR(p,W+2);
                                                        if B<128 then
                                                            x,m=(L-128)*16384+(X-128)*128+B,W+3;
                                                        else
                                                            local b=vR(p,W+3);
                                                            x,m=(L-128)*16384+(X-128)*2097152+(B-128)*128+b%128+(b-b%128)*2097152,W+4;
                                                        end;
                                                    end;
                                                end;
                                                for W=m,m+x-1,1 do
                                                    YR(p,W,(hR(vR(p,W),T)));
                                                end;
                                                D[c],K[c],w[c],C[c]=18,30,89,120;
                                            else
                                                iR=D[c];
                                                c=K[c]+1;
                                                break;
                                            end;elseif Y==39 then
                                            E=f[c];
                                            local W,p,T=Q[c],i,g;
                                            local X=W and#W/2 or 0;
                                            local L,x=X>0 and{};
                                            if L then
                                                x=T;
                                                for m=1,X,1 do
                                                    local X=(m-1)*2;
                                                    local B,b=W[X+1],W[X+2];
                                                    if B==3 then
                                                        x=if not x then{}else x;
                                                        local W,X=x[b];
                                                        if not W then
                                                            W={[3]=AR,[5]=b};
                                                            x[b]=W;
                                                            X=W;
                                                        else
                                                            X=W;
                                                        end;
                                                        L[m]=X;elseif B==0 then
                                                        L[m]=AR[b];elseif B==2 then
                                                        L[m]={[3]=AR,[5]=b};elseif B==1 then
                                                        L[m]=p[b];
                                                    end;
                                                end;
                                            else
                                                x=T;
                                            end;
                                            g=x;
                                            Z=G[E[E[2]]](G,L,nil,E);
                                            WR(Z,rR);
                                            AR[D[c]]=Z;
                                            _=L;
                                        else
                                            AR[w[c]]=AR[D[c]](Q[c]);
                                        end;elseif Y<44 then
                                        if Y<42 then
                                            if Y~=41 then
                                                E=D[c];
                                                _,Z,v=AR[E],AR[E+1],AR[E+2];
                                                AR[E]=_(Z,v);
                                            else
                                                AR[K[c]](AR[w[c]],R[c]);
                                            end;elseif Y~=43 then
                                            AR[w[c]]=i[K[c]][R[c]];
                                        else
                                            AR[w[c]]=not AR[D[c]];
                                        end;elseif Y>=46 then
                                        if Y==47 then
                                            AR[K[c]](f[c],AR[D[c]]);
                                        else
                                            E=i[D[c]];
                                            E[3][E[5]][Q[c]]=f[c];
                                        end;elseif Y~=45 then
                                        E=i[w[c]];
                                        E[3][E[5]][AR[D[c]]]=AR[K[c]];
                                    else
                                        c=D[c];
                                    end;elseif Y>=56 then
                                    if Y<60 then
                                        if Y<58 then
                                            if Y~=57 then
                                                AR[w[c]]=i[K[c]][AR[D[c]]];
                                            else
                                                AR[w[c]][Q[c]]=D[c];
                                            end;elseif Y==59 then
                                            S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                            E,_=D[c],pR(TR);
                                            _(G,AR[E],AR[E+1],AR[E+2]);
                                            t=_;
                                            c=K[c];
                                        else
                                            AR[D[c]]=AR[w[c]]-AR[K[c]];
                                        end;elseif Y>=62 then
                                        if Y>=63 then
                                            if Y==64 then
                                                E,_,Z=K[c],D[c],w[c];
                                                v=E+_;
                                                V=AR[v];
                                                k=V.n;
                                                a=_+k-1;
                                                V[KR]=a;
                                                ZR(V,1,k,_,V);
                                                ZR(AR,E+1,v-1,1,V);
                                                AR[E]=NR(AR[E](CR(V,1,V[KR])));
                                            else
                                                AR[K[c]]=AR[w[c]]<D[c];
                                            end;
                                        else
                                            c=AR[w[c]];
                                        end;elseif Y~=61 then
                                        AR[D[c]][Q[c]]=AR[w[c]];
                                    else
                                        E=i[D[c]];
                                        AR[K[c]]=E[3][E[5]][f[c]];
                                    end;elseif Y<52 then
                                    if Y>=50 then
                                        if Y==51 then
                                            local W=K[c]<AR[D[c]];
                                            if not W then
                                                c=w[c];
                                            end;
                                        else
                                            AR[w[c]]=AR[D[c]]%K[c];
                                        end;elseif Y==49 then
                                        local W=g;
                                        if W then
                                            for p in oR,W,nil do
                                                if W then
                                                    local T=W[p];
                                                    if T then
                                                        T[3]=T;
                                                        T[4]=AR[p];
                                                        T[5]=4;
                                                        W[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return ER,ER,D[c],NR();
                                    else
                                        AR[D[c]]=AR[w[c]]~=AR[K[c]];
                                    end;elseif Y>=54 then
                                    if Y==55 then
                                        local W,p=K[c],AR[D[c]];
                                        if W<=p then
                                            c=w[c];
                                        end;
                                    else
                                        AR[K[c]]=w[c]*AR[D[c]];
                                    end;elseif Y==53 then
                                    local W=g;
                                    if W then
                                        for p in oR,W,nil do
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return kR,ER,NR(AR[K[c]],AR[D[c]]);
                                else
                                    AR[D[c]]=-AR[K[c]];
                                end;elseif Y<16 then
                                if Y>=8 then
                                    if Y>=12 then
                                        if Y>=14 then
                                            if Y~=15 then
                                                local W=g;
                                                if W then
                                                    for p in oR,W,nil do
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return true,ER,K[c],NR(AR[w[c]],R[c]);
                                            else
                                                AR[K[c]]=i[w[c]];
                                            end;elseif Y~=13 then
                                            AR[D[c]]=AR[w[c]]>=K[c];
                                        else
                                            local W,p=AR[D[c]],AR[w[c]];
                                            if W<=p then
                                                c=K[c];
                                            end;
                                        end;elseif Y>=10 then
                                        if Y~=11 then
                                            AR[D[c]]=AR[K[c]]>AR[w[c]];
                                        else
                                            AR[K[c]]=AR[D[c]]>=f[c];
                                        end;elseif Y==9 then
                                        AR[K[c]]();
                                    else
                                        E,_=K[c],AR[D[c]];
                                        AR[E+1]=_;
                                        AR[E]=_[f[c]];
                                    end;elseif Y<4 then
                                    if Y<2 then
                                        if Y==1 then
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return ER,ER,D[c],NR(AR[K[c]],AR[w[c]]);
                                        else
                                            E,_,Z=w[c],D[c],K[c];
                                            v=AR[E];
                                            ZR(AR,E+1,E+_,Z+1,v);
                                        end;elseif Y~=3 then
                                        local W,p=AR[K[c]],f[c];
                                        if W~=p then
                                            c=D[c];
                                        end;
                                    else
                                        local W=AR[w[c]]<AR[D[c]];
                                        if not W then
                                            c=K[c];
                                        end;
                                    end;elseif Y>=6 then
                                    if Y==7 then
                                        local W=AR[w[c]]<=AR[D[c]];
                                        if not W then
                                            c=K[c];
                                        end;
                                    else
                                        AR[w[c]]=AR[D[c]]..Q[c];
                                    end;elseif Y==5 then
                                    i[w[c]][AR[D[c]]]=Q[c];
                                else
                                    E=i[w[c]];
                                    E[3][E[5]]=R[c];
                                end;elseif Y>=24 then
                                if Y<28 then
                                    if Y>=26 then
                                        if Y==27 then
                                            local W,p=w[c],AR[D[c]];
                                            if W<p then
                                                c=K[c];
                                            end;
                                        else
                                            AR[D[c]]=AR[w[c]]==Q[c];
                                        end;elseif Y~=25 then
                                        AR[K[c]]=AR[w[c]]..AR[D[c]];
                                    else
                                        E,_,Z=K[c],D[c],w[c];
                                        v,V=E+Z-1,E+_;
                                        k=AR[V];
                                        a=k[KR];
                                        k[KR]=_+a-1;
                                        ZR(k,1,a,_,k);
                                        ZR(AR,E+1,V-1,1,k);
                                        z=NR(AR[E](CR(k,1,k[KR])));
                                        ZR(z,1,Z,E,AR);
                                    end;elseif Y>=30 then
                                    if Y~=31 then
                                        AR[K[c]]=AR[D[c]](CR(AR[w[c]],1,AR[w[c]][KR]));
                                    else
                                        AR[w[c]]=rR[R[c]];
                                    end;elseif Y==29 then
                                    AR[D[c]](CR(AR[w[c]],1,AR[w[c]][KR]));
                                else
                                    local W=K[c];
                                    AR[W],AR[D[c]]=AR[w[c]]();
                                end;elseif Y>=20 then
                                if Y<22 then
                                    if Y~=21 then
                                        local W,p=g,K[c];
                                        if W then
                                            local T=W[p];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[p];
                                                T[5]=4;
                                                W[p]=nil;
                                            end;
                                        end;
                                    else
                                        c=if AR[w[c]]then K[c]else D[c];
                                    end;elseif Y~=23 then
                                    AR[K[c]]=AR[w[c]]<R[c];
                                else
                                    AR[w[c]]=AR[K[c]]+R[c];
                                end;elseif Y>=18 then
                                if Y==19 then
                                    E=i[w[c]];
                                    AR[K[c]]=E[3][E[5]][AR[D[c]]];
                                else
                                    S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                    E=K[c];
                                    M=AR[E+2]+0;
                                    GR=AR[E+1]+0;
                                    t=AR[E]-M;
                                    c=D[c];
                                end;elseif Y~=17 then
                                t+=M;
                                E=if M<=0 then t>=GR else t<=GR;
                                if E then
                                    AR[K[c]]=t;
                                    c=D[c];
                                end;
                            else
                                E=K[c];
                                Z=E+D[c];
                                local Y=g;
                                if Y then
                                    for W in oR,Y,nil do
                                        if Y then
                                            local p=Y[W];
                                            if p then
                                                p[3]=p;
                                                p[4]=AR[W];
                                                p[5]=4;
                                                Y[W]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return ER,kR,E,Z;
                            end;
                            c+=1;
                        end;
                    end;
                    if iR==60 then
                        while true do
                            local Y=K[c];
                            if Y<69 then
                                if Y>=34 then
                                    if Y<51 then
                                        if Y>=42 then
                                            if Y<46 then
                                                if Y<44 then
                                                    if Y==43 then
                                                        AR[C[c]]=AR[D[c]]<=w[c];
                                                    else
                                                        AR[w[c]]=AR[C[c]]/AR[D[c]];
                                                    end;elseif Y~=45 then
                                                    AR[w[c]]=AR[C[c]];
                                                else
                                                    E=i[D[c]];
                                                    E[3][E[5]][AR[w[c]]]=AR[C[c]];
                                                end;elseif Y<48 then
                                                if Y~=47 then
                                                    local W,p=AR[C[c]],AR[D[c]];
                                                    if W==p then
                                                        c=w[c];
                                                    end;
                                                else
                                                    E=C[c];
                                                    Z=E+D[c];
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return ER,kR,E,Z;
                                                end;elseif Y<49 then
                                                AR[C[c]]=AR[w[c]](AR[D[c]]);elseif Y==50 then
                                                local W,p=AR[D[c]],C[c];
                                                if W~=p then
                                                    c=w[c];
                                                end;
                                            else
                                                AR[C[c]]=AR[D[c]]<w[c];
                                            end;elseif Y<38 then
                                            if Y<36 then
                                                if Y~=35 then
                                                    E,_,Z=w[c],C[c],D[c];
                                                    v=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                                    V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                    local W,p,T=C,c,G:nk(_);
                                                    W[p]=G:nk(G:Tk(18463080,T)+G:Tk(18463080,112)+(G:Tk(4258041136,(aR(T,112)))+G:Tk(18463081,(hR(T,112)))));
                                                    p,T,W=w,c,G:nk(E);
                                                    p[T]=G:nk(G:Tk(1329630438,W)+G:Tk(1329630438,58)+(G:Tk(1635706420,(aR(W,58)))+G:Tk(1329630439,(hR(W,58)))));
                                                    local p,X,L,x=D,c,G:nk(V),G:nk(_);
                                                    p[X]=G:nk(hR(L,84)+G:Tk(168852625,4294967295)+(G:Tk(4126114671,x)+G:Tk(4126114671,(_R(x)))));
                                                    X,x,T,W=K,c,G:nk(k),G:nk(E);
                                                    X[x]=G:nk(hR(T,24)+G:Tk(661007747,4294967295)+(G:Tk(3633959549,W)+G:Tk(3633959549,(_R(W)))));
                                                    c-=1;
                                                else
                                                    E=i[D[c]];
                                                    E[3][E[5]]=s[c];
                                                end;elseif Y~=37 then
                                                local W,p=w[c],AR[C[c]];
                                                if W<p then
                                                    c=D[c];
                                                end;
                                            else
                                                local W,p=AR[C[c]],AR[w[c]];
                                                if W<p then
                                                    c=D[c];
                                                end;
                                            end;elseif Y>=40 then
                                            if Y~=41 then
                                                c=AR[w[c]];
                                            else
                                                E,_=C[c],AR[w[c]];
                                                AR[E+1]=_;
                                                AR[E]=_[R[c]];
                                            end;elseif Y~=39 then
                                            c=if AR[w[c]]then C[c]else D[c];
                                        else
                                            AR[w[c]]=AR[D[c]][C[c]];
                                        end;elseif Y<60 then
                                        if Y>=55 then
                                            if Y<57 then
                                                if Y==56 then
                                                    i[C[c]][AR[w[c]]]=R[c];
                                                else
                                                    AR[D[c]]=s[c]..AR[w[c]];
                                                end;elseif Y<58 then
                                                AR[C[c]]=AR[w[c]]>=R[c];elseif Y~=59 then
                                                local W=g;
                                                if W then
                                                    for p in oR,W,nil do
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return ER,ER,C[c],NR(AR[w[c]]);
                                            else
                                                local W,p=R[c],AR[C[c]];
                                                if W<=p then
                                                    c=w[c];
                                                end;
                                            end;elseif Y>=53 then
                                            if Y~=54 then
                                                E,_,Z=C[c],w[c],D[c];
                                                v=_<2097152 and 7 or 14;
                                                V,k=PR(_,zR(1,v)-1),VR(_,v);
                                                C[c]=G:nk(hR(G:nk(E),22)+G:Tk(1259930205,4294967295)+(G:Tk(3035037091,22)+G:Tk(3035037091,(_R(22)))));
                                                local W,p,T,X=w,c,c,G:nk(V);
                                                local L=G:nk(T);
                                                W[p]=G:nk(hR(X,104)+G:Tk(1124401786,4294967295)+(G:Tk(3170565510,L)+G:Tk(3170565510,(_R(L)))));
                                                X,T,p,W=D,c,G:nk(Z),G:nk(_);
                                                X[T]=G:nk(hR(p,36)+G:Tk(99244146,4294967295)+(G:Tk(4195723150,W)+G:Tk(4195723150,(_R(W)))));
                                                T,p,X,L=K,c,c,G:nk(k);
                                                W=G:nk(X);
                                                T[p]=G:nk(hR(L,101)+G:Tk(191710706,4294967295)+(G:Tk(4103256590,W)+G:Tk(4103256590,(_R(W)))));
                                                c-=1;
                                            else
                                                AR[w[c]]=rR[s[c]];
                                            end;elseif Y==52 then
                                            local W,p=g,w[c];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                            W,p=g,w[c+1];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                            p,W=g,w[c+2];
                                            if p then
                                                local T=p[W];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[W];
                                                    T[5]=4;
                                                    p[W]=nil;
                                                end;
                                            end;
                                            c+=2;
                                        else
                                            AR[D[c]]=AR[C[c]]~=AR[w[c]];
                                        end;elseif Y<64 then
                                        if Y<62 then
                                            if Y==61 then
                                                AR[C[c]]=i[D[c]];
                                            else
                                                AR[D[c]]={};
                                            end;elseif Y==63 then
                                            i[w[c]][R[c]]=s[c];
                                        else
                                            local W,p=w[c],AR[C[c]];
                                            if W<=p then
                                                c=D[c];
                                            end;
                                        end;elseif Y<66 then
                                        if Y~=65 then
                                            AR[w[c]]=AR[C[c]]+R[c];
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,ER,NR(AR[D[c]]);
                                        end;elseif Y>=67 then
                                        if Y==68 then
                                            E=i[w[c]];
                                            E[3][E[5]]=AR[C[c]];
                                        else
                                            E,_,Z=w[c],C[c],D[c];
                                            v=_<2097152 and 7 or 14;
                                            V,k=PR(_,zR(1,v)-1),VR(_,v);
                                            local W,p,T=C,c,G:nk(V);
                                            W[p]=G:nk(G:Tk(100681092,T)+G:Tk(100681092,0)+(G:Tk(4093605112,(PR(0,T)))+G:Tk(4194286205,(hR(T,0)))));
                                            T,W,p=w,c,G:nk(E);
                                            T[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,p)+(G:Tk(2147483648,52)+G:Tk(2147483647,(_R((hR(p,52)))))));
                                            local p,T,X,L=D,c,G:nk(Z),G:nk(V);
                                            p[T]=G:nk(hR(X,15)+G:Tk(2076453404,4294967295)+(G:Tk(2218513892,L)+G:Tk(2218513892,(_R(L)))));
                                            L,p,W=K,c,G:nk(k);
                                            L[p]=G:nk(G:Tk(2797804294,W)+G:Tk(2797804294,12)+(G:Tk(2994326004,(PR(W,12)))+G:Tk(1497163003,(hR(W,12)))));
                                            c-=1;
                                        end;
                                    else
                                        iR=C[c];
                                        c=w[c]+1;
                                        break;
                                    end;elseif Y<17 then
                                    if Y>=8 then
                                        if Y<12 then
                                            if Y<10 then
                                                if Y~=9 then
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return ER,ER,C[c],NR(f[c],CR(AR[D[c]],1,AR[D[c]][KR]));
                                                else
                                                    E=C[c];
                                                    _,Z,v,V=AR[E],AR[E+1],AR[E+2],AR[E+3];
                                                    AR[E]=_(Z,v,V);
                                                end;elseif Y==11 then
                                                AR[C[c]][R[c]]=w[c];
                                            else
                                                AR[D[c]]=i[w[c]][s[c]];
                                            end;elseif Y>=14 then
                                            if Y>=15 then
                                                if Y==16 then
                                                    AR[D[c]][f[c]]=s[c];
                                                else
                                                    AR[w[c]]=AR[C[c]][R[c]];
                                                end;
                                            else
                                                AR[C[c]][AR[D[c]]]=AR[w[c]];
                                            end;elseif Y~=13 then
                                            AR[C[c]](AR[D[c]],AR[w[c]]);
                                        else
                                            E=i[w[c]];
                                            E[3][E[5]][AR[C[c]]]=R[c];
                                        end;elseif Y<4 then
                                        if Y<2 then
                                            if Y~=1 then
                                                S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                                E,_=w[c],pR(TR);
                                                _(G,AR[E],AR[E+1],AR[E+2]);
                                                t=_;
                                                c=D[c];
                                            else
                                                AR[D[c]]=AR[C[c]]>=AR[w[c]];
                                            end;elseif Y==3 then
                                            local W,p=AR[D[c]],C[c];
                                            if W<=p then
                                                c=w[c];
                                            end;
                                        else
                                            local W,p=g,w[c];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                        end;elseif Y>=6 then
                                        if Y~=7 then
                                            E,_,Z,v=C[c],t();
                                            if _ then
                                                AR[E+1]=Z;
                                                AR[E+2]=v;
                                                c=w[c];
                                            end;
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,kR;
                                        end;elseif Y~=5 then
                                        AR[C[c]]=AR[D[c]]-w[c];
                                    else
                                        AR[D[c]]=AR[C[c]]%w[c];
                                    end;elseif Y>=25 then
                                    if Y>=29 then
                                        if Y>=31 then
                                            if Y>=32 then
                                                if Y==33 then
                                                    AR[D[c]]=NR(AR[w[c]](AR[C[c]]));
                                                else
                                                    AR[C[c]](AR[D[c]]);
                                                end;
                                            else
                                                rR[f[c]]=AR[D[c]];
                                            end;elseif Y~=30 then
                                            AR[D[c]]=AR[C[c]]>w[c];
                                        else
                                            local W,p=AR[w[c]],AR[C[c]];
                                            if W<=p then
                                                c=D[c];
                                            end;
                                        end;elseif Y<27 then
                                        if Y~=26 then
                                            E=i[w[c]];
                                            E[3][E[5]][R[c]]=C[c];
                                        else
                                            i[w[c]][s[c]]=AR[D[c]];
                                        end;elseif Y~=28 then
                                        AR[w[c]]=#AR[C[c]];
                                    else
                                        E,_,Z=C[c],D[c],w[c];
                                        v,V=E+Z-1,E+_;
                                        k=AR[V];
                                        a=k[KR];
                                        k[KR]=_+a-1;
                                        ZR(k,1,a,_,k);
                                        ZR(AR,E+1,V-1,1,k);
                                        z=NR(AR[E](CR(k,1,k[KR])));
                                        ZR(z,1,Z,E,AR);
                                    end;elseif Y<21 then
                                    if Y>=19 then
                                        if Y~=20 then
                                            E=i[C[c]];
                                            AR[D[c]]=E[3][E[5]][AR[w[c]]];
                                        else
                                            local W=R[c]<AR[C[c]];
                                            if not W then
                                                c=w[c];
                                            end;
                                        end;elseif Y~=18 then
                                        E,_,Z=D[c],w[c],C[c];
                                        v=E+_;
                                        AR[E]=NR(AR[E](CR(AR,E+1,v)));
                                    else
                                        AR[w[c]]=AR[C[c]]();
                                    end;elseif Y>=23 then
                                    if Y~=24 then
                                        AR[w[c]](CR(AR[D[c]],1,AR[D[c]][KR]));
                                    else
                                        AR[C[c]]=AR[w[c]]*AR[D[c]];
                                    end;elseif Y==22 then
                                    AR[C[c]]=AR[D[c]]==AR[w[c]];
                                else
                                    AR[w[c]]=AR[D[c]][AR[C[c]]];
                                end;elseif Y<103 then
                                if Y>=86 then
                                    if Y>=94 then
                                        if Y>=98 then
                                            if Y>=100 then
                                                if Y>=101 then
                                                    if Y~=102 then
                                                        AR[w[c]]=NR(AR[D[c]]());
                                                    else
                                                        AR[C[c]]=AR[w[c]]<=AR[D[c]];
                                                    end;
                                                else
                                                    local W=s[c]<=AR[D[c]];
                                                    if not W then
                                                        c=w[c];
                                                    end;
                                                end;elseif Y==99 then
                                                AR[C[c]](AR[w[c]],R[c]);
                                            else
                                                AR[w[c]]=C[c]+AR[D[c]];
                                            end;elseif Y<96 then
                                            if Y~=95 then
                                                AR[C[c]]=f[c];
                                            else
                                                AR[C[c]](R[c],AR[w[c]]);
                                            end;elseif Y~=97 then
                                            AR[C[c]]=AR[D[c]](f[c]);
                                        else
                                            local W=AR[D[c]]<=AR[C[c]];
                                            if not W then
                                                c=w[c];
                                            end;
                                        end;elseif Y<90 then
                                        if Y>=88 then
                                            if Y==89 then
                                                E=w[c]+1;
                                                for W=1,D[c],1 do
                                                    _=PR(hR(C[c],W),127);
                                                    C[E]=hR(C[E],_);
                                                    w[E]=hR(w[E],_);
                                                    D[E]=hR(D[E],_);
                                                    K[E]=hR(K[E],_);
                                                    E+=1;
                                                end;
                                                K[c]=114;
                                            else
                                                AR[D[c]]=C[c]*AR[w[c]];
                                            end;elseif Y==87 then
                                            AR[w[c]]=AR[C[c]](CR(AR[D[c]],1,AR[D[c]][KR]));
                                        else
                                            AR[C[c]]=AR[D[c]]~=f[c];
                                        end;elseif Y>=92 then
                                        if Y~=93 then
                                            AR[w[c]]=AR[C[c]];
                                            AR[C[c+1]]=D[c+1];
                                            c+=1;
                                        else
                                            AR[w[c]]=not AR[C[c]];
                                        end;elseif Y~=91 then
                                        E,_,Z=w[c],D[c],C[c];
                                        v=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                        V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                        local W,p,T=C,c,G:nk(V);
                                        W[p]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,T)+(G:Tk(2147483648,79)+G:Tk(2147483647,(_R((hR(T,79)))))));
                                        local X,L,x,m=w,c,c,G:nk(E);
                                        p=G:nk(x);
                                        X[L]=G:nk(hR(m,51)+G:Tk(39885683,4294967295)+(G:Tk(4255081613,p)+G:Tk(4255081613,(_R(p)))));
                                        p,T,X,W=D,c,G:nk(_),G:nk(V);
                                        p[T]=G:nk(hR(X,87)+G:Tk(1391092067,4294967295)+(G:Tk(2903875229,W)+G:Tk(2903875229,(_R(W)))));
                                        X,W,x=K,c,G:nk(k);
                                        X[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,x)+(G:Tk(2147483648,58)+G:Tk(2147483647,(_R((hR(x,58)))))));
                                        c-=1;
                                    else
                                        AR[D[c]]=AR[C[c]]>=w[c];
                                    end;elseif Y<77 then
                                    if Y>=73 then
                                        if Y<75 then
                                            if Y==74 then
                                                local W,p=AR[w[c]],R[c];
                                                if W==p then
                                                    c=C[c];
                                                end;
                                            else
                                                AR[D[c]](s[c],CR(AR[w[c]],1,AR[w[c]].n));
                                            end;elseif Y~=76 then
                                            local W,p,T=r,C[c],w[c];
                                            local X=W[W[4]];
                                            W=X[7];
                                            local L=hR(W[p],494377466);
                                            W[p]=L;
                                            W,p=X[6],L+1;
                                            X=vR(W,p);
                                            local x,m;
                                            if X<128 then
                                                x,m=X,p+1;
                                            else
                                                L=vR(W,p+1);
                                                if L<128 then
                                                    x,m=(X-128)*128+L,p+2;
                                                else
                                                    local B=vR(W,p+2);
                                                    if B<128 then
                                                        x,m=(X-128)*16384+(L-128)*128+B,p+3;
                                                    else
                                                        local b=vR(W,p+3);
                                                        x,m=(X-128)*16384+(L-128)*2097152+(B-128)*128+b%128+(b-b%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            for p=m,m+x-1,1 do
                                                YR(W,p,(hR(vR(W,p),T)));
                                            end;
                                            C[c],w[c],D[c],K[c]=58,5,12,114;
                                        else
                                            AR[D[c]]=AR[w[c]]+AR[C[c]];
                                        end;elseif Y<71 then
                                        if Y~=70 then
                                            AR[w[c]]=AR[D[c]]+C[c];
                                        else
                                            AR[w[c]](AR[D[c]],CR(AR[C[c]],1,AR[C[c]][KR]));
                                        end;elseif Y==72 then
                                        AR[D[c]][AR[w[c]]]=s[c];
                                    else
                                        AR[w[c]]=D[c]-AR[C[c]];
                                    end;elseif Y>=81 then
                                    if Y<83 then
                                        if Y==82 then
                                            AR[w[c]][R[c]]=AR[C[c]];
                                        else
                                            AR[D[c]]=AR[w[c]]==C[c];
                                        end;elseif Y<84 then
                                        E=w[c];
                                        _,Z,v=AR[E],AR[E+1],AR[E+2];
                                        AR[E]=_(Z,v);elseif Y==85 then
                                        t=S[8];
                                        GR=S[5];
                                        M=S[7];
                                        S=S[9];
                                    else
                                        E=i[D[c]];
                                        E[3][E[5]][f[c]]=AR[C[c]];
                                    end;elseif Y<79 then
                                    if Y~=78 then
                                        local W=C[c];
                                        AR[W],AR[w[c]]=AR[D[c]]();
                                    else
                                        AR[w[c]]=AR[D[c]]<AR[C[c]];
                                    end;elseif Y==80 then
                                    AR[D[c]]=-AR[w[c]];
                                else
                                    AR[w[c]]=AR[C[c]]>AR[D[c]];
                                end;elseif Y<120 then
                                if Y>=111 then
                                    if Y>=115 then
                                        if Y<117 then
                                            if Y==116 then
                                                AR[D[c]]();
                                            else
                                                AR[C[c]]=AR[w[c]]<R[c];
                                            end;elseif Y>=118 then
                                            if Y~=119 then
                                                E,_,Z=D[c],w[c],C[c];
                                                v,V,k=E+Z-1,E+_,NR(AR[E](CR(AR,E+1,E+_)));
                                                ZR(k,1,Z,E,AR);
                                            else
                                                local W=g;
                                                if W then
                                                    for p in oR,W,nil do
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return kR,ER,NR(AR[C[c]],CR(AR[w[c]],1,AR[w[c]][KR]));
                                            end;
                                        else
                                            AR[w[c]](R[c],s[c]);
                                        end;elseif Y>=113 then
                                        if not(Y==114)then
                                            E,_,Z=D[c],w[c],C[c];
                                            v=_<16384 and 7 or(_<2097152 and 14 or 21);
                                            V,k=PR(_,zR(1,v)-1),VR(_,v);
                                            local W,p,T,X=C,c,G:nk(Z),G:nk(V);
                                            W[p]=G:nk(hR(T,60)+G:Tk(2515884546,4294967295)+(G:Tk(1779082750,X)+G:Tk(1779082750,(_R(X)))));
                                            T,X,W,p=w,c,G:nk(V),G:nk(v);
                                            T[X]=G:nk(hR(W,55)+G:Tk(1378935687,4294967295)+(G:Tk(2916031609,p)+G:Tk(2916031609,(_R(p)))));
                                            p,W,T=D,c,G:nk(E);
                                            p[W]=G:nk(hR(T,108)+G:Tk(325635753,4294967295)+(G:Tk(3969331543,T)+G:Tk(3969331543,(_R(T)))));
                                            X,T,p=K,c,G:nk(k);
                                            X[T]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,p)+(G:Tk(2147483648,55)+G:Tk(2147483647,(_R((hR(p,55)))))));
                                            c-=1;
                                        end;elseif Y~=112 then
                                        AR[w[c]]=AR[C[c]]~=D[c];
                                    else
                                        E=i[w[c]];
                                        AR[C[c]]=E[3][E[5]][R[c]];
                                    end;elseif Y<107 then
                                    if Y>=105 then
                                        if Y==106 then
                                            AR[w[c]]=AR[D[c]]..s[c];
                                        else
                                            AR[w[c]]=AR[D[c]]*s[c];
                                        end;elseif Y~=104 then
                                        c=D[c];
                                    else
                                        AR[C[c]](R[c]);
                                    end;elseif Y<109 then
                                    if Y==108 then
                                        E,_,Z=w[c],C[c],D[c];
                                        v,V=AR[E],E+_;
                                        k=AR[V];
                                        ZR(AR,E+1,V-1,Z+1,v);
                                        ZR(k,1,k[KR],Z+_,v);
                                    else
                                        local W,p=g,w[c];
                                        if W then
                                            local T=W[p];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[p];
                                                T[5]=4;
                                                W[p]=nil;
                                            end;
                                        end;
                                        p,W=g,w[c+1];
                                        if p then
                                            local T=p[W];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[W];
                                                T[5]=4;
                                                p[W]=nil;
                                            end;
                                        end;
                                        W,p=g,w[c+2];
                                        if W then
                                            local T=W[p];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[p];
                                                T[5]=4;
                                                W[p]=nil;
                                            end;
                                        end;
                                        p,W=g,w[c+3];
                                        if p then
                                            local T=p[W];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[W];
                                                T[5]=4;
                                                p[W]=nil;
                                            end;
                                        end;
                                        c+=3;
                                    end;elseif Y==110 then
                                    AR[D[c]]=i[w[c]][AR[C[c]]];
                                else
                                    local W,p=AR[C[c]],AR[w[c]];
                                    if W~=p then
                                        c=D[c];
                                    end;
                                end;elseif Y<129 then
                                if Y>=124 then
                                    if Y<126 then
                                        if Y==125 then
                                            E=i[D[c]];
                                            E[3][E[5]][f[c]]=s[c];
                                        else
                                            local W=AR[w[c]]<D[c];
                                            if not W then
                                                c=C[c];
                                            end;
                                        end;elseif Y>=127 then
                                        if Y~=128 then
                                            i[w[c]][AR[C[c]]]=AR[D[c]];
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,ER,NR(s[c]);
                                        end;
                                    else
                                        AR[w[c]]=AR[D[c]]==s[c];
                                    end;elseif Y<122 then
                                    if Y==121 then
                                        AR[D[c]]=AR[w[c]]<=s[c];
                                    else
                                        t+=M;
                                        E=if M<=0 then t>=GR else t<=GR;
                                        if E then
                                            AR[C[c]]=t;
                                            c=D[c];
                                        end;
                                    end;elseif Y==123 then
                                    E=i[D[c]];
                                    AR[w[c]]=E[3][E[5]];
                                else
                                    local W=AR[w[c]]<AR[C[c]];
                                    if not W then
                                        c=D[c];
                                    end;
                                end;elseif Y>=133 then
                                if Y>=135 then
                                    if Y>=136 then
                                        if Y==137 then
                                            local W,p=g,w[c];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                            W,p=g,w[c+1];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                            c+=1;
                                        else
                                            AR[w[c]]=AR[D[c]]%AR[C[c]];
                                        end;
                                    else
                                        E,_,Z=w[c],C[c],D[c];
                                        v=AR[E];
                                        ZR(AR,E+1,E+_,Z+1,v);
                                    end;elseif Y~=134 then
                                    S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                    E=C[c];
                                    M=AR[E+2]+0;
                                    GR=AR[E+1]+0;
                                    t=AR[E]-M;
                                    c=w[c];
                                else
                                    E,_,Z=C[c],D[c],w[c];
                                    v=_<2097152 and 7 or 14;
                                    V,k=PR(_,zR(1,v)-1),VR(_,v);
                                    local W,p,T,X=C,c,G:nk(E),G:nk(v);
                                    W[p]=G:nk(hR(T,33)+G:Tk(224775338,4294967295)+(G:Tk(4070191958,X)+G:Tk(4070191958,(_R(X)))));
                                    X,p,T,W=w,c,G:nk(Z),G:nk(E);
                                    X[p]=G:nk(hR(T,21)+G:Tk(496142418,4294967295)+(G:Tk(3798824878,W)+G:Tk(3798824878,(_R(W)))));
                                    W,T,p=D,c,G:nk(V);
                                    W[T]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,p)+(G:Tk(2147483648,8)+G:Tk(2147483647,(_R((hR(p,8)))))));
                                    W,X,p=K,c,G:nk(k);
                                    W[X]=G:nk(G:Tk(2968758688,p)+G:Tk(2968758688,61)+(G:Tk(2652417216,(aR(p,61)))+G:Tk(2968758689,(hR(p,61)))));
                                    c-=1;
                                end;elseif Y>=131 then
                                if Y~=132 then
                                    local W,p=AR[w[c]],R[c];
                                    if W~=p then
                                        c=C[c];
                                    end;
                                else
                                    AR[w[c]]=AR[C[c]]-AR[D[c]];
                                end;elseif Y==130 then
                                AR[C[c]]=D[c];
                            else
                                E=f[c];
                                local Y,W,p=s[c],i,g;
                                local T=Y and#Y/2 or 0;
                                local X,L=T>0 and{};
                                if X then
                                    L=p;
                                    for x=1,T,1 do
                                        local T=(x-1)*2;
                                        local m,B=Y[T+1],Y[T+2];
                                        if m==3 then
                                            L=if not L then{}else L;
                                            local Y,T=L[B];
                                            if not Y then
                                                Y={[3]=AR,[5]=B};
                                                L[B]=Y;
                                                T=Y;
                                            else
                                                T=Y;
                                            end;
                                            X[x]=T;elseif m==0 then
                                            X[x]=AR[B];elseif m==2 then
                                            X[x]={[3]=AR,[5]=B};elseif m==1 then
                                            X[x]=W[B];
                                        end;
                                    end;
                                else
                                    L=p;
                                end;
                                g=L;
                                Z=G[E[E[2]]](G,X,nil,E);
                                WR(Z,rR);
                                AR[D[c]]=Z;
                                _=X;
                            end;
                            c+=1;
                        end;
                    end;
                    if iR==10 then
                        while true do
                            local Y=C[c];
                            if Y<71 then
                                if Y>=35 then
                                    if Y>=53 then
                                        if Y>=62 then
                                            if Y<66 then
                                                if Y>=64 then
                                                    if Y~=65 then
                                                        E,_,Z=w[c],K[c],D[c];
                                                        v=E+_;
                                                        V=AR[v];
                                                        k=V[KR];
                                                        a=_+k-1;
                                                        V.n=a;
                                                        ZR(V,1,k,_,V);
                                                        ZR(AR,E+1,v-1,1,V);
                                                        AR[E]=NR(AR[E](CR(V,1,V[KR])));
                                                    else
                                                        local W,p=g,w[c];
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                        p,W=g,w[c+1];
                                                        if p then
                                                            local T=p[W];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[W];
                                                                T[5]=4;
                                                                p[W]=nil;
                                                            end;
                                                        end;
                                                        W,p=g,w[c+2];
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                        W,p=g,w[c+3];
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                        c+=3;
                                                    end;elseif Y~=63 then
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return kR,kR;
                                                else
                                                    E,_,Z=w[c],K[c],D[c];
                                                    v=Z<2097152 and 7 or 14;
                                                    V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                    D[c]=G:nk(hR(G:nk(V),23)+G:Tk(315985863,4294967295)+(G:Tk(3978981433,23)+G:Tk(3978981433,(_R(23)))));
                                                    local W,p,T=w,c,G:nk(E);
                                                    W[p]=G:nk(G:Tk(734673509,T)+G:Tk(734673509,21)+(G:Tk(2825620278,(aR(T,21)))+G:Tk(734673510,(hR(T,21)))));
                                                    local W,X,L,x=K,c,c,G:nk(_);
                                                    p=G:nk(L);
                                                    W[X]=G:nk(hR(x,30)+G:Tk(506841684,4294967295)+(G:Tk(3788125612,p)+G:Tk(3788125612,(_R(p)))));
                                                    L,T,p,X=C,c,G:nk(k),G:nk(v);
                                                    L[T]=G:nk(hR(p,3)+G:Tk(1092947343,4294967295)+(G:Tk(3202019953,X)+G:Tk(3202019953,(_R(X)))));
                                                    c-=1;
                                                end;elseif Y>=68 then
                                                if Y>=69 then
                                                    if Y==70 then
                                                        local W=g;
                                                        if W then
                                                            for p in oR,W,nil do
                                                                if W then
                                                                    local T=W[p];
                                                                    if T then
                                                                        T[3]=T;
                                                                        T[4]=AR[p];
                                                                        T[5]=4;
                                                                        W[p]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        return kR,ER,NR(R[c],Q[c]);
                                                    else
                                                        AR[K[c]]=AR[D[c]][AR[w[c]]];
                                                    end;
                                                else
                                                    AR[w[c]]=rR[Q[c]];
                                                end;elseif Y~=67 then
                                                AR[D[c]]=AR[K[c]]<=w[c];
                                            else
                                                AR[K[c]]=AR[D[c]]-w[c];
                                            end;elseif Y>=57 then
                                            if Y<59 then
                                                if Y~=58 then
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return ER,ER,D[c],NR(AR[w[c]],CR(AR[K[c]],1,AR[K[c]][KR]));
                                                else
                                                    AR[w[c]]=AR[D[c]]..AR[K[c]];
                                                end;elseif Y<60 then
                                                AR[K[c]](AR[w[c]],AR[D[c]]);elseif Y~=61 then
                                                AR[w[c]][R[c]]=AR[K[c]];
                                            else
                                                AR[K[c]]=AR[w[c]](AR[D[c]]);
                                            end;elseif Y>=55 then
                                            if Y~=56 then
                                                c=AR[D[c]];
                                            else
                                                AR[K[c]][AR[D[c]]]=AR[w[c]];
                                            end;elseif Y==54 then
                                            iR=w[c];
                                            c=K[c]+1;
                                            break;
                                        else
                                            local W=K[c];
                                            AR[W],AR[D[c]]=AR[w[c]]();
                                        end;elseif Y>=44 then
                                        if Y<48 then
                                            if Y<46 then
                                                if Y~=45 then
                                                    i[K[c]][AR[D[c]]]=AR[w[c]];
                                                else
                                                    AR[K[c]]=w[c]*AR[D[c]];
                                                end;elseif Y~=47 then
                                                local W,p=AR[w[c]],AR[K[c]];
                                                if W==p then
                                                    c=D[c];
                                                end;
                                            else
                                                i[D[c]][Q[c]]=f[c];
                                            end;elseif Y<50 then
                                            if Y~=49 then
                                                local W=g;
                                                if W then
                                                    for p in oR,W,nil do
                                                        if W then
                                                            local T=W[p];
                                                            if T then
                                                                T[3]=T;
                                                                T[4]=AR[p];
                                                                T[5]=4;
                                                                W[p]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return ER,ER,K[c],AR[D[c]];
                                            else
                                                E,_,Z,v=w[c],t();
                                                if _ then
                                                    AR[E+1]=Z;
                                                    AR[E+2]=v;
                                                    c=K[c];
                                                end;
                                            end;elseif Y<51 then
                                            i[D[c]][AR[K[c]]]=f[c];elseif Y~=52 then
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,ER,NR(Q[c]);
                                        else
                                            AR[K[c]][f[c]]=D[c];
                                        end;elseif Y>=39 then
                                        if Y>=41 then
                                            if Y>=42 then
                                                if Y==43 then
                                                    S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                                    E=w[c];
                                                    M=AR[E+2]+0;
                                                    GR=AR[E+1]+0;
                                                    t=AR[E]-M;
                                                    c=K[c];
                                                else
                                                    AR[w[c]]=AR[D[c]]<K[c];
                                                end;
                                            else
                                                AR[D[c]]=i[w[c]][AR[K[c]]];
                                            end;elseif Y~=40 then
                                            E=i[D[c]];
                                            AR[K[c]]=E[3][E[5]][f[c]];
                                        else
                                            AR[D[c]]=#AR[w[c]];
                                        end;elseif Y<37 then
                                        if Y~=36 then
                                            E,_,Z=K[c],w[c],D[c];
                                            v,V,k=E+Z-1,E+_,NR(AR[E](CR(AR,E+1,E+_)));
                                            ZR(k,1,Z,E,AR);
                                        else
                                            E,_=D[c],AR[K[c]];
                                            AR[E+1]=_;
                                            AR[E]=_[f[c]];
                                        end;elseif Y==38 then
                                        AR[w[c]]=K[c]+AR[D[c]];
                                    else
                                        AR[D[c]]=AR[w[c]]%AR[K[c]];
                                    end;elseif Y>=17 then
                                    if Y<26 then
                                        if Y>=21 then
                                            if Y>=23 then
                                                if Y<24 then
                                                    AR[D[c]]=AR[K[c]]-f[c];elseif Y~=25 then
                                                    c=if AR[D[c]]then w[c]else K[c];
                                                else
                                                    AR[w[c]]=AR[D[c]]+AR[K[c]];
                                                end;elseif Y==22 then
                                                AR[D[c]]=AR[w[c]]==K[c];
                                            else
                                                AR[K[c]]=AR[D[c]]%w[c];
                                            end;elseif Y>=19 then
                                            if Y==20 then
                                                AR[w[c]]=NR(AR[K[c]](AR[D[c]]));
                                            else
                                                local W=AR[K[c]]<f[c];
                                                if not W then
                                                    c=D[c];
                                                end;
                                            end;elseif Y==18 then
                                            E=R[c];
                                            local W,p,T=f[c],i,g;
                                            local X=W and#W/2 or 0;
                                            local L,x=X>0 and{};
                                            if L then
                                                x=T;
                                                for m=1,X,1 do
                                                    local X=(m-1)*2;
                                                    local B,b=W[X+1],W[X+2];
                                                    if B==3 then
                                                        x=if not x then{}else x;
                                                        local W,X=x[b];
                                                        if not W then
                                                            W={[3]=AR,[5]=b};
                                                            x[b]=W;
                                                            X=W;
                                                        else
                                                            X=W;
                                                        end;
                                                        L[m]=X;elseif B==0 then
                                                        L[m]=AR[b];elseif B==2 then
                                                        L[m]={[3]=AR,[5]=b};elseif B==1 then
                                                        L[m]=p[b];
                                                    end;
                                                end;
                                            else
                                                x=T;
                                            end;
                                            g=x;
                                            Z=G[E[E[2]]](G,L,nil,E);
                                            WR(Z,rR);
                                            AR[K[c]]=Z;
                                            _=L;
                                        else
                                            local W,p=AR[K[c]],AR[D[c]];
                                            if W<p then
                                                c=w[c];
                                            end;
                                        end;elseif Y<30 then
                                        if Y>=28 then
                                            if Y~=29 then
                                                AR[D[c]]=AR[w[c]];
                                            else
                                                AR[D[c]](f[c]);
                                            end;elseif Y==27 then
                                            local W,p=AR[D[c]],AR[K[c]];
                                            if W~=p then
                                                c=w[c];
                                            end;
                                        else
                                            local W,p,T=r,w[c],K[c];
                                            local X=W[W[4]];
                                            W=X[7];
                                            local L=hR(W[p],494377466);
                                            W[p]=L;
                                            W,p=X[6],L+1;
                                            X=vR(W,p);
                                            local x,m;
                                            if X<128 then
                                                x,m=X,p+1;
                                            else
                                                L=vR(W,p+1);
                                                if L<128 then
                                                    x,m=(X-128)*128+L,p+2;
                                                else
                                                    local B=vR(W,p+2);
                                                    if B<128 then
                                                        x,m=(X-128)*16384+(L-128)*128+B,p+3;
                                                    else
                                                        local b=vR(W,p+3);
                                                        x,m=(X-128)*16384+(L-128)*2097152+(B-128)*128+b%128+(b-b%128)*2097152,p+4;
                                                    end;
                                                end;
                                            end;
                                            for p=m,m+x-1,1 do
                                                YR(W,p,(hR(vR(W,p),T)));
                                            end;
                                            w[c],K[c],D[c],C[c]=34,217,142,108;
                                        end;elseif Y<32 then
                                        if Y==31 then
                                            E,_,Z=w[c],D[c],K[c];
                                            v,V=E+Z-1,E+_;
                                            k=AR[V];
                                            a=k[KR];
                                            z=_+a-1;
                                            k[KR]=z;
                                            ZR(k,1,a,_,k);
                                            ZR(AR,E+1,V-1,1,k);
                                            _=NR(AR[E](CR(k,1,k[KR])));
                                            ZR(_,1,Z,E,AR);
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return ER,ER,K[c],NR(R[c],AR[w[c]]);
                                        end;elseif Y>=33 then
                                        if Y==34 then
                                            E=K[c]+1;
                                            for W=1,D[c],1 do
                                                _=PR(hR(w[c],W),127);
                                                D[E]=hR(D[E],_);
                                                w[E]=hR(w[E],_);
                                                K[E]=hR(K[E],_);
                                                C[E]=hR(C[E],_);
                                                E+=1;
                                            end;
                                            C[c]=108;
                                        else
                                            local W=AR[D[c]]<=Q[c];
                                            if not W then
                                                c=w[c];
                                            end;
                                        end;
                                    else
                                        E,_,Z=D[c],K[c],w[c];
                                        v=AR[E];
                                        ZR(AR,E+1,E+_,Z+1,v);
                                    end;elseif Y>=8 then
                                    if Y<12 then
                                        if Y<10 then
                                            if Y~=9 then
                                                E,_,Z=w[c],D[c],K[c];
                                                v=E+_;
                                                AR[E]=NR(AR[E](CR(AR,E+1,v)));
                                            else
                                                t=S[8];
                                                GR=S[5];
                                                M=S[7];
                                                S=S[9];
                                            end;elseif Y~=11 then
                                            AR[K[c]]=w[c]-AR[D[c]];
                                        else
                                            AR[w[c]]=AR[D[c]]<Q[c];
                                        end;elseif Y>=14 then
                                        if Y<15 then
                                            AR[K[c]]=R[c];elseif Y~=16 then
                                            E=i[D[c]];
                                            E[3][E[5]]=Q[c];
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return ER,ER,D[c],NR();
                                        end;elseif Y==13 then
                                        AR[D[c]]=AR[K[c]]>=AR[w[c]];
                                    else
                                        AR[D[c]]=AR[w[c]]();
                                    end;elseif Y<4 then
                                    if Y>=2 then
                                        if Y~=3 then
                                            AR[w[c]]=not AR[K[c]];
                                        else
                                            E,_,Z=D[c],w[c],K[c];
                                            v=_<16384 and 7 or(_<2097152 and 14 or 21);
                                            V,k=PR(_,zR(1,v)-1),VR(_,v);
                                            local W,p,T,X=D,c,G:nk(E),G:nk(k);
                                            W[p]=G:nk(hR(T,127)+G:Tk(2144250517,4294967295)+(G:Tk(2150716779,X)+G:Tk(2150716779,(_R(X)))));
                                            w[c]=G:nk(hR(G:nk(V),27)+G:Tk(66899683,4294967295)+(G:Tk(4228067613,27)+G:Tk(4228067613,(_R(27)))));
                                            p,X,W,T=K,c,G:nk(Z),G:nk(V);
                                            p[X]=G:nk(hR(W,38)+G:Tk(32521186,4294967295)+(G:Tk(4262446110,T)+G:Tk(4262446110,(_R(T)))));
                                            W,X,T=C,c,G:nk(k);
                                            W[X]=G:nk(G:Tk(2134221071,T)+G:Tk(2134221071,72)+(G:Tk(26525154,(PR(T,72)))+G:Tk(2160746226,(hR(T,72)))));
                                            c-=1;
                                        end;elseif Y~=1 then
                                        AR[K[c]]=i[D[c]][f[c]];
                                    else
                                        AR[w[c]]();
                                    end;elseif Y<6 then
                                    if Y~=5 then
                                        AR[D[c]]=AR[w[c]]>K[c];
                                    else
                                        local W,p=g,w[c];
                                        if W then
                                            local T=W[p];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[p];
                                                T[5]=4;
                                                W[p]=nil;
                                            end;
                                        end;
                                    end;elseif Y==7 then
                                    AR[D[c]]=AR[w[c]]<AR[K[c]];
                                else
                                    AR[D[c]][Q[c]]=f[c];
                                end;elseif Y>=106 then
                                if Y>=124 then
                                    if Y<133 then
                                        if Y<128 then
                                            if Y<126 then
                                                if Y==125 then
                                                    AR[D[c]]=AR[w[c]][K[c]];
                                                else
                                                    E=i[D[c]];
                                                    E[3][E[5]][AR[w[c]]]=Q[c];
                                                end;elseif Y==127 then
                                                local W,p=AR[D[c]],AR[w[c]];
                                                if W<=p then
                                                    c=K[c];
                                                end;
                                            else
                                                AR[w[c]]=D[c]/AR[K[c]];
                                            end;elseif Y>=130 then
                                            if Y>=131 then
                                                if Y==132 then
                                                    E=i[w[c]];
                                                    E[3][E[5]][R[c]]=K[c];
                                                else
                                                    AR[w[c]]=AR[K[c]]>AR[D[c]];
                                                end;
                                            else
                                                local W,p=AR[K[c]],R[c];
                                                if W==p then
                                                    c=w[c];
                                                end;
                                            end;elseif Y==129 then
                                            AR[w[c]][AR[D[c]]]=K[c];
                                        else
                                            AR[D[c]]=AR[K[c]]*w[c];
                                        end;elseif Y<137 then
                                        if Y>=135 then
                                            if Y==136 then
                                                E,_,Z=D[c],w[c],K[c];
                                                v=_<2097152 and 7 or 14;
                                                V,k=PR(_,zR(1,v)-1),VR(_,v);
                                                local W,p,T=D,c,G:nk(E);
                                                W[p]=G:nk(G:Tk(1403692953,T)+G:Tk(1403692953,71)+(G:Tk(1487581390,(PR(71,T)))+G:Tk(2891274344,(hR(T,71)))));
                                                local X,L,x,m=w,c,G:nk(V),G:nk(_);
                                                X[L]=G:nk(hR(x,111)+G:Tk(2147483648,m)+(G:Tk(2147483648,111)+G:Tk(2147483648,(hR(111,m)))));
                                                p,T,X=K,c,G:nk(Z);
                                                p[T]=G:nk(G:Tk(3211959237,4294967295)+G:Tk(2147483648,X)+(G:Tk(2147483648,57)+(G:Tk(1083008059,(_R((hR(X,57)))))+G:Tk(3230491708,(hR(X,57))))));
                                                p,W,x=C,c,G:nk(k);
                                                p[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,x)+(G:Tk(2147483648,54)+G:Tk(2147483647,(_R((hR(x,54)))))));
                                                c-=1;
                                            else
                                                AR[w[c]]=AR[K[c]]~=R[c];
                                            end;elseif Y==134 then
                                            AR[D[c]]=AR[w[c]]/K[c];
                                        else
                                            AR[D[c]]={};
                                        end;elseif Y>=139 then
                                        if Y>=140 then
                                            if Y==141 then
                                                AR[K[c]]=AR[D[c]]~=AR[w[c]];
                                            else
                                                i[D[c]][f[c]]=AR[K[c]];
                                            end;
                                        else
                                            AR[K[c]]=AR[D[c]]+w[c];
                                        end;elseif Y==138 then
                                        E=i[w[c]];
                                        AR[K[c]]=E[3][E[5]];
                                    else
                                        AR[w[c]]=-AR[D[c]];
                                    end;elseif Y<115 then
                                    if Y>=110 then
                                        if Y<112 then
                                            if Y~=111 then
                                                E=i[w[c]];
                                                E[3][E[5]][Q[c]]=AR[D[c]];
                                            else
                                                AR[D[c]]=AR[w[c]]<=AR[K[c]];
                                            end;elseif Y<113 then
                                            E,_,Z=K[c],w[c],D[c];
                                            v=E<16384 and 7 or(E<2097152 and 14 or 21);
                                            V,k=PR(E,zR(1,v)-1),VR(E,v);
                                            local W,p,T,X=D,c,G:nk(Z),G:nk(E);
                                            W[p]=G:nk(hR(T,120)+G:Tk(662253899,4294967295)+(G:Tk(3632713397,X)+G:Tk(3632713397,(_R(X)))));
                                            p,T,X,W=w,c,G:nk(_),G:nk(Z);
                                            p[T]=G:nk(hR(X,1)+G:Tk(1199102612,4294967295)+(G:Tk(3095864684,W)+G:Tk(3095864684,(_R(W)))));
                                            T,X,p,W=K,c,G:nk(V),G:nk(v);
                                            T[X]=G:nk(hR(p,22)+G:Tk(1621771040,4294967295)+(G:Tk(2673196256,W)+G:Tk(2673196256,(_R(W)))));
                                            W,p,X,T=C,c,G:nk(k),G:nk(Z);
                                            W[p]=G:nk(hR(X,122)+G:Tk(376999835,4294967295)+(G:Tk(3917967461,T)+G:Tk(3917967461,(_R(T)))));
                                            c-=1;elseif Y==114 then
                                            AR[K[c]]=AR[D[c]](f[c]);
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            E,_=D[c],w[c];
                                            Z=E+_-1;
                                            v=AR[Z];
                                            V=v[KR];
                                            v[KR]=_+V-1;
                                            ZR(v,1,V,_,v);
                                            ZR(AR,E,Z-1,1,v);
                                            return kR,true,v;
                                        end;elseif Y<108 then
                                        if Y~=107 then
                                            local W=Q[c]<AR[D[c]];
                                            if not W then
                                                c=w[c];
                                            end;
                                        else
                                            local W,p=g,w[c];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                            p,W=g,w[c+1];
                                            if p then
                                                local T=p[W];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[W];
                                                    T[5]=4;
                                                    p[W]=nil;
                                                end;
                                            end;
                                            p,W=g,w[c+2];
                                            if p then
                                                local T=p[W];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[W];
                                                    T[5]=4;
                                                    p[W]=nil;
                                                end;
                                            end;
                                            c+=2;
                                        end;elseif Y==109 then
                                        AR[K[c]]=f[c]..AR[D[c]];
                                    end;elseif Y>=119 then
                                    if Y>=121 then
                                        if Y<122 then
                                            E,_,Z=D[c],K[c],w[c];
                                            v,V=AR[E],E+_;
                                            k=AR[V];
                                            ZR(AR,E+1,V-1,Z+1,v);
                                            ZR(k,1,k[KR],Z+_,v);elseif Y~=123 then
                                            E=i[D[c]];
                                            E[3][E[5]]=AR[w[c]];
                                        else
                                            AR[w[c]]=AR[K[c]]..R[c];
                                        end;elseif Y~=120 then
                                        AR[D[c]](AR[K[c]]);
                                    else
                                        AR[K[c]](f[c],AR[D[c]]);
                                    end;elseif Y<117 then
                                    if Y~=116 then
                                        local W=g;
                                        if W then
                                            for p in oR,W,nil do
                                                if W then
                                                    local T=W[p];
                                                    if T then
                                                        T[3]=T;
                                                        T[4]=AR[p];
                                                        T[5]=4;
                                                        W[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return ER,ER,w[c],NR(AR[D[c]]);
                                    else
                                        AR[D[c]]=AR[w[c]];
                                        AR[K[c+1]]=D[c+1];
                                        c+=1;
                                    end;elseif Y==118 then
                                    AR[D[c]]=AR[K[c]]-AR[w[c]];
                                else
                                    AR[K[c]][AR[D[c]]]=f[c];
                                end;elseif Y<88 then
                                if Y>=79 then
                                    if Y>=83 then
                                        if Y<85 then
                                            if Y~=84 then
                                                AR[K[c]]=AR[w[c]]==R[c];
                                            else
                                                i[K[c]][R[c]]=w[c];
                                            end;elseif Y<86 then
                                            c=D[c];elseif Y==87 then
                                            local W,p=D[c],AR[w[c]];
                                            if W<=p then
                                                c=K[c];
                                            end;
                                        else
                                            local W=AR[D[c]]<AR[K[c]];
                                            if not W then
                                                c=w[c];
                                            end;
                                        end;elseif Y<81 then
                                        if Y==80 then
                                            E=i[K[c]];
                                            AR[D[c]]=E[3][E[5]][AR[w[c]]];
                                        else
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return kR,ER,NR(AR[w[c]],AR[D[c]]);
                                        end;elseif Y==82 then
                                        AR[D[c]]=AR[w[c]]>Q[c];
                                    else
                                        local W,p=g,w[c];
                                        if W then
                                            local T=W[p];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[p];
                                                T[5]=4;
                                                W[p]=nil;
                                            end;
                                        end;
                                        p,W=g,w[c+1];
                                        if p then
                                            local T=p[W];
                                            if T then
                                                T[3]=T;
                                                T[4]=AR[W];
                                                T[5]=4;
                                                p[W]=nil;
                                            end;
                                        end;
                                        c+=1;
                                    end;elseif Y<75 then
                                    if Y<73 then
                                        if Y~=72 then
                                            local W,p=AR[K[c]],R[c];
                                            if W~=p then
                                                c=w[c];
                                            end;
                                        else
                                            local W=AR[K[c]]<w[c];
                                            if not W then
                                                c=D[c];
                                            end;
                                        end;elseif Y~=74 then
                                        AR[w[c]](AR[K[c]],R[c]);
                                    else
                                        local W,p=AR[K[c]],w[c];
                                        if W==p then
                                            c=D[c];
                                        end;
                                    end;elseif Y<77 then
                                    if Y~=76 then
                                        t+=M;
                                        E=if M<=0 then t>=GR else t<=GR;
                                        if E then
                                            AR[D[c]]=t;
                                            c=K[c];
                                        end;
                                    else
                                        AR[K[c]]=AR[w[c]]>=D[c];
                                    end;elseif Y~=78 then
                                    AR[w[c]]=AR[D[c]][Q[c]];
                                else
                                    AR[K[c]]=D[c];
                                end;elseif Y>=97 then
                                if Y>=101 then
                                    if Y<103 then
                                        if Y==102 then
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return ER,ER,K[c],NR(f[c],CR(AR[D[c]],1,AR[D[c]][KR]));
                                        else
                                            AR[D[c]]=i[K[c]];
                                        end;elseif Y>=104 then
                                        if Y==105 then
                                            AR[D[c]]=AR[K[c]]>=f[c];
                                        else
                                            AR[w[c]]=AR[D[c]]/AR[K[c]];
                                        end;
                                    else
                                        E=K[c];
                                        _,Z,v=AR[E],AR[E+1],AR[E+2];
                                        AR[E]=_(Z,v);
                                    end;elseif Y<99 then
                                    if Y==98 then
                                        AR[K[c]]=AR[D[c]](CR(AR[w[c]],1,AR[w[c]][KR]));
                                    else
                                        local W=w[c]<AR[D[c]];
                                        if not W then
                                            c=K[c];
                                        end;
                                    end;elseif Y==100 then
                                    AR[D[c]]=AR[K[c]]*AR[w[c]];
                                else
                                    local W=AR[D[c]]<=AR[K[c]];
                                    if not W then
                                        c=w[c];
                                    end;
                                end;elseif Y<92 then
                                if Y>=90 then
                                    if Y==91 then
                                        S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                        E,_=K[c],pR(TR);
                                        _(G,AR[E],AR[E+1],AR[E+2]);
                                        t=_;
                                        c=D[c];
                                    else
                                        E,_,Z=K[c],D[c],w[c];
                                        v=E<2097152 and 7 or 14;
                                        V,k=PR(E,zR(1,v)-1),VR(E,v);
                                        local W,p,T,X=D,c,G:nk(_),G:nk(E);
                                        W[p]=G:nk(hR(T,12)+G:Tk(227918470,4294967295)+(G:Tk(4067048826,X)+G:Tk(4067048826,(_R(X)))));
                                        W,T,p,X=w,c,G:nk(Z),G:nk(v);
                                        W[T]=G:nk(hR(p,69)+G:Tk(494670797,4294967295)+(G:Tk(3800296499,X)+G:Tk(3800296499,(_R(X)))));
                                        T,W,p=K,c,G:nk(V);
                                        T[W]=G:nk(hR(p,101)+G:Tk(331008511,4294967295)+(G:Tk(3963958785,p)+G:Tk(3963958785,(_R(p)))));
                                        T,p,X=C,c,G:nk(k);
                                        T[p]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,X)+(G:Tk(2147483648,6)+G:Tk(2147483647,(_R((hR(X,6)))))));
                                        c-=1;
                                    end;elseif Y~=89 then
                                    local W=g;
                                    if W then
                                        for p in oR,W,nil do
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return kR,ER,NR(AR[K[c]]);
                                else
                                    AR[K[c]]=AR[D[c]]*f[c];
                                end;elseif Y<94 then
                                if Y~=93 then
                                    E=i[w[c]];
                                    E[3][E[5]][Q[c]]=R[c];
                                else
                                    AR[K[c]]=AR[D[c]]+f[c];
                                end;elseif Y<95 then
                                E,_,Z=D[c],w[c],K[c];
                                v=E<16384 and 7 or(E<2097152 and 14 or 21);
                                V,k=PR(E,zR(1,v)-1),VR(E,v);
                                local W,p,T,X=D,c,G:nk(V),G:nk(E);
                                W[p]=G:nk(hR(T,76)+G:Tk(1176027770,4294967295)+(G:Tk(3118939526,X)+G:Tk(3118939526,(_R(X)))));
                                T,p,X=w,c,G:nk(_);
                                T[p]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,X)+(G:Tk(2147483648,27)+G:Tk(2147483647,(_R((hR(X,27)))))));
                                W,p,T,X=K,c,G:nk(Z),G:nk(v);
                                W[p]=G:nk(hR(T,48)+G:Tk(2191142773,4294967295)+(G:Tk(2103824523,X)+G:Tk(2103824523,(_R(X)))));
                                X,T,p=C,c,G:nk(k);
                                X[T]=G:nk(G:Tk(1091976784,p)+G:Tk(1091976784,26)+(G:Tk(2111013728,(aR(26,p)))+G:Tk(1091976785,(hR(p,26)))));
                                c-=1;elseif Y~=96 then
                                local Y=AR[D[c]]<=K[c];
                                if not Y then
                                    c=w[c];
                                end;
                            else
                                AR[K[c]]=AR[D[c]]==AR[w[c]];
                            end;
                            c+=1;
                        end;
                    end;
                    if iR==144 then
                        while true do
                            local Y=K[c];
                            if Y<64 then
                                if Y>=32 then
                                    if Y<48 then
                                        if Y<40 then
                                            if Y<36 then
                                                if Y>=34 then
                                                    if Y~=35 then
                                                        t=S[8];
                                                        GR=S[5];
                                                        M=S[7];
                                                        S=S[9];
                                                    else
                                                        local W=g;
                                                        if W then
                                                            for p in oR,W,nil do
                                                                if W then
                                                                    local T=W[p];
                                                                    if T then
                                                                        T[3]=T;
                                                                        T[4]=AR[p];
                                                                        T[5]=4;
                                                                        W[p]=nil;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        return ER,ER,C[c],NR(f[c],CR(AR[D[c]],1,AR[D[c]][KR]));
                                                    end;elseif Y~=33 then
                                                    AR[D[c]]=AR[C[c]]>AR[w[c]];
                                                else
                                                    AR[D[c]](AR[w[c]],s[c]);
                                                end;elseif Y>=38 then
                                                if Y~=39 then
                                                    AR[C[c]]=f[c]..AR[D[c]];
                                                else
                                                    c=if AR[C[c]]then D[c]else w[c];
                                                end;elseif Y==37 then
                                                E,_,Z=D[c],C[c],w[c];
                                                v=Z<2097152 and 7 or 14;
                                                V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                w[c]=G:nk(hR(G:nk(V),23)+G:Tk(491587407,4294967295)+(G:Tk(3803379889,23)+G:Tk(3803379889,(_R(23)))));
                                                local W,p,T=D,c,G:nk(E);
                                                W[p]=G:nk(hR(T,14)+G:Tk(500921893,4294967295)+(G:Tk(3794045403,T)+G:Tk(3794045403,(_R(T)))));
                                                local W,p,X,L=C,c,G:nk(_),G:nk(V);
                                                W[p]=G:nk(hR(X,19)+G:Tk(943678386,4294967295)+(G:Tk(3351288910,L)+G:Tk(3351288910,(_R(L)))));
                                                W,X,T,p=K,c,G:nk(k),G:nk(E);
                                                W[X]=G:nk(hR(T,87)+G:Tk(844702448,4294967295)+(G:Tk(3450264848,p)+G:Tk(3450264848,(_R(p)))));
                                                c-=1;
                                            else
                                                S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                                E=C[c];
                                                M=AR[E+2]+0;
                                                GR=AR[E+1]+0;
                                                t=AR[E]-M;
                                                c=w[c];
                                            end;elseif Y<44 then
                                            if Y<42 then
                                                if not(Y==41)then
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return true,ER,D[c],AR[C[c]];
                                                end;elseif Y~=43 then
                                                AR[C[c]](AR[w[c]]);
                                            else
                                                AR[w[c]]=AR[C[c]](AR[D[c]]);
                                            end;elseif Y<46 then
                                            if Y~=45 then
                                                AR[C[c]]=AR[D[c]]();
                                            else
                                                AR[C[c]]=i[D[c]][AR[w[c]]];
                                            end;elseif Y==47 then
                                            AR[D[c]]=C[c]/AR[w[c]];
                                        else
                                            AR[C[c]]=AR[w[c]][D[c]];
                                        end;elseif Y>=56 then
                                        if Y>=60 then
                                            if Y<62 then
                                                if Y~=61 then
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return kR,ER,NR(AR[w[c]],AR[D[c]],s[c]);
                                                else
                                                    AR[C[c]]=AR[D[c]][f[c]];
                                                end;elseif Y==63 then
                                                AR[w[c]]=D[c]+AR[C[c]];
                                            else
                                                AR[w[c]][s[c]]=AR[D[c]];
                                            end;elseif Y>=58 then
                                            if Y~=59 then
                                                AR[C[c]](R[c]);
                                            else
                                                AR[D[c]](CR(AR[w[c]],1,AR[w[c]][KR]));
                                            end;elseif Y~=57 then
                                            AR[D[c]]=AR[C[c]]<AR[w[c]];
                                        else
                                            local W,p=AR[D[c]],s[c];
                                            if W~=p then
                                                c=w[c];
                                            end;
                                        end;elseif Y>=52 then
                                        if Y>=54 then
                                            if Y~=55 then
                                                local W=C[c]<AR[D[c]];
                                                if not W then
                                                    c=w[c];
                                                end;
                                            else
                                                i[D[c]][f[c]]=s[c];
                                            end;elseif Y~=53 then
                                            local W,p=AR[D[c]],AR[C[c]];
                                            if W<=p then
                                                c=w[c];
                                            end;
                                        else
                                            E=i[C[c]];
                                            AR[D[c]]=E[3][E[5]];
                                        end;elseif Y>=50 then
                                        if Y~=51 then
                                            AR[C[c]]=AR[D[c]]*AR[w[c]];
                                        else
                                            local W,p,T=r,C[c],w[c];
                                            local X=W[W[4]];
                                            W=X[7];
                                            local L=hR(W[p],494377466);
                                            W[p]=L;
                                            p,W=X[6],L+1;
                                            X=vR(p,W);
                                            local x,m;
                                            if X<128 then
                                                x,m=X,W+1;
                                            else
                                                L=vR(p,W+1);
                                                if L<128 then
                                                    x,m=(X-128)*128+L,W+2;
                                                else
                                                    local B=vR(p,W+2);
                                                    if B<128 then
                                                        x,m=(X-128)*16384+(L-128)*128+B,W+3;
                                                    else
                                                        local b=vR(p,W+3);
                                                        x,m=(X-128)*16384+(L-128)*2097152+(B-128)*128+b%128+(b-b%128)*2097152,W+4;
                                                    end;
                                                end;
                                            end;
                                            for W=m,m+x-1,1 do
                                                YR(p,W,(hR(vR(p,W),T)));
                                            end;
                                            C[c],w[c],D[c],K[c]=181,100,83,41;
                                        end;elseif Y~=49 then
                                        AR[D[c]]={};
                                    else
                                        AR[D[c]]=w[c];
                                    end;elseif Y<16 then
                                    if Y<8 then
                                        if Y<4 then
                                            if Y>=2 then
                                                if Y~=3 then
                                                    AR[C[c]]=NR(AR[D[c]](AR[w[c]]));
                                                else
                                                    E=C[c];
                                                    Z=E+D[c];
                                                    local W=g;
                                                    if W then
                                                        for p in oR,W,nil do
                                                            if W then
                                                                local T=W[p];
                                                                if T then
                                                                    T[3]=T;
                                                                    T[4]=AR[p];
                                                                    T[5]=4;
                                                                    W[p]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return ER,kR,E,Z;
                                                end;elseif Y==1 then
                                                c=AR[w[c]];
                                            else
                                                AR[w[c]]=AR[C[c]]-D[c];
                                            end;elseif Y<6 then
                                            if Y~=5 then
                                                local W=AR[C[c]]<=D[c];
                                                if not W then
                                                    c=w[c];
                                                end;
                                            else
                                                E=w[c]+1;
                                                for W=1,D[c],1 do
                                                    _=PR(hR(C[c],W),127);
                                                    w[E]=hR(w[E],_);
                                                    D[E]=hR(D[E],_);
                                                    C[E]=hR(C[E],_);
                                                    K[E]=hR(K[E],_);
                                                    E+=1;
                                                end;
                                                K[c]=41;
                                            end;elseif Y~=7 then
                                            local W=g;
                                            if W then
                                                for p in oR,W,nil do
                                                    if W then
                                                        local T=W[p];
                                                        if T then
                                                            T[3]=T;
                                                            T[4]=AR[p];
                                                            T[5]=4;
                                                            W[p]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return ER,ER,D[c],NR(s[c],AR[w[c]]);
                                        else
                                            AR[w[c]]=D[c]*AR[C[c]];
                                        end;elseif Y>=12 then
                                        if Y>=14 then
                                            if Y~=15 then
                                                AR[D[c]]=AR[C[c]]/f[c];
                                            else
                                                AR[C[c]]=AR[D[c]]~=AR[w[c]];
                                            end;elseif Y==13 then
                                            AR[w[c]]=C[c]-AR[D[c]];
                                        else
                                            local W,p=g,D[c];
                                            if W then
                                                local T=W[p];
                                                if T then
                                                    T[3]=T;
                                                    T[4]=AR[p];
                                                    T[5]=4;
                                                    W[p]=nil;
                                                end;
                                            end;
                                        end;elseif Y<10 then
                                        if Y~=9 then
                                            AR[D[c]][AR[C[c]]]=AR[w[c]];
                                        else
                                            AR[D[c]](f[c],AR[C[c]]);
                                        end;elseif Y==11 then
                                        AR[w[c]]=AR[D[c]]..s[c];
                                    else
                                        local W=g;
                                        if W then
                                            for p in oR,W,nil do
                                                if W then
                                                    local T=W[p];
                                                    if T then
                                                        T[3]=T;
                                                        T[4]=AR[p];
                                                        T[5]=4;
                                                        W[p]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return kR,ER,NR(AR[D[c]],AR[C[c]]);
                                    end;elseif Y<24 then
                                    if Y<20 then
                                        if Y>=18 then
                                            if Y==19 then
                                                E=i[D[c]];
                                                E[3][E[5]][f[c]]=s[c];
                                            else
                                                AR[D[c]]=AR[w[c]](s[c]);
                                            end;elseif Y==17 then
                                            AR[D[c]]=not AR[w[c]];
                                        else
                                            AR[C[c]][f[c]]=R[c];
                                        end;elseif Y<22 then
                                        if Y==21 then
                                            E,_,Z=D[c],w[c],C[c];
                                            v,V=E+Z-1,E+_;
                                            k=AR[V];
                                            a=k[KR];
                                            z=_+a-1;
                                            k.n=z;
                                            ZR(k,1,a,_,k);
                                            ZR(AR,E+1,V-1,1,k);
                                            V=NR(AR[E](CR(k,1,k[KR])));
                                            ZR(V,1,Z,E,AR);
                                        else
                                            AR[C[c]]=rR[f[c]];
                                        end;elseif Y==23 then
                                        local z=AR[D[c]]<AR[C[c]];
                                        if not z then
                                            c=w[c];
                                        end;
                                    else
                                        local z=AR[C[c]]<=f[c];
                                        if not z then
                                            c=D[c];
                                        end;
                                    end;elseif Y>=28 then
                                    if Y<30 then
                                        if Y==29 then
                                            local z=g;
                                            if z then
                                                for W in oR,z,nil do
                                                    if z then
                                                        local p=z[W];
                                                        if p then
                                                            p[3]=p;
                                                            p[4]=AR[W];
                                                            p[5]=4;
                                                            z[W]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return false,ER,NR(AR[D[c]],s[c]);
                                        else
                                            AR[w[c]]=AR[D[c]]>s[c];
                                        end;elseif Y==31 then
                                        E=i[C[c]];
                                        E[3][E[5]][f[c]]=D[c];
                                    else
                                        local z=g;
                                        if z then
                                            for W in oR,z,nil do
                                                if z then
                                                    local p=z[W];
                                                    if p then
                                                        p[3]=p;
                                                        p[4]=AR[W];
                                                        p[5]=4;
                                                        z[W]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return kR,ER,NR(f[c],R[c]);
                                    end;elseif Y>=26 then
                                    if Y~=27 then
                                        E,_=w[c],AR[C[c]];
                                        AR[E+1]=_;
                                        AR[E]=_[R[c]];
                                    else
                                        local z=g;
                                        if z then
                                            for W in oR,z,nil do
                                                if z then
                                                    local p=z[W];
                                                    if p then
                                                        p[3]=p;
                                                        p[4]=AR[W];
                                                        p[5]=4;
                                                        z[W]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return ER,ER,C[c],NR(AR[D[c]],f[c]);
                                    end;elseif Y==25 then
                                    local z=g;
                                    if z then
                                        for W in oR,z,nil do
                                            if z then
                                                local p=z[W];
                                                if p then
                                                    p[3]=p;
                                                    p[4]=AR[W];
                                                    p[5]=4;
                                                    z[W]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return true,true,D[c],NR(AR[w[c]]);
                                else
                                    AR[w[c]]=AR[C[c]]>=AR[D[c]];
                                end;elseif Y<96 then
                                if Y<80 then
                                    if Y>=72 then
                                        if Y<76 then
                                            if Y>=74 then
                                                if Y==75 then
                                                    E,_,Z=C[c],D[c],w[c];
                                                    v=AR[E];
                                                    ZR(AR,E+1,E+_,Z+1,v);
                                                else
                                                    local z=g;
                                                    if z then
                                                        for W in oR,z,nil do
                                                            if z then
                                                                local p=z[W];
                                                                if p then
                                                                    p[3]=p;
                                                                    p[4]=AR[W];
                                                                    p[5]=4;
                                                                    z[W]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return kR,kR;
                                                end;elseif Y==73 then
                                                E,_,Z=D[c],w[c],C[c];
                                                v=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                                V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                local z,W,p,T=w,c,G:nk(_),G:nk(k);
                                                z[W]=G:nk(hR(p,30)+G:Tk(1245581211,4294967295)+(G:Tk(3049386085,T)+G:Tk(3049386085,(_R(T)))));
                                                p,z,T=D,c,G:nk(E);
                                                p[z]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,T)+(G:Tk(2147483648,54)+G:Tk(2147483647,(_R((hR(T,54)))))));
                                                W,T,z=C,c,G:nk(V);
                                                W[T]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,z)+(G:Tk(2147483648,107)+G:Tk(2147483647,(_R((hR(z,107)))))));
                                                z,T,W=K,c,G:nk(k);
                                                z[T]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,W)+(G:Tk(2147483648,100)+G:Tk(2147483647,(_R((hR(W,100)))))));
                                                c-=1;
                                            else
                                                AR[D[c]]=AR[C[c]]<w[c];
                                            end;elseif Y>=78 then
                                            if Y==79 then
                                                E=f[c];
                                                local z,W,p=s[c],i,g;
                                                local T=z and#z/2 or 0;
                                                local X,L=T>0 and{};
                                                if X then
                                                    L=p;
                                                    for x=1,T,1 do
                                                        local T=(x-1)*2;
                                                        local m,B=z[T+1],z[T+2];
                                                        if m==3 then
                                                            L=if not L then{}else L;
                                                            local z,T=L[B];
                                                            if not z then
                                                                z={[3]=AR,[5]=B};
                                                                L[B]=z;
                                                                T=z;
                                                            else
                                                                T=z;
                                                            end;
                                                            X[x]=T;elseif m==0 then
                                                            X[x]=AR[B];elseif m==2 then
                                                            X[x]={[3]=AR,[5]=B};elseif m==1 then
                                                            X[x]=W[B];
                                                        end;
                                                    end;
                                                else
                                                    L=p;
                                                end;
                                                g=L;
                                                Z=G[E[E[2]]](G,X,nil,E);
                                                WR(Z,rR);
                                                AR[D[c]]=Z;
                                                _=X;
                                            else
                                                AR[D[c]]=AR[w[c]]*C[c];
                                            end;elseif Y==77 then
                                            local z,W=AR[D[c]],C[c];
                                            if z==W then
                                                c=w[c];
                                            end;
                                        else
                                            local z=AR[w[c]]<=AR[C[c]];
                                            if not z then
                                                c=D[c];
                                            end;
                                        end;elseif Y<68 then
                                        if Y<66 then
                                            if Y==65 then
                                                E=i[C[c]];
                                                E[3][E[5]][f[c]]=AR[D[c]];
                                            else
                                                AR[w[c]]=AR[C[c]]-AR[D[c]];
                                            end;elseif Y==67 then
                                            AR[w[c]]=AR[D[c]]<=C[c];
                                        else
                                            E,_,Z=C[c],w[c],D[c];
                                            v=_<16384 and 7 or(_<2097152 and 14 or 21);
                                            V,k=PR(_,zR(1,v)-1),VR(_,v);
                                            local z,W,p=w,c,G:nk(V);
                                            z[W]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,p)+(G:Tk(2147483648,82)+G:Tk(2147483647,(_R((hR(p,82)))))));
                                            local z,p,T,X=D,c,G:nk(Z),G:nk(k);
                                            z[p]=G:nk(hR(T,98)+G:Tk(2585997208,4294967295)+(G:Tk(1708970088,X)+G:Tk(1708970088,(_R(X)))));
                                            W,p,T,X=C,c,G:nk(E),G:nk(_);
                                            W[p]=G:nk(hR(T,2)+G:Tk(2147483648,T)+(G:Tk(2147483648,X)+G:Tk(2147483648,(hR(T,X)))));
                                            p,X,T,z=K,c,G:nk(k),G:nk(E);
                                            p[X]=G:nk(hR(T,18)+G:Tk(706702902,4294967295)+(G:Tk(3588264394,z)+G:Tk(3588264394,(_R(z)))));
                                            c-=1;
                                        end;elseif Y<70 then
                                        if Y~=69 then
                                            AR[D[c]]=AR[C[c]][AR[w[c]]];
                                        else
                                            AR[D[c]]=AR[w[c]]*s[c];
                                        end;elseif Y==71 then
                                        t+=M;
                                        E=if M<=0 then t>=GR else t<=GR;
                                        if E then
                                            AR[C[c]]=t;
                                            c=w[c];
                                        end;
                                    else
                                        E,_,Z=C[c],w[c],D[c];
                                        v=E+_;
                                        V=AR[v];
                                        k=V[KR];
                                        a=_+k-1;
                                        V[KR]=a;
                                        ZR(V,1,k,_,V);
                                        ZR(AR,E+1,v-1,1,V);
                                        AR[E]=NR(AR[E](CR(V,1,V[KR])));
                                    end;elseif Y<88 then
                                    if Y<84 then
                                        if Y>=82 then
                                            if Y==83 then
                                                i[w[c]][AR[D[c]]]=s[c];
                                            else
                                                local z=g;
                                                if z then
                                                    for a in oR,z,nil do
                                                        if z then
                                                            local W=z[a];
                                                            if W then
                                                                W[3]=W;
                                                                W[4]=AR[a];
                                                                W[5]=4;
                                                                z[a]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                E=w[c];
                                                return kR,kR,E,E+D[c]-1;
                                            end;elseif Y~=81 then
                                            AR[D[c]][s[c]]=w[c];
                                        else
                                            AR[C[c]]=AR[w[c]]/D[c];
                                        end;elseif Y>=86 then
                                        if Y==87 then
                                            AR[w[c]](s[c],R[c]);
                                        else
                                            E=i[w[c]];
                                            AR[C[c]]=E[3][E[5]][R[c]];
                                        end;elseif Y==85 then
                                        AR[C[c]](AR[D[c]],AR[w[c]]);
                                    else
                                        E,_,Z=C[c],w[c],D[c];
                                        v=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                        V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                        local z,a,W,p=w,c,G:nk(_),G:nk(k);
                                        z[a]=G:nk(hR(W,121)+G:Tk(2147483648,W)+(G:Tk(2147483648,p)+G:Tk(2147483648,(hR(W,p)))));
                                        D[c]=G:nk(hR(G:nk(V),125)+G:Tk(213792038,4294967295)+(G:Tk(4081175258,125)+G:Tk(4081175258,(_R(125)))));
                                        W,z,a,p=C,c,G:nk(E),G:nk(k);
                                        W[z]=G:nk(hR(a,83)+G:Tk(1001937792,4294967295)+(G:Tk(3293029504,p)+G:Tk(3293029504,(_R(p)))));
                                        W,z,a,p=K,c,G:nk(k),G:nk(v);
                                        W[z]=G:nk(G:Tk(2147483649,(hR(a,35)))+G:Tk(2147483648,a)+(G:Tk(2147483648,p)+G:Tk(2147483648,(hR(35,p)))));
                                        c-=1;
                                    end;elseif Y<92 then
                                    if Y<90 then
                                        if Y~=89 then
                                            AR[D[c]]=AR[C[c]];
                                        else
                                            AR[w[c]]=AR[C[c]]==R[c];
                                        end;elseif Y==91 then
                                        AR[D[c]]=AR[w[c]]+C[c];
                                    else
                                        AR[C[c]]=AR[D[c]]>w[c];
                                    end;elseif Y>=94 then
                                    if Y~=95 then
                                        AR[C[c]]=f[c];
                                    else
                                        AR[w[c]]=AR[D[c]]..AR[C[c]];
                                    end;elseif Y==93 then
                                    AR[C[c]]=AR[w[c]]+AR[D[c]];
                                else
                                    local z=g;
                                    if z then
                                        for a in oR,z,nil do
                                            if z then
                                                local W=z[a];
                                                if W then
                                                    W[3]=W;
                                                    W[4]=AR[a];
                                                    W[5]=4;
                                                    z[a]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return kR,ER,NR(f[c]);
                                end;elseif Y<112 then
                                if Y>=104 then
                                    if Y<108 then
                                        if Y>=106 then
                                            if Y==107 then
                                                E,_,Z=C[c],w[c],D[c];
                                                v=Z<2097152 and 7 or 14;
                                                V,k=PR(Z,zR(1,v)-1),VR(Z,v);
                                                local z,a,W=w,c,G:nk(_);
                                                z[a]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,W)+(G:Tk(2147483648,59)+G:Tk(2147483647,(_R((hR(W,59)))))));
                                                D[c]=G:nk(hR(G:nk(V),71)+G:Tk(1390218086,4294967295)+(G:Tk(2904749210,71)+G:Tk(2904749210,(_R(71)))));
                                                local W,p,T,X=C,c,G:nk(E),G:nk(v);
                                                W[p]=G:nk(hR(T,89)+G:Tk(501263203,4294967295)+(G:Tk(3793704093,X)+G:Tk(3793704093,(_R(X)))));
                                                a,T,X,p=K,c,c,G:nk(k);
                                                W,z=G:nk(X),G:nk(_);
                                                a[T]=G:nk(hR(p,114)+G:Tk(2147483648,W)+(G:Tk(2147483648,z)+G:Tk(2147483648,(hR(z,W)))));
                                                c-=1;
                                            else
                                                AR[w[c]]=AR[C[c]]/AR[D[c]];
                                            end;elseif Y~=105 then
                                            i[C[c]][AR[D[c]]]=AR[w[c]];
                                        else
                                            AR[D[c]]=i[C[c]];
                                        end;elseif Y>=110 then
                                        if Y==111 then
                                            E,_,Z=D[c],w[c],C[c];
                                            v,V=AR[E],E+_;
                                            k=AR[V];
                                            ZR(AR,E+1,V-1,Z+1,v);
                                            ZR(k,1,k[KR],Z+_,v);
                                        else
                                            AR[C[c]]=AR[w[c]]~=R[c];
                                        end;elseif Y==109 then
                                        AR[D[c]]=AR[w[c]](CR(AR[C[c]],1,AR[C[c]].n));
                                    else
                                        AR[C[c]]();
                                    end;elseif Y<100 then
                                    if Y<98 then
                                        if Y==97 then
                                            AR[w[c]]=R[c]+AR[C[c]];
                                        else
                                            AR[D[c]]=AR[w[c]]<=AR[C[c]];
                                        end;elseif Y~=99 then
                                        i[D[c]][s[c]]=AR[w[c]];
                                    else
                                        local z=g;
                                        if z then
                                            for a in oR,z,nil do
                                                if z then
                                                    local W=z[a];
                                                    if W then
                                                        W[3]=W;
                                                        W[4]=AR[a];
                                                        W[5]=4;
                                                        z[a]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return kR,ER,NR(AR[D[c]],AR[w[c]],AR[C[c]]);
                                    end;elseif Y>=102 then
                                    if Y~=103 then
                                        E,_,Z=C[c],w[c],D[c];
                                        v,V,k=E+Z-1,E+_,NR(AR[E](CR(AR,E+1,E+_)));
                                        ZR(k,1,Z,E,AR);
                                    else
                                        E,_,Z,v=D[c],t();
                                        if _ then
                                            AR[E+1]=Z;
                                            AR[E+2]=v;
                                            c=C[c];
                                        end;
                                    end;elseif Y==101 then
                                    AR[w[c]]=i[D[c]][s[c]];
                                else
                                    AR[C[c]]=AR[D[c]]<f[c];
                                end;elseif Y<120 then
                                if Y<116 then
                                    if Y<114 then
                                        if Y==113 then
                                            local z,a=AR[w[c]],AR[D[c]];
                                            if z==a then
                                                c=C[c];
                                            end;
                                        else
                                            AR[w[c]]=AR[D[c]]>=s[c];
                                        end;elseif Y~=115 then
                                        AR[C[c]]=-AR[D[c]];
                                    else
                                        AR[D[c]]=AR[C[c]]==AR[w[c]];
                                    end;elseif Y>=118 then
                                    if Y~=119 then
                                        E=i[D[c]];
                                        E[3][E[5]]=s[c];
                                    else
                                        local z,a=AR[D[c]],AR[C[c]];
                                        if z~=a then
                                            c=w[c];
                                        end;
                                    end;elseif Y==117 then
                                    AR[C[c]]=AR[w[c]]==D[c];
                                else
                                    AR[C[c]][AR[D[c]]]=f[c];
                                end;elseif Y<124 then
                                if Y>=122 then
                                    if Y~=123 then
                                        E,_,Z=w[c],C[c],D[c];
                                        v=_<2097152 and 7 or 14;
                                        V,k=PR(_,zR(1,v)-1),VR(_,v);
                                        local z,a,W=w,c,G:nk(E);
                                        z[a]=G:nk(G:Tk(2118671792,W)+G:Tk(2118671792,49)+(G:Tk(57623712,(PR(49,W)))+G:Tk(2176295505,(hR(W,49)))));
                                        local a,p,T,X=D,c,G:nk(Z),G:nk(E);
                                        a[p]=G:nk(T+G:Tk(2147483649,35)+(G:Tk(4294967294,(PR(T,35)))+(G:Tk(2147483648,X)+G:Tk(2147483648,(hR(X,35))))));
                                        W,X,z,p=C,c,c,G:nk(V);
                                        a=G:nk(z);
                                        W[X]=G:nk(hR(p,59)+G:Tk(371969038,4294967295)+(G:Tk(3922998258,a)+G:Tk(3922998258,(_R(a)))));
                                        K[c]=G:nk(hR(G:nk(k),26)+G:Tk(2069002182,4294967295)+(G:Tk(2225965114,26)+G:Tk(2225965114,(_R(26)))));
                                        c-=1;
                                    else
                                        S={[9]=S,[5]=GR,[7]=M,[8]=t};
                                        E,_=C[c],pR(TR);
                                        _(G,AR[E],AR[E+1],AR[E+2]);
                                        t=_;
                                        c=D[c];
                                    end;elseif Y~=121 then
                                    E,_,Z=w[c],C[c],D[c];
                                    v=E+_;
                                    AR[E]=NR(AR[E](CR(AR,E+1,v)));
                                else
                                    c=D[c];
                                end;elseif Y<126 then
                                if Y~=125 then
                                    AR[w[c]]=AR[C[c]]+R[c];
                                else
                                    E=i[D[c]];
                                    E[3][E[5]]=AR[w[c]];
                                end;elseif Y==127 then
                                local i=g;
                                if i then
                                    for Z in oR,i,nil do
                                        if i then
                                            local k=i[Z];
                                            if k then
                                                k[3]=k;
                                                k[4]=AR[Z];
                                                k[5]=4;
                                                i[Z]=nil;
                                            end;
                                        end;
                                    end;
                                end;
                                return kR,ER,NR(AR[C[c]]);
                            else
                                AR[D[c]]=#AR[w[c]];
                            end;
                            c+=1;
                        end;
                    end;
                end,...);
                if o then
                    if N then
                        if e then
                            return AR[h](CR(P,1,P[KR]));
                        else
                            return AR[h](CR(AR,h+1,P));
                        end;elseif h then
                        if e then
                            return CR(h,1,h[KR]);
                        else
                            return CR(AR,h,P);
                        end;
                    end;
                else
                    local i,o=g,AR;
                    if i then
                        for Z in oR,i,nil do
                            if i then
                                u=i[Z];
                                if u then
                                    u[3]=u;
                                    u[4]=o[Z];
                                    u[5]=4;
                                    i[Z]=nil;
                                end;
                            end;
                        end;
                    end;
                    j(G,N,c,A);
                end;
            end;elseif I<=1 then
            return O;
        else
            A=r[r[5]];
            C=r[r[15]];
            K=r[r[14]];
            I,O,U,H,d,y,n,l,F,q=0,13,10,11,8,12,16,7,9,r[6];
        end;
    end;
end,Z=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=99 then
        local P=G[97](i,2+N);
        return not not(128<=P)and 207 or 278,h,r[1],r[2],N,e,P;elseif o<=100 then
        local o,P=G[127](A),G[127](A);
        C[C[9]]=o;
        C[C[12]]=P;
        P=1+0;
        local C=1-P;
        return 163,{P,A+0,nil,h,C},r[1],r[2],o,e,K;
    else
        local A,C,o,P=G[97](i,N+3),16384*(e-128),2097152*(K-128),128*(Z-128);
        local G,i=A%128,(A-A%128)*2097152;
        local A,Z=P+(G+o+(C+i)),4+N;
        return 221,h,r[1],r[2],Z,A,K;
    end;
end,d=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if N<=53 then
        A[C]=Z;
        local Z,E=G[127](k),G[127](k);
        A[A[14]]=Z;
        A[A[13]]=E;
        E=1+0;
        local A=1-E;
        return 13,{E,nil,k+0,h,A},K[1],K[2],P,Z,i;elseif N<=54 then
        C[i]=P;
        return 122,h,K[1],K[2],P,C,i;
    else
        local A,N,Z,k=G[97](r,3+P),16384*(i-128),(o-128)*2097152,128*(e-128);
        local G,i=Z+(A%128+((A-A%128)*2097152+(k+N))),4+P;
        return 287,h,K[1],K[2],i,C,G;
    end;
end,WH=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if i then
        if A<=143 then
            local i,k,E,z=G[97](e,N+3),16384*(h-128),2097152*(o-128),128*(r-128);
            local r=i%128;
            local o,V=k+(2097152*(i-i%128)+r)+(E+z),4+N;
            return 57,K[1],K[2],V,C,o,Z,P;
        else
            local i=G[97](e,C+2);
            return 128>i and 49 or 249,K[1],K[2],N,C,h,i,P;
        end;elseif A<=145 then
        local i=G[97](e,2+N);
        return not not(i>=128)and 318 or 275,K[1],K[2],N,C,h,Z,i;elseif A<=146 then
        local i=G[97](e,2+C);
        return not(i<128)and 22 or 21,K[1],K[2],N,C,h,i,P;
    else
        local G=C+1;
        return 274,K[1],K[2],N,G,h,Z,P;
    end;
end,K=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=38 then
        local k,E=128*(K-128)+C,2+i;
        return 106,Z[1],Z[2],E,h,k,C;elseif P<=39 then
        r[h]=o;
        local r=G[97](e,i);
        return not not(r>=128)and 240 or 47,Z[1],Z[2],i,r,K,C;
    else
        local G=(C-128)*16384;
        local r,C=(N-128)*128+A+G,3+i;
        return 41,Z[1],Z[2],C,h,K,r;
    end;
end,xk=function(G,i,r,A,C,K,o)
    if o<=30 then
        if o<=29 then
            return 2;
        else
            local N,Z,e,h=G[97](i,3+r),16384*(K-128),2097152*(A-128),(C-128)*128;
            local G,i=N%128,2097152*(N-N%128);
            N=G+(e+Z)+(i+h);
            return 1,10,4+r,N,A;
        end;elseif o<=31 then
        local G=C+(A-128)*128;
        return 1,4,2+r,K,G;elseif o<=32 then
        return 1,26,1+r,K,A;
    else
        return 1,5,r+1,K,A;
    end;
end,T="n",U1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if K<=206 then
        if K<=205 then
            return 2;
        else
            local z,V=(A-128)*16384,128*(P-128);
            local _=z+i+V;
            return 1,169,3+e,_;
        end;elseif K<=207 then
        G[r]=nil;
        return 1,138,e,A;
    else
        E(o,h,(G[47](A,k,(Z(i,C)))));
        local C,K=2,(k*P+N)%256;
        G[72](o,C,(G[47](G[97](i,e+C),A,K)));
        C=3;
        G[72](o,C,(G[47]((N+P*K)%256,G[97](i,C+e),A)));
        return 1,138,G[64](o,r),A;
    end;
end,[9]=tostring,W1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if i<=153 then
        if i<=152 then
            local E=N+128*(h-128);
            return 69,2+P,e,E,r,k,K,C;
        else
            local E,z,V,_=G[97](h,P+3),16384*(e-128),2097152*(A-128),(N-128)*128;
            local A=E%128;
            local a=(E-E%128)*2097152+(z+A)+(_+V);
            return 118,4+P,a,h,r,k,K,C;
        end;elseif i<=154 then
        local i=k%K;
        G[72](Z,r,(G[47](i,P,(G[97](h,o+r)))));
        local A,E=9,(N+e*i)%256;
        G[72](Z,A,(G[47](G[97](h,o+A),P,E)));
        return 117,P,e,h,10,(N+E*e)%256,G[72],G[97];
    else
        local G,i=16384*(h-128),(N-128)*128;
        local A=G+Z+i;
        return 69,3+P,e,A,r,k,K,C;
    end;
end,[82]=table.move,[7]=buffer.writei16,[16]=bit32.bnot,[60]=rawget,f1=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if K<=220 then
        local K=o+1;
        local k=G[97](e,K);
        return k<128 and 181 or 109,Z,K,k,i,C,r,N,P,h,A;
    else
        local i,r,A,C,K,N=o+1,69,79,(33+Z)%256,G[118](4),0;
        local o=(A+C*r)%256;
        G[72](K,N,(G[47](o,G[97](e,i+N),33)));
        N=1;
        return 208,i,33,r,A,K,N,(A+o*r)%256,G[72],G[97],N+i;
    end;
end,UH=function(G,i,r,A,C,K,o,N)
    if r<=210 then
        local r=G[97](A,K+1);
        return 128>r and 232 or 191,N[1],N[2],K,r;
    else
        local r,Z,e,h=G[97](A,K+3),(o-128)*16384,(C-128)*2097152,128*(i-128);
        local G=r%128;
        local i,A=e+(Z+(2097152*(r-r%128)+h+G)),K+4;
        return 41,N[1],N[2],A,i;
    end;
end,kk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if h<=109 then
        local h=G[97](o,N+1);
        return not not(h>=128)and 203 or 158,h,Z,e,P,K;
    else
        G[72](r,Z,(G[47](e,G[97](A,Z+C),N)));
        local K,Z=2,(i+o*e)%256;
        G[72](r,K,(G[47](Z,N,(G[97](A,C+K)))));
        K=3;
        return 179,A,K,(o*Z+i)%256,G[72],(G[97](A,K+C));
    end;
end,XH=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=196 then
        local h=G[97](K,2+r);
        return not not(h>=128)and 29 or 132,C[1],C[2],r,Z,h;elseif o<=197 then
        local o=G[97](K,i);
        return not(128>o)and 243 or 114,C[1],C[2],r,o,A;
    else
        local G=(Z-128)*16384;
        local i,K=128*(N-128)+e+G,3+r;
        return 17,C[1],C[2],K,i,A;
    end;
end,PH=function(G,i,r,A,C,K,o,N,Z)
    if Z<=185 then
        if Z<=184 then
            return 306,K,o[1],o[2],1,N,C;
        else
            local e=G[97](r,2+i);
            return not(e>=128)and 76 or 323,K,o[1],o[2],i,N,e;
        end;elseif Z<=186 then
        local e,h,P,k=G[97](r,3+i),16384*(N-128),(C-128)*2097152,(A-128)*128;
        local A=e%128;
        local E,z=P+(k+2097152*(e-e%128)+(A+h)),4+i;
        return 106,K,o[1],o[2],z,E,C;elseif Z<=187 then
        return 190,K[5],o[1],o[2],i,N,C;
    else
        local A=G[97](r,i+1);
        return not not(A>=128)and 219 or 182,K,o[1],o[2],i,N,A;
    end;
end,LH=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if N<=278 then
        local k=(K-128)*16384;
        local E,z=(P-128)*128+A+k,h+3;
        return 279,C[1],C[2],e,z,E,A;elseif N<=279 then
        Z[e]=K;
        local N=G[97](i,h);
        return N<128 and 286 or 204,C[1],C[2],N,h,K,A;
    else
        local N,Z,P,k=G[97](i,3+h),16384*(A-128),2097152*(r-128),(o-128)*128;
        local G,i=N%128,(N-N%128)*2097152;
        local r,A=k+P+Z+(G+i),4+h;
        return 311,C[1],C[2],e,A,K,r;
    end;
end,Nk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=97 then
        if P<=96 then
            local k=(r+K*i)%256;
            G[72](A,e,(G[47](G[97](o,N+e),k,C)));
            local E,z=7,(k*i+r)%256;
            G[72](A,E,(G[47](C,G[97](o,E+N),z)));
            return 56,N,C,o,8,i*z+r,256;
        else
            local i=G[97](K,C);
            return not(128<=i)and 194 or 176,N,C,i,K,e,Z;
        end;elseif P<=98 then
        local i,r,A,P=1+C,(30+N)%256,G[118](1),0;
        local k=(79+r*69)%256;
        G[72](A,P,(G[47](G[97](o,P+i),30,k)));
        return 138,G[97](A,h),C,o,K,e,Z;
    else
        local i=G[97](K,1);
        return not(128>i)and 114 or 233,N,i,o,K,e,Z;
    end;
end,x={},H=function(G,i,r,A,C,K,o,N,Z,e)
    if r<=35 then
        local h=G[97](i,N+2);
        return not(128<=h)and 327 or 59,A[1],A[2],K,o,C,Z,h;elseif r<=36 then
        local r,h=(o-128)*128+N,K+2;
        return 284,A[1],A[2],h,r,C,Z,e;
    else
        K[C]=Z;
        local r=G[97](i,N);
        return not not(128<=r)and 92 or 225,A[1],A[2],K,o,10,r,e;
    end;
end,[55]=(0),[115]=Vector3.new,J1=function(G,...)
    local i,r,A,C,K,o,N,Z,e,h,P,k=G:CH();
    local E,z,V,_,a,v,Y,W,p,T,X,L=r,A,G[78](...),C,K,o,N,Z,e,h,P,k;
    while i do
        if E<=16 then
            if E<=7 then
                if E<=3 then
                    E,_,a,v,Y,X,L=G:BH(a,v,E,L,W,Y,X,_,G:rH(V));
                else
                    E,z,a,Y,W,p=G:vH(_,v,T,a,E,W,Y,p,z);
                end;elseif E<=11 then
                E,_,a,Y=G:Mk(Y,a,W,_,p,E,v);
            else
                E,z,W,T,X=G:Wk(a,W,z,T,E,_,X);
            end;elseif E<=24 then
            if E<=20 then
                E,a,Y,W,p=G:Rk(T,a,_,z,W,p,E,Y);
            else
                E,a,W,p,T=G:Ak(X,W,p,E,_,T,a);
            end;elseif E<=28 then
            E,a,Y,W,p,T=G:Vk(T,p,a,Y,W,X,E,_,L);
        else
            Z,K,e,N,C=G:xk(_,a,T,X,p,E);
            if Z==2 then
                return _;elseif Z==1 then
                E,a,p,T=K,e,N,C;
            end;
        end;
    end;
end,Ck=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if A<=131 then
        if A<=130 then
            return 138,G[99](r,C,Z),k,o,K,P,h,i;
        else
            local E=G[97](r,Z+2);
            return E<128 and 155 or 216,C,k,E,K,P,h,i;
        end;elseif A<=132 then
        local A,E,z=e[3],e[5],e[1];
        local V,_=A+E,E<=0;
        local A,E,a=not _,V>=z,V<=z;
        z=_ and E or A and a;
        e[3]=V;
        if z then
            return 177,C,V,o,K,P,h,i;
        else
            return 112,C,k,o,K,P,h,i;
        end;
    else
        local i,A=12,(k*K+N)%256;
        G[72](o,i,(G[47](A,Z,(G[97](r,C+i)))));
        i=13;
        local K=(k*A+N)%256;
        G[72](o,i,(G[47](G[97](r,i+C),K,Z)));
        return 91,C,k,o,14,(N+K*k)%256,G[72],G[97];
    end;
end,KH=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if A<=221 then
        if A<=220 then
            local k=G[97](C,Z);
            return not(k<128)and 148 or 60,e,K[1],K[2],i,Z,o,r,k;
        else
            h[o]=r;
            local h=G[97](C,Z);
            return not not(128<=h)and 74 or 317,e,K[1],K[2],i,Z,7,h,P;
        end;elseif A<=222 then
        return 30,e[3],K[1],K[2],N,i,o,r,P;elseif A<=223 then
        return not not(1~=i)and 162 or 312,e,K[1],K[2],i,Z,o,r,P;
    else
        local G=1+Z;
        return 39,e,K[1],K[2],i,G,o,r,P;
    end;
end,J=function(G,i,r,A,C,K,o,N)
    if A<=72 then
        if A<=71 then
            local Z=G[97](N,C);
            return not(Z>=128)and 69 or 82,K[1],K[2],C,Z,i,r;
        else
            local Z=G[97](N,C+2);
            return 128>Z and 288 or 101,K[1],K[2],C,o,i,Z;
        end;elseif A<=73 then
        local Z,e=r+(i-128)*128,2+C;
        return 3,K[1],K[2],e,o,Z,r;elseif A<=74 then
        local A=G[97](N,C+1);
        return A<128 and 88 or 32,K[1],K[2],C,o,A,r;
    else
        local r=G[97](N,2+C);
        return not(128<=r)and 198 or 86,K[1],K[2],C,o,i,r;
    end;
end,aH=true,X=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if r<=16 then
        if r<=15 then
            local k=K+1;
            return 231,A[1],A[2],N,k,i,o,C;
        else
            local k=(o-128)*16384;
            local E,z=128*(C-128)+k+h,K+3;
            return 311,A[1],A[2],N,z,i,E,C;
        end;elseif r<=17 then
        Z[i]=e;
        Z[Z[1]]=N;
        local h,k=Z[2],G[97](P,K);
        return not(128>k)and 217 or 244,A[1],A[2],h,K,k,o,C;elseif r<=18 then
        K[e]=o;
        return 281,A[1],A[2],N,K,i,o,C;
    else
        local r=G[97](P,K+1);
        return not(128>r)and 66 or 234,A[1],A[2],N,K,i,o,r;
    end;
end,jk=function(G,i,r,A)
    local C,K,o,N,Z,e,h,P,k,E=G[24],G.yH,G[5],G[91],G.iH,6,i,A,r;
    while true do
        if e<=3 then
            if e<=1 then
                if e<=0 then
                    C(h,0);
                    e=2;
                else
                    P(k..E..": "..h,0);
                    e=2;
                end;elseif e<=2 then
                return;
            else
                C(h,1);
                e=2;
            end;elseif e<=5 then
            if e<=4 then
                e,E=1,K;
            else
                i=P[k];
                if i then
                    e,P,k,E=1,C,"LPH:",i;
                else
                    e,P,k=4,C,"LPH:";
                end;
            end;elseif e<=6 then
            e=o(h)=="string"and 7 or 3;
        else
            e=N(h,Z)and 5 or 0;
        end;
    end;
end,S1=function(G,i,r,A,C,K,o,N,Z)
    if N<=187 then
        if N<=186 then
            return 191,i+1,r,o;
        else
            local e=(o-128)*128+Z;
            return 72,i,2+r,e;
        end;elseif N<=188 then
        local N,e,h,P=G[97](Z,3+i),(o-128)*16384,(C-128)*2097152,128*(A-128);
        local A,C=N%128,2097152*(N-N%128);
        local N,Z=e+(P+h)+C+A,4+i;
        return 147,i,r,N;
    else
        local A=(r-1)*2;
        K[1+A]=G[66](o,3);
        K[2+A]=G[68](o,2);
        return 26,i,r,o;
    end;
end,d1=function(G,i,r,A,C,K,o,N)
    if C<=227 then
        local C=G[97](r,1+K);
        return not not(C>=128)and 131 or 152,N,K,C;
    else
        local C,Z,e,h=G[97](r,3+N),(K-128)*16384,2097152*(i-128),128*(A-128);
        local G=C%128;
        local i=e+(2097152*(C-C%128)+h+(G+Z));
        return 169,N+4,i,o;
    end;
end,vH=function(G,i,r,A,C,K,o,N,Z,e)
    if K<=5 then
        if K<=4 then
            N[Z]=A;
            return 19,e,C,N,o,Z;
        else
            local h=G[127](N);
            r[7]=h;
            local r=1+0;
            local P=1-r;
            return 19,{e,N+0,P,r,nil},C,h,o,Z;
        end;elseif K<=6 then
        local r=G[97](i,C);
        return not not(r>=128)and 21 or 11,e,C,6,o,r;
    else
        local G=16384*(o-128);
        local i=A+((Z-128)*128+G);
        return 5,e,3+C,N,i,Z;
    end;
end,f=function(G,i,r,A,C,K,o,N)
    if N<=42 then
        if N<=41 then
            A[i]=o;
            return 87,K[1],K[2],C,i;
        else
            local A=1+C;
            return 279,K[1],K[2],A,i;
        end;elseif N<=43 then
        local A=G[97](r,C+1);
        return not(A>=128)and 309 or 1,K[1],K[2],C,A;elseif N<=44 then
        local G=1+C;
        return 103,K[1],K[2],G,i;
    else
        local G=1+C;
        return 133,K[1],K[2],G,i;
    end;
end,gk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=37 then
        if P<=36 then
            local k=G[97](Z,N+1);
            return k<128 and 143 or 224,K,k,C,i,h;
        else
            local k=G[97](o,N+1);
            if not(128<=k)then
                return 139,K,k,C,i,h;
            else
                return 231,K,o,k,i,h;
            end;
        end;elseif P<=38 then
        local P=(K*r+i)%256;
        G[72](h,A,(G[47](G[97](o,A+N),P,Z)));
        return 145,P,o,C,i,h;
    else
        A(r,i,e);
        local i,A=4,(C+h*o)%256;
        G[72](r,i,(G[47](A,G[97](Z,K+i),N)));
        i=5;
        local e=(A*o+C)%256;
        G[72](r,i,(G[47](N,e,(G[97](Z,K+i)))));
        return 55,K,o,C,6,C+o*e;
    end;
end,nH=function(G,i,r,A,C,K,o,N)
    if K<=169 then
        local K=G[97](A,2+C);
        return not(K<128)and 280 or 16,N[1],N[2],C,i,K;
    else
        local K,Z,e,h=G[97](A,3+C),(i-128)*16384,2097152*(r-128),(o-128)*128;
        local G=K%128;
        local i,r=(K-K%128)*2097152+e+(Z+h+G),C+4;
        return 194,N[1],N[2],r,i,o;
    end;
end,g1=function(G,i,r,A,C,K,o,N)
    if o<=222 then
        local o=G[97](A,i+2);
        return not not(o>=128)and 95 or 28,C,A,o;
    else
        local i,o,Z,e=G[97](r,3+C),16384*(A-128),(N-128)*2097152,128*(K-128);
        local G=i%128+(i-i%128)*2097152+(o+Z)+e;
        return 189,4+C,G,N;
    end;
end,M={57331,2962115051,2280985959,397317490,1521480455,576363534,238493990,1259499365,1265075480},[38]=coroutine.close,[76]=buffer.readi16,FH=function(G,i,r,A,C,K,o,N,Z)
    if r<=247 then
        if r<=246 then
            local e=A+1;
            return 189,o[1],o[2],e,K,Z,i;
        else
            local e=G[97](N,A+2);
            return not(128>e)and 9 or 178,o[1],o[2],A,K,Z,e;
        end;elseif r<=248 then
        local e,h=128*(i-128)+C,A+2;
        return 41,o[1],o[2],h,K,Z,e;elseif r<=249 then
        local r,e,h,P=G[97](N,3+A),16384*(K-128),(Z-128)*2097152,128*(i-128);
        local G,N=r%128,2097152*(r-r%128);
        local r,k=e+G+(h+(P+N)),A+4;
        return 294,o[1],o[2],k,r,Z,i;
    else
        local G,r=(Z-128)*16384+((i-128)*128+C),A+3;
        return 245,o[1],o[2],r,K,G,i;
    end;
end,mH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=293 then
        if o<=292 then
            local P=G[97](i,C+2);
            return not(P>=128)and 289 or 195,K[1],K[2],e,P,h;
        else
            local P,k=(r-128)*16384+(128*(N-128)+h),e+3;
            return 133,K[1],K[2],k,P,h;
        end;elseif o<=294 then
        C[Z]=A;
        return 202,K[1],K[2],e,r,h;elseif o<=295 then
        local A=G[97](i,2+e);
        return 128>A and 24 or 108,K[1],K[2],e,r,A;
    else
        local A,C,o,Z=G[97](i,e+3),16384*(r-128),(N-128)*2097152,(h-128)*128;
        local G=A%128;
        local i,r=o+(Z+((A-A%128)*2097152+G+C)),e+4;
        return 113,K[1],K[2],r,i,h;
    end;
end,q=function(G,i,r,A,C,K,o,N,Z)
    if A<=25 then
        local A,e,h,P=G[97](o,3+r),16384*(i-128),2097152*(N-128),128*(C-128);
        local C=A%128;
        local N,k=e+((A-A%128)*2097152+(P+h))+C,4+r;
        return 46,K[1],K[2],k,N,Z;
    else
        local A=G[97](o,r+1);
        return not not(A>=128)and 179 or 38,K[1],K[2],r,i,A;
    end;
end,v=function(G,i,r,A,C,K,o,N,Z)
    if C<=135 then
        local e=G[97](K,2+o);
        return not(128<=e)and 301 or 55,N[1],N[2],o,A,Z,e;elseif C<=136 then
        local C,e,h,P=G[97](K,3+o),(A-128)*16384,2097152*(Z-128),(r-128)*128;
        local r=C%128;
        local k,E=(C-C%128)*2097152+(P+(r+h)+e),o+4;
        return 304,N[1],N[2],E,k,Z,i;
    else
        local r=G[97](K,1+o);
        return r<128 and 290 or 242,N[1],N[2],o,A,r,i;
    end;
end,CH=function(G)
    return true,1,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,uk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if A<=116 then
        if A<=115 then
            return 118,Z,N,1+e,K,P,C,o;
        else
            return 138,Z,N+e*4294967296,e,K,P,C,o;
        end;elseif A<=117 then
        i(o,k,(G[47](e,h(r,k+N),E)));
        local i=11;
        G[72](o,i,(G[47](e,(E*K+C)%256,(G[97](r,N+i)))));
        return 138,Z,G[85](G[64](o,P),G[64](o,4),(G[64](o,8))),e,K,P,C,o;
    else
        local i,r,A,C=(N+255)%256,G[118](K),K-1,1+0;
        local G=0-C;
        return 235,{C,A+0,G,Z,nil},i,e,255,69,79,r;
    end;
end,D=function(G,i,r,A,C,K,o,N,Z)
    if K<=79 then
        return not(r[r[1]]~=1)and 84 or 251,A[1],A[2],i,o,Z;elseif K<=80 then
        local r=G[97](C,1+o);
        return not(128<=r)and 315 or 206,A[1],A[2],i,o,r;
    else
        local G,r=(i-128)*128+N,o+2;
        return 71,A[1],A[2],G,r,Z;
    end;
end,[79]=function(G,G)
    return function()
        local i,r,A=1;
        while true do
            if i<=3 then
                if i<=1 then
                    if i<=0 then
                        return;
                    else
                        G[1][3][G[1][5]]=(691169*G[1][3][G[1][5]]+191119221)%268435456;
                        G[1][3][G[1][5]]=(102133*G[1][3][G[1][5]]+175322271)%268435456;
                        G[1][3][G[1][5]]=(762267*G[1][3][G[1][5]]+236740207)%268435456;
                        i,r=4,(843879*G[1][3][G[1][5]]+31090595)%268435456;
                    end;elseif i<=2 then
                    G[1][3][G[1][5]]=r%A;
                    G[1][3][G[1][5]]=(597621*G[1][3][G[1][5]]+97301233)%268435456;
                    G[1][3][G[1][5]]=(762897*G[1][3][G[1][5]]+166460531)%268435456;
                    G[1][3][G[1][5]]=(503271*G[1][3][G[1][5]]+8935175)%268435456;
                    i,r=5,625123*G[1][3][G[1][5]]+945205;
                else
                    G[1][3][G[1][5]]=(r*A+221117163)%268435456;
                    G[1][3][G[1][5]]=(719847*G[1][3][G[1][5]]+80068279)%268435456;
                    G[1][3][G[1][5]]=(377727*G[1][3][G[1][5]]+169532131)%268435456;
                    G[1][3][G[1][5]],i=(682387*G[1][3][G[1][5]]+57806663)%268435456,0;
                end;elseif i<=5 then
                if i<=4 then
                    G[1][3][G[1][5]]=r;
                    G[1][3][G[1][5]]=(393447*G[1][3][G[1][5]]+163907699)%268435456;
                    G[1][3][G[1][5]]=(876679*G[1][3][G[1][5]]+183575741)%268435456;
                    G[1][3][G[1][5]]=(554257*G[1][3][G[1][5]]+226957271)%268435456;
                    i,r,A=2,962205*G[1][3][G[1][5]]+12124463,268435456;
                else
                    G[1][3][G[1][5]]=r%268435456;
                    G[1][3][G[1][5]]=(334719*G[1][3][G[1][5]]+119878445)%268435456;
                    G[1][3][G[1][5]]=(21623*G[1][3][G[1][5]]+173579067)%268435456;
                    G[1][3][G[1][5]]=(726649*G[1][3][G[1][5]]+107027123)%268435456;
                    i,r,A=7,618301*G[1][3][G[1][5]],167373901;
                end;elseif i<=6 then
                G[1][3][G[1][5]]=(r+16197101)%268435456;
                G[1][3][G[1][5]]=(251819*G[1][3][G[1][5]]+177637459)%268435456;
                G[1][3][G[1][5]]=(40479*G[1][3][G[1][5]]+80924825)%268435456;
                G[1][3][G[1][5]]=(511961*G[1][3][G[1][5]]+124392087)%268435456;
                i,r,A=3,667651,G[1][3][G[1][5]];
            else
                G[1][3][G[1][5]]=(r+A)%268435456;
                G[1][3][G[1][5]]=(19493*G[1][3][G[1][5]]+154655625)%268435456;
                G[1][3][G[1][5]]=(398933*G[1][3][G[1][5]]+191727797)%268435456;
                G[1][3][G[1][5]]=(1011959*G[1][3][G[1][5]]+6627445)%268435456;
                i,r=6,976925*G[1][3][G[1][5]];
            end;
        end;
    end;
end,[69]=string.gsub,Wk=function(G,i,r,A,C,K,o,N)
    if K<=13 then
        if K<=12 then
            local Z=G[97](o,2+i);
            return not(128<=Z)and 7 or 18,A,r,Z,N;
        else
            return 6,A[1],r,C,N;
        end;elseif K<=14 then
        local Z=G[97](o,i);
        return Z<128 and 9 or 3,A,r,Z,N;elseif K<=15 then
        local K=G[97](o,2+i);
        return not(128<=K)and 22 or 30,A,r,C,K;
    else
        local r=G[97](o,1+i);
        return not(128<=r)and 0 or 23,A,r,C,N;
    end;
end,[17]=rawset,bH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=252 then
        if o<=251 then
            return not(e[e[1]]~=2)and 167 or 291,i[1],i[2],r,h,Z,K;
        else
            local P,k=G[37](N,r),r+4;
            local E=P/2;
            if 0~=P%2 then
                return 102,i[1],i[2],k,E,Z,K;
            else
                return 31,i[1],i[2],k,h,Z,E;
            end;
        end;elseif o<=253 then
        local P,k=16384*(K-128)+((A-128)*128+C),3+h;
        return 274,i[1],i[2],r,k,Z,P;elseif o<=254 then
        e[Z]=K;
        local A=G[97](N,h);
        return not not(128<=A)and 210 or 8,i[1],i[2],r,h,9,A;
    else
        local G=h+1;
        return 17,i[1],i[2],r,G,Z,K;
    end;
end,[114]=bit32.countrz,sk=function(G,i,r,A,C,K,o,N,Z)
    if C<=59 then
        return not(2<Z)and 211 or 13,r,N,A;elseif C<=60 then
        local C=G[97](i,2+K);
        return not(C<128)and 63 or 68,r,N,C;
    else
        return 138,r[4],Z(o),A;
    end;
end,[67]=string.char,[73]=table.insert,p1=function(G,i,r,A,C,K,o,N,Z,e,h)
    if A<=209 then
        return 190>r and 157 or 25,o,K,C,r,e,N,h;elseif A<=210 then
        return not not(C~=G[96](o,1+r%Z,2+r%Z))and 191 or 186,o,K,C,r,e,N,h;
    else
        local r,A,C,N,Z,e=K+1,69,79,(o+210)%256,G[118](12),0;
        local K=(C+N*A)%256;
        G[72](Z,e,(G[47](K,G[97](i,r+e),210)));
        return 110,r,210,A,C,Z,1,(C+A*K)%256;
    end;
end,wH=function(G,i,r,A,C,K,o,N,Z)
    if K<=243 then
        local e=G[97](o,C+1);
        return not(128<=e)and 159 or 165,N[1],N[2],Z,i,e;elseif K<=244 then
        local C=1+Z;
        return 261,N[1],N[2],C,i,r;
    else
        A[i]=r;
        local i,r=A[7],G[97](o,Z);
        return 128>r and 147 or 188,N[1],N[2],Z,i,r;
    end;
end,[91]=string.match,_1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if r<=168 then
        if r<=167 then
            return 116,o,E-4294967296,N,C,h,A,Z,i,e,K;
        else
            i(h,A,(G[47](e(N,K),Z,E)));
            local z,V=4,(C+k*Z)%256;
            G[72](h,z,(G[47](G[97](N,o+z),V,E)));
            z=5;
            local _=(C+V*k)%256;
            return 232,o,E,N,C,h,z,_,G[72],G[47](G[97](N,z+o),E,_),K;
        end;elseif r<=169 then
        local r=G[118](E);
        G[51](r,0,P,o,E);
        local k=E+o;
        return 138,r,E,N,C,h,A,Z,i,e,K;
    else
        local i,r,A,C,K,N=1+E,69,79,(205+o)%256,G[118](4),0;
        local o=(r*C+A)%256;
        G[72](K,N,(G[47](o,205,(G[97](P,N+i)))));
        N=1;
        return 66,i,205,r,A,K,N,(A+r*o)%256,G[72],G[97],i+N;
    end;
end,TH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if e<=171 then
        K[o]=C;
        return 163,Z,r[1],r[2],h,C;elseif e<=172 then
        return 319,Z[4],r[1],r[2],h,C;
    else
        local K,o,e,P=G[97](A,h+3),(C-128)*16384,2097152*(i-128),(N-128)*128;
        local G,i=K%128,(K-K%128)*2097152;
        local A,C=G+o+P+(e+i),4+h;
        return 171,Z,r[1],r[2],C,A;
    end;
end,[113]=buffer.readbits,Pk="__index",[25]=string.pack,m=function(G,i,r,A,C,K,o,N,Z)
    if A<=94 then
        local e,h,P,k=G[97](r,3+K),16384*(i-128),(C-128)*2097152,(Z-128)*128;
        local E,z=e%128,(e-e%128)*2097152;
        local e,V=E+(h+k+z)+P,K+4;
        return 261,N[1],N[2],V,e,C,o;elseif A<=95 then
        local A=G[97](r,1+K);
        return not(A>=128)and 56 or 295,N[1],N[2],K,i,C,A;
    else
        local G=(C-128)*16384;
        local r,A=128*(Z-128)+o+G,K+3;
        return 37,N[1],N[2],A,i,r,o;
    end;
end,[66]=bit32.band,zk=false,[53]=bit32.bor,Fk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if N<=55 then
        local N=A%256;
        G[72](k,Z,(G[47](G[97](C,Z+o),K,N)));
        local E=7;
        G[72](k,E,(G[47](K,(h*N+P)%256,(G[97](C,E+o)))));
        E,N=G[37](k,i),G[37](k,4);
        if 0==N then
            return 138,E,K,Z,A,e,r;
        else
            return 136,E,N,Z,A,e,r;
        end;
    else
        local i=A%e;
        G[72](k,Z,(G[47](K,G[97](C,o+Z),i)));
        local r,A=9,(P+i*h)%256;
        G[72](k,r,(G[47](A,G[97](C,r+o),K)));
        return 30,o,K,10,(A*h+P)%256,G[72],G[97];
    end;
end,[68]=bit32.rshift,[63]=string.rep,z=function(G,G)
    G[2]=nil;
    return true,20,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,Ek=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if o<=107 then
        return Z<=190 and 192 or 151,P,i,e,r;
    else
        e(N,P,(G[47](G[97](C,P+h),K,i)));
        local r,o=2,(A*i+Z)%256;
        G[72](N,r,(G[47](o,G[97](C,h+r),K)));
        r=3;
        local i=(Z+A*o)%256;
        return 39,r,i,G[72],(G[47](K,G[97](C,h+r),i));
    end;
end,IH=function(G,G,i,r,A,C,K,o,N)
    if K<=281 then
        local Z,e,h=o[2],o[1],o[5];
        local P,k=Z+e,e<=0;
        local e,E,z=not k,P>=h,P<=h;
        Z=k and E or e and z;
        o[2]=P;
        if Z then
            return 138,G[1],G[2],r,i,P,A;
        else
            return 270,G[1],G[2],r,i,N,A;
        end;elseif K<=282 then
        local K,o=(A-128)*128+C,2+r;
        return 311,G[1],G[2],o,i,N,K;
    else
        local C,K=N+(i-128)*128,2+r;
        return 174,G[1],G[2],K,C,N,A;
    end;
end,[124]=buffer.writeu32,s=function(G,i,r,A,C,K,o,N)
    if C<=68 then
        local Z=r+1;
        return 3,A[1],A[2],Z,i;elseif C<=69 then
        local C=1+r;
        return 46,A[1],A[2],C,i;
    else
        local C,Z,e,h=G[97](o,3+r),16384*(i-128),(K-128)*2097152,(N-128)*128;
        local G,i=C%128,(C-C%128)*2097152;
        local C,K=G+(h+(e+Z)+i),4+r;
        return 63,A[1],A[2],K,C;
    end;
end,Ak=function(G,i,r,A,C,K,o,N)
    if C<=22 then
        if C<=21 then
            local Z=G[97](K,N+1);
            return not not(Z>=128)and 15 or 17,N,r,A,Z;
        else
            local Z,e=16384*(A-128),(o-128)*128;
            local h=i+Z+e;
            return 10,3+N,r,h,o;
        end;elseif C<=23 then
        local i=G[97](K,2+N);
        return not not(i>=128)and 8 or 20,N,r,i,o;
    else
        local G=A+128*(r-128);
        return 5,N+2,G,A,o;
    end;
end,tH=function(G,G,i,r,A,C,K,o,N,Z)
    if A<=288 then
        if A<=287 then
            Z[o]=K;
            return 13,r[1],r[2],i,C,G,Z;
        else
            local e,h=16384*(Z-128)+((o-128)*128+K),C+3;
            return 221,r[1],r[2],i,h,G,e;
        end;elseif A<=289 then
        local K=(G-128)*16384;
        local e,h=(Z-128)*128+(o+K),3+i;
        return 28,r[1],r[2],h,C,e,Z;elseif A<=290 then
        local A,K=o+128*(Z-128),2+C;
        return 166,r[1],r[2],i,K,G,A;
    else
        return not(N[N[1]]~=0)and 230 or 177,r[1],r[2],i,C,G,Z;
    end;
end,[99]=buffer.readstring,l=function(G,i,r,A,C,K,o,N,Z)
    if i<=89 then
        local e=G[97](N,o+1);
        return not(128<=e)and 265 or 292,Z[1],Z[2],e,r,K;elseif i<=90 then
        local i=G[97](N,2+C);
        return i<128 and 65 or 94,Z[1],Z[2],A,i,K;
    else
        local i=G[97](N,C+1);
        return i<128 and 12 or 127,Z[1],Z[2],A,r,i;
    end;
end,[71]=buffer.writei8,p=function(G,i,r,A,C,K,o,N,Z)
    if r<=31 then
        if r<=30 then
            local e=i+1;
            return 313,K[1],K[2],e,o,A;
        else
            N[i]=o-o%1;
            return 30,K[1],K[2],i,o,A;
        end;elseif r<=32 then
        local N=G[97](C,2+i);
        return not(N>=128)and 298 or 104,K[1],K[2],i,o,N;elseif r<=33 then
        local r,N,e,h=G[97](C,3+i),16384*(o-128),(A-128)*2097152,(Z-128)*128;
        local o,Z=r%128,2097152*(r-r%128);
        local r,P=h+o+(Z+e+N),i+4;
        return 133,K[1],K[2],P,r,A;
    else
        local r=G[97](C,1+i);
        return not(r<128)and 185 or 52,K[1],K[2],i,r,A;
    end;
end,Lk=function(G,i,r,A,C,K,o,N,Z)
    if K<=78 then
        if K<=77 then
            return not(i<=168)and 107 or 65,r,A,C;
        else
            local i,e,h=N[2],N[4],N[3];
            local P,k=i+e,e<=0;
            local e,E,z=not k,P>=h,P<=h;
            i=k and E or e and z;
            N[2]=P;
            if i then
                return 225,r,P,C;
            else
                return 48,r,A,C;
            end;
        end;elseif K<=79 then
        return Z==26 and 183 or 83,r,A,C;
    else
        local i=G[97](r,2+o);
        if not(128<=i)then
            return 184,i,A,C;
        else
            return 204,r,A,i;
        end;
    end;
end,[118]=buffer.create,[83]=bit32.rrotate,_=function(G,...)
    return(...)();
end,R1=function(G,i,r,A,C,K,o,N,Z,e,h)
    if K<=156 then
        G[72](N,o,(G[47](i,h,(G[97](A,o+r)))));
        local K,o=2,(h*Z+e)%256;
        G[72](N,K,(G[47](i,o,(G[97](A,K+r)))));
        K=3;
        return 12,r,i,Z,e,N,K,(e+Z*o)%256,G[72],G[97](A,K+r),C;
    else
        local C,K,o,N,Z,e=1+i,69,79,(116+r)%256,G[118](4),0;
        local i=(K*N+o)%256;
        G[72](Z,e,(G[47](116,G[97](A,C+e),i)));
        e=1;
        return 172,C,116,K,o,Z,e,(o+i*K)%256,G[72],G[97],C+e;
    end;
end,[126]=string.find,c=function(G,i,r,A,C,K,o,N)
    if C<=82 then
        local C=G[97](K,o+1);
        return not(128>C)and 107 or 128,A[1],A[2],o,C,N;
    else
        local G,C=i+(N-128)*128,2+o;
        return 103,A[1],A[2],C,r,G;
    end;
end,[84]=getmetatable,w1=function(G,i,r,A,C,K,o)
    if r<=229 then
        local r=K+1;
        local N=G[97](i,r);
        return not not(128<=N)and 8 or 174,r,N,C;
    else
        local G,i,r=o[4],o[5],o[1];
        local N,Z=G+i,i<=0;
        local i,e,h=not Z,N>=r,N<=r;
        G=Z and e or i and h;
        o[4]=N;
        if G then
            return 234,A,K,N;
        else
            return 226,A,K,C;
        end;
    end;
end,U=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if h<=27 then
        local k=16384*(i-128);
        local E,z=(r-128)*128+k+A,o+3;
        return 304,e[1],e[2],z,C,E,r;elseif h<=28 then
        N[o]=C;
        N[N[4]]=e[1];
        local h,k=N[2],G[97](Z,P);
        return not(128>k)and 257 or 229,e[1],e[2],h,k,i,r;
    else
        local N,h,P,k=G[97](Z,o+3),(r-128)*16384,(A-128)*2097152,128*(K-128);
        local G=N%128;
        local r,A=(N-N%128)*2097152+P+(k+(G+h)),o+4;
        return 254,e[1],e[2],A,C,i,r;
    end;
end,hH=function(G,i,r,A,C,K,o,N)
    if i<=199 then
        local Z=G[97](r,2);
        return not(128>Z)and 277 or 123,K[1],K[2],o,Z,A;elseif i<=200 then
        local G=o+1;
        return 37,K[1],K[2],G,N,A;
    else
        local G,i=C+(A-128)*128,o+2;
        return 212,K[1],K[2],i,N,G;
    end;
end,BH=function(G,i,r,A,C,K,o,N,Z,...)
    if A<=1 then
        if A<=0 then
            local e=(o-128)*128+K;
            return 26,Z,2+i,r,e,N,C;
        else
            G.A=...;
            local K,e=G.A,G[55];
            local h=G[97](K,e);
            return not not(h>=128)and 16 or 32,K,e,{},h,N,C;
        end;elseif A<=2 then
        local A=G[97](Z,2+i);
        return not(128<=A)and 27 or 28,Z,i,r,o,N,A;
    else
        local A=G[97](Z,i+1);
        return not(128<=A)and 31 or 2,Z,i,r,o,A,C;
    end;
end,[75]=coroutine.isyieldable,A1=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if K<=158 then
        local K=128*(C-128)+r;
        return 64,o,N+2,K,P,i,Z,A,e,h;
    else
        local i,A,K,Z,e,h=1+N,69,79,(103+o)%256,G[118](8),0;
        local o=(K+Z*A)%256;
        G[72](e,h,(G[47](G[97](r,i+h),o,103)));
        return 108,i,103,C,A,K,e,1,(o*A+K)%256,G[72];
    end;
end,yH="?",e1=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=224 then
        local h=G[97](Z,2+K);
        return not(h>=128)and 7 or 19,C,i,r,h;elseif o<=225 then
        local K,o=G[127](Z),1+0;
        return 124,{1-o,C,Z+0,o,nil},i,K,e;
    else
        local i,K=C[2],G[97](A,N);
        return not(128>K)and 99 or 137,i,K,r,e;
    end;
end,V1=function(G,i,r,A,C,K,o)
    if A<=161 then
        if A<=160 then
            return not not(K>5)and 20 or 59,i,K,r;
        else
            local N=G[97](K,o+1);
            if not(N<128)then
                return 120,i,K,N;
            else
                return 187,i,N,r;
            end;
        end;elseif A<=162 then
        return not not(27>=K)and 105 or 23,i,K,r;
    else
        local A=G[C];
        if not not A then
            return 89,A,K,r;
        else
            return 10,i,K,r;
        end;
    end;
end,[125]=coroutine.resume,SH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=190 then
        if o<=189 then
            A[r]=Z;
            local A=G[97](N,h);
            return not(128<=A)and 255 or 11,C[1],C[2],e,h,4,A,K,i;
        else
            local A=G[97](N,h);
            return not(A<128)and 7 or 68,C[1],C[2],e,h,r,8,A,i;
        end;elseif o<=191 then
        local A=G[97](N,2+h);
        return not(A<128)and 70 or 303,C[1],C[2],e,h,r,Z,K,A;elseif o<=192 then
        local G,A=(e-128)*128+r,2+h;
        return 168,C[1],C[2],G,A,r,Z,K,i;
    else
        local G=1+h;
        return 71,C[1],C[2],e,G,r,Z,K,i;
    end;
end,[35]=coroutine.yield,[47]=bit32.bxor,lk=function(G,i,r,A,C,K,o,N,Z,e,h)
    if r<=86 then
        if r<=85 then
            local P,k,E,z,V,_=1+K,69,79,(45+Z)%256,G[118](12),0;
            local a=(k*z+E)%256;
            G[72](V,_,(G[47](a,G[97](e,P+_),45)));
            return 156,P,45,k,o,E,V,1,(E+a*k)%256;
        else
            return 138,G[127](K,G[97](e,Z),Z+1),K,i,o,N,h,A,C;
        end;elseif r<=87 then
        local r=16384*(o-128);
        local P=128*(N-128)+r+e;
        return 72,Z,K,3+i,P,N,h,A,C;
    else
        local i=1+K;
        local r=G[97](e,i);
        return not not(128<=r)and 217 or 50,Z,i,r,o,N,h,A,C;
    end;
end,[81]=buffer.writei32,[85]=vector.create,pk=function(G,i,r,A,C,K,o)
    if r<=22 then
        if r<=21 then
            local N=A+1;
            local Z=G[97](K,N);
            return not(Z<128)and 36 or 102,N,Z,K;
        else
            local N=G[97](K,i+1);
            return 128>N and 0 or 74,A,N,K;
        end;elseif r<=23 then
        return not(45==C)and 15 or 98,A,o,K;
    else
        local G,i=A+(C-128)*128,K+2;
        return 163,A,o,G;
    end;
end,C=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=124 then
        if o<=123 then
            local P=16384*(N-128);
            local k=128*(C-128)+P+i;
            return 306,r[1],r[2],k,3,i,Z,K;
        else
            G[104](h,r[1]);
            return 177,r[1],r[2],N,C,i,Z,K;
        end;elseif o<=125 then
        local h,P,k,E=G[97](e,C+3),(Z-128)*16384,2097152*(A-128),128*(K-128);
        local A=h%128;
        local z,V=(h-h%128)*2097152+(A+(P+k)+E),C+4;
        return 103,r[1],r[2],N,V,i,z,K;elseif o<=126 then
        local A=G[97](e,C+1);
        return A<128 and 81 or 213,r[1],r[2],N,C,A,Z,K;
    else
        local A=G[97](e,2+C);
        return not(128>A)and 305 or 250,r[1],r[2],N,C,i,Z,A;
    end;
end,[98]=function(G,G,i,i,i)
    return function()
        local i=0;
        while true do
            if i<=0 then
                G[1][3][G[1][5]]=(888217*G[1][3][G[1][5]]+148698781)%268435456;
                G[1][3][G[1][5]],i=(607393*G[1][3][G[1][5]]+23411681)%268435456,1;
            else
                return;
            end;
        end;
    end;
end,[112]=assert,mk=function(G,i,r,A,C,K,o,N,Z)
    if o<=93 then
        if o<=92 then
            local e=K+((A-128)*16384+128*(i-128));
            return 76,Z,r,3+N,e;
        else
            return 132,Z[2],r,N,A;
        end;elseif o<=94 then
        local o=16384*(A-128);
        local e=K+128*(i-128)+o;
        return 118,Z,r,3+N,e;
    else
        local K,o,e,h=G[97](i,3+r),(N-128)*16384,(A-128)*2097152,128*(C-128);
        local G=K%128;
        local i=(K-K%128)*2097152+(o+G)+(e+h);
        return 122,Z,4+r,i,A;
    end;
end,F=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if e<=62 then
        if e<=61 then
            local E=G[97](C,1+P);
            return not(E<128)and 116 or 228,o[1],o[2],K,P,k,A,N,E;
        else
            local E,z=A+128*(k-128),P+2;
            return 261,o[1],o[2],K,z,E,A,N,h;
        end;elseif e<=63 then
        Z[A]=N;
        local E=G[97](C,P);
        return not(128>E)and 264 or 129,o[1],o[2],K,P,k,2,E,h;elseif e<=64 then
        local e=(k+P*K)%256;
        G[72](C,A,(G[47](G[97](r,Z+A),e,i)));
        return 149,o[1],o[2],e,P,k,A,N,h;
    else
        local G=16384*(k-128);
        local i,r=128*(A-128)+N+G,P+3;
        return 261,o[1],o[2],K,r,i,A,N,h;
    end;
end,Zk=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=101 then
        if o<=100 then
            local h,P,k,E=N[5],e(r),G[63],C+A;
            local r=G[97](K,E);
            return not not(r>=128)and 161 or 71,h,P,k,E,r,K;
        else
            local r=G[97](i,C+1);
            return not(r<128)and 201 or 113,N,Z,C,A,i,r;
        end;elseif o<=102 then
        return 180,N,Z,C+1,A,i,K;
    else
        local G=e+(16384*(A-128)+(i-128)*128);
        return 64,N,Z,3+C,G,i,K;
    end;
end,NH=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if Z<=298 then
        if Z<=297 then
            return 150,K[1],k[1],k[2],h,r,A,o,e;
        else
            local z,V=16384*(o-128)+((P-128)*128+e),r+3;
            return 276,K,k[1],k[2],h,V,A,z,e;
        end;elseif Z<=299 then
        return 300,K[4],k[1],k[2],h,r,A,o,e;elseif Z<=300 then
        local Z,P=C[3],G[97](N,r);
        return not(P>=128)and 141 or 233,K,k[1],k[2],Z,r,P,o,e;
    else
        local G=(e-128)*16384;
        local C,N=i+((E-128)*128+G),r+3;
        return 287,K,k[1],k[2],h,N,A,o,C;
    end;
end,DH=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if P<=272 then
        if P<=271 then
            local k=A+1;
            return 53,N[1],N[2],i,k,o,r,e,C;
        else
            local k=16384*(o-128);
            local E,z=e+128*(r-128)+k,A+3;
            return 174,N[1],N[2],i,z,E,r,e,C;
        end;elseif P<=273 then
        local k=G[97](Z,2+A);
        return not(128>k)and 120 or 96,N[1],N[2],i,A,o,r,e,k;elseif P<=274 then
        h[r]=e;
        local P,k=h[11],G[97](Z,A);
        return not(128>k)and 19 or 325,N[1],N[2],i,A,o,P,k,C;
    else
        local G,Z=(e-128)*16384+((C-128)*128+K),3+i;
        return 18,N[1],N[2],Z,A,o,r,G,C;
    end;
end,iH=":(%d+)[:\13\10]",u=function(G,i,r,A,C,K,o,N,Z)
    if o<=112 then
        local o=G[97](C,K+2);
        return not(o<128)and 143 or 322,r[1],r[2],A,o;
    else
        Z[A]=N;
        local A=G[97](C,i);
        return not not(128<=A)and 95 or 271,r[1],r[2],1,A;
    end;
end,s1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if Z<=237 then
        A(N,k,(G[47](o,h,(r(C,K)))));
        local r,A=1,(P*h+E)%256;
        G[72](N,r,(G[47](G[97](C,r+i),o,A)));
        return 138,(G[76](N,e));
    else
        return 168==E and 82 or 220,i;
    end;
end,JH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if h<=262 then
        if h<=261 then
            Z[o]=N;
            local Z=G[97](C,r);
            return not(Z>=128)and 42 or 117,K[1],K[2],9,r,Z,e,i,A;
        else
            local Z=r+1;
            return 175,K[1],K[2],o,Z,N,e,i,A;
        end;elseif h<=263 then
        local Z,P=N-25277,G[97](C,r);
        return not not(P>=128)and 151 or 44,K[1],K[2],o,r,Z,15,P,A;elseif h<=264 then
        local Z=G[97](C,1+r);
        return Z<128 and 282 or 169,K[1],K[2],o,r,N,e,i,Z;
    else
        local G,C=e+(N-128)*128,o+2;
        return 28,K[1],K[2],C,r,G,e,i,A;
    end;
end,E=function(G,i,r,A,C,K,o,N,Z,e,h)
    if i<=104 then
        local P,k,E,z=G[97](r,h+3),16384*(C-128),(Z-128)*2097152,128*(K-128);
        local K,V=P%128,(P-P%128)*2097152;
        local P,_=k+z+(K+(E+V)),4+h;
        return 276,e,o[1],o[2],_,P,Z;elseif i<=105 then
        local i=G[97](r,1+h);
        return not(i<128)and 273 or 111,e,o[1],o[2],h,C,i;
    else
        N[C]=Z;
        local i,r=G[127](A),G[127](A);
        N[N[15]]=i;
        N[N[10]]=r;
        r=1+0;
        return 87,{nil,1-r,A+0,r,e},o[1],o[2],h,i,Z;
    end;
end,w=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if e<=57 then
        if e<=56 then
            local k,E=h+128*(o-128),r+2;
            return 53,N[1],N[2],E,A,k;
        else
            K[r]=A;
            return 162,N[1],N[2],C,A,o;
        end;elseif e<=58 then
        local C,K,k,E=G[97](i,r+3),16384*(o-128),(h-128)*2097152,(P-128)*128;
        local h,P=C%128,2097152*(C-C%128);
        local C,z=h+E+K+(P+k),r+4;
        return 212,N[1],N[2],z,A,C;elseif e<=59 then
        local C,K,e,h=G[97](i,3+r),16384*(A-128),(Z-128)*2097152,128*(o-128);
        local G=C%128;
        local i,Z=K+(e+(h+(C-C%128)*2097152))+G,r+4;
        return 263,N[1],N[2],Z,i,o;
    else
        local G=r+1;
        return 41,N[1],N[2],G,A,o;
    end;
end,b1=function(G,i,r,A,C,K,o,N,Z)
    if i<=235 then
        local i,e,h=o[3],o[1],o[2];
        local P,k=i+e,e<=0;
        local i,E,z=not k,P>=h,P<=h;
        e=k and E or i and z;
        o[3]=P;
        if e then
            return 149,Z,N,P;
        else
            return 134,Z,N,A;
        end;
    else
        local i,o,e,h=G[97](K,3+Z),(N-128)*16384,(C-128)*2097152,128*(r-128);
        local G=i%128+(2097152*(i-i%128)+e)+(o+h);
        return 76,4+Z,G,A;
    end;
end,n1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if e<=172 then
        if e<=171 then
            local z=G[97](k,2+P);
            return not(128<=z)and 94 or 153,Z,P,z;
        else
            E(C,o,(G[47](A,i(k,N),P)));
            local i,o=2,(h+A*K)%256;
            G[72](C,i,(G[47](P,G[97](k,i+Z),o)));
            i=3;
            G[72](C,i,(G[47](P,(h+K*o)%256,(G[97](k,i+Z)))));
            return 138,G[94](C,r),P,h;
        end;elseif e<=173 then
        return 150,16384*(Z-128)+(128*(P-128)+K),3,h;
    else
        return 169,Z+1,P,h;
    end;
end,RH=function(G,i,r,A,C,K,o,N)
    if C<=148 then
        local C=G[97](K,i+1);
        return C<128 and 248 or 241,A[1],A[2],N,C;
    else
        local G,i,C=o[4],o[3],o[5];
        local K,Z=G+i,i<=0;
        local G,i,e=not Z,K>=C,K<=C;
        C=Z and i or G and e;
        o[4]=K;
        if C then
            return 64,A[1],A[2],K,r;
        else
            return 77,A[1],A[2],N,r;
        end;
    end;
end,P1=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=184 then
        local o=(i-128)*16384;
        local P,k=h+(N-128)*128+o,3+e;
        return 163,Z,h,P,i,N,K,A,C,r;
    else
        local i,r,A,C,K,o=1+h,69,79,(Z+212)%256,G[118](8),0;
        local N=(C*r+A)%256;
        G[72](K,o,(G[47](212,G[97](e,o+i),N)));
        return 57,i,212,e,r,A,K,1,(A+N*r)%256,G[72];
    end;
end,[31]=bit32.countlz,MH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if C<=139 then
        if C<=138 then
            local P=G[97](N,o);
            return not(128>P)and 10 or 324,A[1],A[2],i,Z,e,P;
        else
            local o=(K-128)*16384;
            local P,k=(h-128)*128+(r+o),i+3;
            return 3,A[1],A[2],k,Z,e,P;
        end;elseif C<=140 then
        local r=G[97](N,i);
        return not(r<128)and 209 or 256,A[1],A[2],i,3,r,K;elseif C<=141 then
        local G=1+i;
        return 174,A[1],A[2],G,Z,e,K;
    else
        local G=(Z-128)*16384;
        local r,C=(e-128)*128+(K+G),3+i;
        return 46,A[1],A[2],C,r,e,K;
    end;
end,t=function(G,i,r,A,C,K)
    if r<=92 then
        local r=G[97](K,C+1);
        return 128>r and 218 or 72,i[1],i[2],A,r;
    else
        local r=G[97](K,C);
        return not not(r>=128)and 61 or 236,i[1],i[2],4,r;
    end;
end,dk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if A<=46 then
        if A<=44 then
            local k=G[97](N,e);
            if not(128<=k)then
                return 33,r,C,e,h,k,Z,o;
            else
                return 34,r,C,e,h,N,k,o;
            end;elseif A<=45 then
            local k=K[0][P];
            local K,P,E=i[2][k],i[1],0;
            local i=P[6];
            local z,V=G[97](i,K),K+1;
            if not(111<z)then
                return 3,r,k,K,E,i,z,o;
            else
                return 77,r,k,K,P,E,i,z;
            end;
        else
            local G=h+128*(e-128);
            return 86,r,C+2,G,h,N,Z,o;
        end;elseif A<=48 then
        if A<=47 then
            local G,i=N+(Z-128)*128,2+e;
            return 11,r,C,e,h,G,Z,o;
        else
            return 138,r[5],e,e,h,N,Z,o;
        end;elseif A<=49 then
        local G,i=16384*(Z-128),(o-128)*128;
        local A,K=N+G+i,3+e;
        return 11,r,C,e,h,A,Z,o;
    else
        return 76,r,C,1+e,h,N,Z,o;
    end;
end,[107]=select,a=function(G,i,r,A,C,K,o,N,Z)
    if K<=114 then
        local e=1+o;
        return 171,i[1],i[2],e,r,N;elseif K<=115 then
        local K,e,h,P=G[97](C,3+r),(o-128)*16384,2097152*(A-128),(Z-128)*128;
        local A=K%128;
        local Z,k=2097152*(K-K%128)+e+(h+A)+P,r+4;
        return 71,i[1],i[2],Z,k,N;
    else
        local A=G[97](C,r+2);
        return not(128<=A)and 208 or 170,i[1],i[2],o,r,A;
    end;
end,Q=function(G,i,r,A,C,K,o,N,Z)
    if o<=22 then
        local e,h,P,k=G[97](Z,i+3),(A-128)*16384,2097152*(K-128),128*(C-128);
        local E,z=e%128,(e-e%128)*2097152;
        local e,V=h+(P+k)+(E+z),4+i;
        return 226,N[1],N[2],V,e,K;elseif o<=23 then
        local o,e,h,P=G[97](Z,i+3),(K-128)*16384,2097152*(C-128),(r-128)*128;
        local G,Z=o%128,(o-o%128)*2097152;
        local o,k=e+(h+G)+(Z+P),4+i;
        return 231,N[1],N[2],k,A,o;
    else
        local G=16384*(K-128);
        local K,o=r+(128*(C-128)+G),3+i;
        return 53,N[1],N[2],o,A,K;
    end;
end,QH=function(G,i,r,A,C,K,o,N,Z)
    if Z<=202 then
        local e,h,P=o[2],o[3],o[5];
        local k,E=e+h,h<=0;
        local h,z,V=not E,k>=P,k<=P;
        e=E and z or h and V;
        o[2]=k;
        if e then
            return 180,K[1],K[2],r,k;
        else
            return 299,K[1],K[2],r,N;
        end;elseif Z<=203 then
        local o=G[97](C,i+1);
        return not(128>o)and 154 or 36,K[1],K[2],o,N;
    else
        local i=G[97](A,r+1);
        return not(i<128)and 0 or 192,K[1],K[2],r,i;
    end;
end,qk=function(G,i,r,A,C,K)
    if K<=14 then
        return not(A~=238)and 221 or 53,i,C;elseif K<=15 then
        local A=1+C;
        local K=G[97](r,A);
        return K<128 and 70 or 22,A,K;
    else
        return 86,i+1,C;
    end;
end,[8]=buffer.readf64,rH=function(G,i)
    return G[116](i,1,i[G.T]);
end,ik=function(G,i,r,A,C,K,o)
    if A<=127 then
        if A<=126 then
            local N=r+1;
            return 147,r,C,o,K;
        else
            local N=r+1;
            local Z=G[97](i,N);
            return Z<128 and 115 or 178,N,Z,o,K;
        end;elseif A<=128 then
        local i=G[97](r,1+o);
        if not not(128<=i)then
            return 80,r,C,o,i;
        else
            return 24,i,C,o,K;
        end;
    else
        return 119,r,C,o+1,K;
    end;
end,Tk=function(G,i,r)
    local A=G[66];
    i,r=A(i,4294967295),A(r,4294967295);
    local C,K=A(i,65535),G[68];
    local o,N,Z=K(i,16),A(r,65535),K(r,16);
    return A(C*N+G[57](A(C*Z+o*N,65535),16),4294967295)%4294967296;
end,[77]=pcall,cH=function(G,i,r,A,C,K,o,N,Z)
    if r<=276 then
        K[i]=o;
        local r=G[97](C,A);
        return not not(128<=r)and 34 or 224,Z[1],Z[2],N,A,16,r;
    else
        local r,K,e,h=G[97](C,3),16384*(N-128),(A-128)*2097152,128*(i-128);
        local G=r%128;
        local A=e+((r-r%128)*2097152+h)+(K+G);
        return 306,Z[1],Z[2],A,4,i,o;
    end;
end,z1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if A<=179 then
        i(o,Z,(G[47](K,k,e)));
        local i,K=4,(h*k+C)%256;
        G[72](o,i,(G[47](K,e,(G[97](P,i+E)))));
        i=5;
        local z=(C+h*K)%256;
        G[72](o,i,(G[47](G[97](P,i+E),z,e)));
        return 96,r,E,e,N,h,C,o,z,6;elseif A<=180 then
        local i,A,K,P,z=G[93],(E+225)%256,G[118](N),N-1,1+0;
        return 4,{nil,z,0-z,r,P+0},A,e,225,i,69,79,K,k;
    else
        return 64,r,E,e+1,N,h,C,o,Z,k;
    end;
end,[20]=buffer.fromstring,P=function(G,i,r,A,C,K,o,N)
    if i<=5 then
        local i,Z,e,h=G[97](N,C+3),(K-128)*16384,(o-128)*2097152,(A-128)*128;
        local G=i%128;
        local A,o=(i-i%128)*2097152+h+(Z+(G+e)),4+C;
        return 3,r[1],r[2],o,A;
    else
        local G=1+C;
        return 212,r[1],r[2],G,K;
    end;
end,[93]=buffer.tostring,qH=function(G,i,r,A,C,K,o,N,Z,e)
    if K<=206 then
        if K<=205 then
            local h=1+i;
            return 254,e[1],e[2],h,Z,A,C;
        else
            local h=G[97](o,i+2);
            return not(128>h)and 23 or 131,e[1],e[2],i,Z,A,h;
        end;elseif K<=207 then
        local h,P,k,E=G[97](o,i+3),16384*(Z-128),(r-128)*2097152,(A-128)*128;
        local r=h%128;
        local z,V=P+2097152*(h-h%128)+(r+E)+k,i+4;
        return 279,e[1],e[2],V,z,A,C;elseif K<=208 then
        local r=(A-128)*16384;
        local A,K=C+128*(N-128)+r,3+i;
        return 194,e[1],e[2],K,Z,A,C;
    else
        local r=G[97](o,i+1);
        return not(128<=r)and 269 or 146,e[1],e[2],i,Z,r,C;
    end;
end,x1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if r<=164 then
        P(A,o,(G[47](Z,N)));
        local Z,E=7,(i*e+k)%256;
        G[72](A,Z,(G[47](G[97](C,K+Z),E,N)));
        Z=8;
        local z=(k+E*e)%256;
        G[72](A,Z,(G[47](N,G[97](C,K+Z),z)));
        return 35,h,9,(k+e*z)%256,P;elseif r<=165 then
        local r=(k+o*h)%256;
        G[72](A,i,(G[47](r,N,(G[97](e,K+i)))));
        local C,Z=7,(r*h+k)%256;
        G[72](A,C,(G[47](G[97](e,C+K),Z,N)));
        return 154,h,8,k+h*Z,256;
    else
        local r=G[97](e,K+1);
        return not(r>=128)and 46 or 27,r,o,i,P;
    end;
end,M1=function(G,i,r,A,C,K,o,N,Z,e,h)
    if r<=149 then
        local P=(Z*K+C)%256;
        G[72](i,o,(G[47](P,N,(G[97](e,h+o)))));
        return 235,A,P;elseif r<=150 then
        local i,r=G[127](K*2),1+0;
        local G=1-r;
        return 26,{K+0,G,r,A,nil},i;
    else
        return C>234 and 14 or 62,A,K;
    end;
end,[57]=bit32.lshift,[46]=coroutine.running,hk=function(G,i,r,A,C,K,o,N)
    if o<=7 then
        local Z,e=16384*(C-128),(r-128)*128;
        local h=Z+A+e;
        return 180,K+3,h,N,r;elseif o<=8 then
        local o=G[97](N,1+i);
        return not(o>=128)and 51 or 84,K,o,N,r;
    else
        local G=A+(r-128)*128;
        return 119,K,C,2+N,G;
    end;
end,G=function(G,i,r,A,C,K,o,N,Z,e,h)
    if A<=109 then
        local P,k,E,z=G[97](o,e+3),(C-128)*16384,(h-128)*2097152,(Z-128)*128;
        local o,Z=P%128,(P-P%128)*2097152;
        local P,V=k+z+(E+(Z+o)),e+4;
        return 284,K[1],K[2],V,P,h,r;elseif A<=110 then
        local A=G[97](i,1);
        return not(A>=128)and 158 or 199,K[1],K[2],e,C,A,r;
    else
        local G,i=128*(r-128)+N,2+h;
        return 37,K[1],K[2],e,C,i,G;
    end;
end,[64]=buffer.readf32,uH=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=325 then
        if o<=323 then
            local h,P,k,E=G[97](K,i+3),16384*(A-128),2097152*(Z-128),128*(e-128);
            local z=h%128;
            local V,_=E+(h-h%128)*2097152+(z+(P+k)),i+4;
            return 39,N[1],N[2],C,_,r,V,e;elseif o<=324 then
            local h=C+1;
            return 18,N[1],N[2],h,i,r,A,e;
        else
            local h=i+1;
            return 113,N[1],N[2],C,h,r,A,e;
        end;elseif o<=326 then
        local h=G[97](K,i);
        return not(h>=128)and 160 or 157,N[1],N[2],C,i,r,A,h;elseif o<=327 then
        local G=(r-128)*16384;
        local K,o=(A-128)*128+Z+G,i+3;
        return 263,N[1],N[2],C,o,K,A,e;
    else
        local G,K=Z+(A-128)*128,i+2;
        return 175,N[1],N[2],C,K,r,G,e;
    end;
end,Kk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if h<=29 then
        local E=o%256;
        G[72](i,A,(G[47](E,N,(G[97](K,A+C)))));
        local z,V=5,(k+E*P)%256;
        G[72](i,z,(G[47](N,V,(G[97](K,z+C)))));
        z=6;
        E=(V*P+k)%256;
        return 164,C,z,E,G[72],(G[47](G[97](K,z+C),E));elseif h<=30 then
        r(i,A,(G[47](N,o,(e(K,C+A)))));
        local h=11;
        G[72](i,h,(G[47]((o*P+k)%256,G[97](K,h+C),N)));
        return 138,G[115](G[64](i,Z),G[64](i,4),(G[64](i,8))),A,o,r,e;
    else
        return P<=65 and 213 or 21,C,A,o,r,e;
    end;
end,sH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if N<=257 then
        if N<=256 then
            local P=1+o;
            return 226,e[1],e[2],h,P,r,A,Z;
        else
            local P=G[97](K,1+h);
            return P<128 and 134 or 112,e[1],e[2],h,o,P,A,Z;
        end;elseif N<=258 then
        local P,k,E,z=G[97](K,o+3),16384*(h-128),2097152*(C-128),(r-128)*128;
        local C,V=P%128,2097152*(P-P%128);
        local P,_=k+(z+(E+C)+V),4+o;
        return 168,e[1],e[2],P,_,r,A,Z;elseif N<=259 then
        local C=G[97](K,o+2);
        return 128>C and 272 or 78,e[1],e[2],h,o,r,C,Z;
    else
        local G,C=128*(Z-128)+i,o+2;
        return 287,e[1],e[2],h,C,r,A,G;
    end;
end,[127]=table.create,[102]=buffer.writestring,[14]=typeof,[10]=setfenv,[89]=function(G,i,r,r,A,A,A)
    local A,C,K;
    local o,N,Z,e,h,P,k,E,z,V,_,a,v,Y,W,p,T,X,L,x,m,B,j,I,b,J,c,f,Q,s,R,D,w,O,U,H=G[127],G[23],G[82],G[78],G[107],G.T,G[47],G[97],G[72],G[57],G[66],G[68],G[16],G[53],G[116],G[43],G[56],G._k,G[10],2;
    while true do
        if x<=0 then
            m=r[r[s]];
            B=r[r[O]];
            j=r[r[R]];
            I=r[r[Q]];
            b=r[r[w]];
            J=r[r[D]];
            c=r[r[U]];
            f=r[r[H]];
            x,Q=1,function(...)
                local d,y,n,l,F,q,M,t,u;
                local S,g,GR=B;
                local B=o(f);
                local f,iR;
                local rR,AR=C,N();
                if rR==207 then
                    while true do
                        local N=m[S];
                        if N>=26 then
                            if N<39 then
                                if N>=32 then
                                    if N>=35 then
                                        if N>=37 then
                                            if N~=38 then
                                                d=i[K[S]];
                                                d[3][d[5]][B[b[S]]]=A[S];
                                            else
                                                d=i[b[S]];
                                                B[K[S]]=d[3][d[5]][B[j[S]]];
                                            end;elseif N==36 then
                                            d,q,iR=K[S],{...},b[S];
                                            Z(q,1,d-1,iR,B);
                                            B[iR+d-1]=e(h(d,...));
                                        else
                                            B[j[S]]=B[K[S]]/b[S];
                                        end;elseif N<33 then
                                        d,q=b[S],K[S];
                                        iR={[P]=q-d+1};
                                        Z(B,d,q,1,iR);
                                        B[j[S]]=iR;elseif N==34 then
                                        d=i[K[S]];
                                        B[b[S]]=d[3][d[5]];
                                    else
                                        B[K[S]]=j[S]-B[b[S]];
                                    end;elseif N<29 then
                                    if N<27 then
                                        S=if B[K[S]]then b[S]else j[S];elseif N~=28 then
                                        B[K[S]]=not B[b[S]];
                                    else
                                        B[j[S]](B[K[S]]);
                                    end;elseif N<30 then
                                    B[j[S]]=B[b[S]]==K[S];elseif N~=31 then
                                    B[j[S]]();
                                else
                                    d=i[K[S]];
                                    d[3][d[5]]=A[S];
                                end;elseif N<46 then
                                if N>=42 then
                                    if N>=44 then
                                        if N~=45 then
                                            B[b[S]]=G[K[S]];
                                        else
                                            B[K[S]]=B[b[S]]==B[j[S]];
                                        end;elseif N==43 then
                                        local h,CR,KR=r,j[S],K[S];
                                        local oR=h[h[4]];
                                        h=oR[7];
                                        local NR=k(h[CR],494377466);
                                        h[CR]=NR;
                                        CR,h=oR[6],NR+1;
                                        oR=E(CR,h);
                                        local ZR,eR;
                                        if oR<128 then
                                            ZR,eR=oR,h+1;
                                        else
                                            NR=E(CR,h+1);
                                            if NR<128 then
                                                ZR,eR=(oR-128)*128+NR,h+2;
                                            else
                                                local hR=E(CR,h+2);
                                                if hR<128 then
                                                    ZR,eR=(oR-128)*16384+(NR-128)*128+hR,h+3;
                                                else
                                                    local PR=E(CR,h+3);
                                                    ZR,eR=(oR-128)*16384+(NR-128)*2097152+(hR-128)*128+PR%128+(PR-PR%128)*2097152,h+4;
                                                end;
                                            end;
                                        end;
                                        for h=eR,eR+ZR-1,1 do
                                            z(CR,h,(k(E(CR,h),KR)));
                                        end;
                                        j[S],K[S],b[S],m[S]=87,79,131,9;
                                    else
                                        d=i[b[S]];
                                        d[3][d[5]][B[K[S]]]=B[j[S]];
                                    end;elseif N<40 then
                                    rR,S=K[S],j[S]+1;
                                    break;elseif N==41 then
                                    B[b[S]]=B[j[S]]();
                                else
                                    d,q,iR=K[S],j[S],b[S];
                                    g=iR<16384 and 7 or(iR<2097152 and 14 or 21);
                                    n,u=_(iR,V(1,g)-1),a(iR,g);
                                    local h,CR,KR=K,G:nk(d),G:nk(S);
                                    h[S]=G:nk(k(CR,72)+G:Tk(445196232,4294967295)+(G:Tk(3849771064,KR)+G:Tk(3849771064,(v(KR)))));
                                    CR,h=j,G:nk(q);
                                    CR[S]=G:nk(G:Tk(78952208,4294967295)+G:Tk(4216015088,(v((k(h,71)))))+(G:Tk(2147483648,h)+(G:Tk(2147483648,71)+G:Tk(2068531441,(k(h,71))))));
                                    CR,KR,h=b,G:nk(n),G:nk(q);
                                    CR[S]=G:nk(k(KR,72)+G:Tk(768290456,4294967295)+(G:Tk(3526676840,h)+G:Tk(3526676840,(v(h)))));
                                    h,CR=m,G:nk(u);
                                    h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,CR)+(G:Tk(2147483648,62)+G:Tk(2147483647,(v((k(CR,62)))))));
                                    S-=1;
                                end;elseif N<49 then
                                if N<47 then
                                    B[K[S]]=B[j[S]](J[S]);elseif N==48 then
                                    return B[j[S]];
                                else
                                    d=i[j[S]];
                                    d[3][d[5]]=B[K[S]];
                                end;elseif N>=51 then
                                if N==52 then
                                    B[j[S]]=B[b[S]]%K[S];
                                else
                                    B[j[S]]=B[b[S]]+K[S];
                                end;elseif N==50 then
                                B[j[S]]=B[K[S]][b[S]];
                            else
                                B[K[S]]=B[b[S]](B[j[S]]);
                            end;elseif N<13 then
                            if N<6 then
                                if N>=3 then
                                    if N<4 then
                                        d=b[S]+1;
                                        for h=1,K[S],1 do
                                            q=_(k(j[S],h),127);
                                            K[d]=k(K[d],q);
                                            j[d]=k(j[d],q);
                                            b[d]=k(b[d],q);
                                            m[d]=k(m[d],q);
                                            d+=1;
                                        end;
                                        m[S]=9;elseif N~=5 then
                                        B[j[S]]=B[b[S]]-B[K[S]];
                                    else
                                        B[b[S]]=i[j[S]];
                                    end;elseif N<1 then
                                    d,q={...},b[S];
                                    Z(d,1,K[S],q,B);elseif N~=2 then
                                    B[b[S]][j[S]]=B[K[S]];
                                else
                                    B[b[S]]=j[S];
                                end;elseif N>=9 then
                                if N>=11 then
                                    if N~=12 then
                                        B[j[S]]=B[b[S]]>=B[K[S]];
                                    else
                                        S=if B[b[S]]<=j[S]then K[S]else S;
                                    end;elseif not(N~=10)then
                                    d,q,iR=b[S],K[S],j[S];
                                    g=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,CR=K,G:nk(n);
                                    h[S]=G:nk(k(CR,33)+G:Tk(1522609054,4294967295)+(G:Tk(2772358242,CR)+G:Tk(2772358242,(v(CR)))));
                                    local KR,oR,NR=j,G:nk(iR),G:nk(S);
                                    KR[S]=G:nk(k(oR,121)+G:Tk(1982446197,4294967295)+(G:Tk(2312521099,NR)+G:Tk(2312521099,(v(NR)))));
                                    NR,CR=b,G:nk(d);
                                    NR[S]=G:nk(G:Tk(1200237535,CR)+G:Tk(1200237535,100)+(G:Tk(1894492226,(Y(100,CR)))+G:Tk(1200237536,(k(CR,100)))));
                                    CR,h,KR=m,G:nk(u),G:nk(iR);
                                    CR[S]=G:nk(k(h,74)+G:Tk(598602225,4294967295)+(G:Tk(3696365071,KR)+G:Tk(3696365071,(v(KR)))));
                                    S-=1;
                                end;elseif N>=7 then
                                if N==8 then
                                    B[K[S]]=o(b[S]);
                                else
                                    d,q,iR=j[S],K[S],b[S];
                                    g=d<16384 and 7 or(d<2097152 and 14 or 21);
                                    n,u=_(d,V(1,g)-1),a(d,g);
                                    local h,CR,KR=K,G:nk(q),G:nk(S);
                                    h[S]=G:nk(k(CR,12)+G:Tk(1229294975,4294967295)+(G:Tk(3065672321,KR)+G:Tk(3065672321,(v(KR)))));
                                    KR,CR=j,G:nk(n);
                                    KR[S]=G:nk(G:Tk(183239433,CR)+G:Tk(183239433,43)+(G:Tk(4111727864,(Y(43,CR)))+G:Tk(4111727862,(_(CR,43)))));
                                    h,KR,CR=b,G:nk(iR),G:nk(u);
                                    h[S]=G:nk(k(KR,12)+G:Tk(1359014317,4294967295)+(G:Tk(2935952979,CR)+G:Tk(2935952979,(v(CR)))));
                                    KR,h,CR=m,G:nk(u),G:nk(d);
                                    KR[S]=G:nk(k(h,118)+G:Tk(110750473,4294967295)+(G:Tk(4184216823,CR)+G:Tk(4184216823,(v(CR)))));
                                    S-=1;
                                end;
                            else
                                B[j[S]]=B[K[S]];
                            end;elseif N>=19 then
                            if N>=22 then
                                if N>=24 then
                                    if N~=25 then
                                        B[K[S]]=B[b[S]]<=B[j[S]];
                                    else
                                        B[j[S]]=b[S]*B[K[S]];
                                    end;elseif N==23 then
                                    B[j[S]]=B[K[S]]+B[b[S]];
                                else
                                    B[j[S]]=I[S];
                                end;elseif N>=20 then
                                if N==21 then
                                    B[b[S]]=B[K[S]]<=j[S];
                                else
                                    d=b[S];
                                    q,iR,g=B[d],B[d+1],B[d+2];
                                    B[d]=q(iR,g);
                                end;
                            else
                                B[K[S]]=J[S]+A[S];
                            end;elseif N>=16 then
                            if N>=17 then
                                if N==18 then
                                    d=i[b[S]];
                                    d[3][d[5]][A[S]]=B[K[S]];
                                else
                                    d,q,iR=j[S],K[S],b[S];
                                    g=B[d];
                                    Z(B,d+1,d+q,iR+1,g);
                                end;
                            else
                                S=B[j[S]];
                            end;elseif N<14 then
                            S=j[S];elseif N~=15 then
                            return;
                        else
                            B[K[S]][B[j[S]]]=B[b[S]];
                        end;
                        S+=1;
                    end;
                end;
                if rR==65 then
                    while true do
                        local N=m[S];
                        if N<45 then
                            if N>=22 then
                                if N>=33 then
                                    if N<39 then
                                        if N<36 then
                                            if N<34 then
                                                B[b[S]]=B[j[S]](B[K[S]]);elseif N==35 then
                                                B[j[S]]=v(B[b[S]]);
                                            else
                                                B[b[S]]=B[j[S]];
                                            end;elseif N<37 then
                                            local h,CR,KR=j[S],B[b[S]],B[K[S]];
                                            local oR,NR=_(CR,4294967295),_(KR,4294967295);
                                            local CR,KR,ZR,eR=_(oR,65535),a(oR,16),_(NR,65535),a(NR,16);
                                            B[h]=_(CR*ZR+V(_(CR*eR+KR*ZR,65535),16),4294967295)%4294967296;elseif N==38 then
                                            B[b[S]]();
                                        else
                                            d,q,iR=b[S],K[S],j[S];
                                            g=B[d];
                                            Z(B,d+1,d+q,iR+1,g);
                                        end;elseif N<42 then
                                        if N>=40 then
                                            if N~=41 then
                                                S=if B[K[S]]<=j[S]then b[S]else S;
                                            else
                                                d,q,iR=K[S],b[S],j[S];
                                                g,n,u=d+iR-1,d+q,e(B[d](W(B,d+1,d+q)));
                                                Z(u,1,iR,d,B);
                                            end;
                                        else
                                            B[j[S]]=J[S]+I[S];
                                        end;elseif N<43 then
                                        d=i[j[S]];
                                        B[K[S]]=d[3][d[5]][B[b[S]]];elseif N~=44 then
                                        B[K[S]]=B[b[S]][B[j[S]]];
                                    else
                                        B[b[S]]=Y(B[K[S]],A[S]);
                                    end;elseif N<27 then
                                    if N>=24 then
                                        if N>=25 then
                                            if N==26 then
                                                B[j[S]]=B[K[S]]%J[S];
                                            else
                                                B[j[S]]=k(B[K[S]],b[S]);
                                            end;
                                        else
                                            d=i[K[S]];
                                            B[b[S]]=d[3][d[5]];
                                        end;elseif N~=23 then
                                        B[j[S]]=G[K[S]];
                                    else
                                        B[j[S]]=V(B[K[S]],b[S]);
                                    end;elseif N>=30 then
                                    if N<31 then
                                        B[K[S]]=B[j[S]]*b[S];elseif N==32 then
                                        B[b[S]]=A[S];
                                    else
                                        local h=b[S];
                                        if M then
                                            local CR=M[h];
                                            if CR then
                                                CR[3]=CR;
                                                CR[4]=B[h];
                                                CR[5]=4;
                                                M[h]=nil;
                                            end;
                                        end;
                                    end;elseif N<28 then
                                    d,q,iR=b[S],j[S],K[S];
                                    g=iR<2097152 and 7 or 14;
                                    n,u=_(iR,V(1,g)-1),a(iR,g);
                                    local h,CR=b,G:nk(d);
                                    h[S]=G:nk(G:Tk(92161688,CR)+G:Tk(92161688,122)+(G:Tk(4110643920,(Y(122,CR)))+G:Tk(92161689,(k(CR,122)))));
                                    local KR,oR,NR=K,G:nk(n),G:nk(iR);
                                    KR[S]=G:nk(k(oR,109)+G:Tk(441239124,4294967295)+(G:Tk(3853728172,NR)+G:Tk(3853728172,(v(NR)))));
                                    CR,KR,h=j,G:nk(q),G:nk(iR);
                                    CR[S]=G:nk(k(KR,126)+G:Tk(118269171,4294967295)+(G:Tk(4176698125,h)+G:Tk(4176698125,(v(h)))));
                                    KR,NR=m,G:nk(u);
                                    KR[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,NR)+(G:Tk(2147483648,35)+G:Tk(2147483647,(v((k(NR,35)))))));
                                    S-=1;elseif N~=29 then
                                    B[j[S]][b[S]]=B[K[S]];
                                else
                                    d,q,iR=K[S],j[S],b[S];
                                    g=q<2097152 and 7 or 14;
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,CR=b,G:nk(iR);
                                    h[S]=G:nk(k(CR,97)+G:Tk(1322455906,4294967295)+(G:Tk(2972511390,CR)+G:Tk(2972511390,(v(CR)))));
                                    h,CR=K,G:nk(d);
                                    h[S]=G:nk(k(CR,37)+G:Tk(523977774,4294967295)+(G:Tk(3770989522,CR)+G:Tk(3770989522,(v(CR)))));
                                    j[S]=G:nk(k(G:nk(n),71)+G:Tk(2681923238,4294967295)+(G:Tk(1613044058,71)+G:Tk(1613044058,(v(71)))));
                                    h,CR=m,G:nk(u);
                                    h[S]=G:nk(G:Tk(5440224,CR)+G:Tk(5440224,0)+(G:Tk(4284086848,(_(CR,0)))+G:Tk(4289527073,(k(CR,0)))));
                                    S-=1;
                                end;elseif N>=11 then
                                if N>=16 then
                                    if N>=19 then
                                        if N<20 then
                                            d=b[S]+1;
                                            for h=1,K[S],1 do
                                                q=_(k(j[S],h),127);
                                                b[d]=k(b[d],q);
                                                K[d]=k(K[d],q);
                                                j[d]=k(j[d],q);
                                                m[d]=k(m[d],q);
                                                d+=1;
                                            end;
                                            m[S]=6;elseif N==21 then
                                            local h,CR,KR=b[S],I[S],A[S];
                                            local oR,NR=_(CR,4294967295),_(KR,4294967295);
                                            local CR,KR,ZR,eR=_(oR,65535),a(oR,16),_(NR,65535),a(NR,16);
                                            B[h]=_(CR*ZR+V(_(CR*eR+KR*ZR,65535),16),4294967295)%4294967296;
                                        else
                                            B[j[S]]=B[b[S]]-K[S];
                                        end;elseif N<17 then
                                        B[b[S]]=B[K[S]]<j[S];elseif N~=18 then
                                        B[K[S]]=B[j[S]]*B[b[S]];
                                    else
                                        B[K[S]](B[b[S]],B[j[S]]);
                                    end;elseif N>=13 then
                                    if N>=14 then
                                        if N==15 then
                                            B[K[S]]=k(B[j[S]],J[S]);
                                        else
                                            local h,CR,KR=b[S],B[j[S]],I[S];
                                            local oR,NR=_(CR,4294967295),_(KR,4294967295);
                                            local CR,KR,ZR,eR=_(oR,65535),a(oR,16),_(NR,65535),a(NR,16);
                                            B[h]=_(CR*ZR+V(_(CR*eR+KR*ZR,65535),16),4294967295)%4294967296;
                                        end;
                                    else
                                        B[j[S]]=Y(B[b[S]],K[S]);
                                    end;elseif N~=12 then
                                    B[b[S]]=o(j[S]);
                                else
                                    d,q,iR=j[S],K[S],b[S];
                                    g,n=B[d],d+q;
                                    u=B[n];
                                    Z(B,d+1,n-1,iR+1,g);
                                    Z(u,1,u[P],iR+q,g);
                                end;elseif N>=5 then
                                if N>=8 then
                                    if N>=9 then
                                        if N~=10 then
                                            B[b[S]]=B[K[S]]+j[S];
                                        else
                                            B[K[S]]=B[b[S]][A[S]];
                                        end;
                                    else
                                        d,q,iR=j[S],b[S],K[S];
                                        g=q<2097152 and 7 or 14;
                                        n,u=_(q,V(1,g)-1),a(q,g);
                                        local h,CR=b,G:nk(n);
                                        h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,CR)+(G:Tk(2147483648,104)+G:Tk(2147483647,(v((k(CR,104)))))));
                                        local h,CR,KR=K,G:nk(iR),G:nk(u);
                                        h[S]=G:nk(k(CR,104)+G:Tk(615538403,4294967295)+(G:Tk(3679428893,KR)+G:Tk(3679428893,(v(KR)))));
                                        j[S]=G:nk(k(G:nk(d),4)+G:Tk(352077579,4294967295)+(G:Tk(3942889717,4)+G:Tk(3942889717,(v(4)))));
                                        h,CR=m,G:nk(u);
                                        h[S]=G:nk(G:Tk(518749298,4294967295)+G:Tk(4294967295,(v((k(CR,35)))))+(G:Tk(3776217999,CR)+G:Tk(3776217999,(v(CR)))));
                                        S-=1;
                                    end;elseif N>=6 then
                                    if not(N~=7)then
                                        d,q,iR,g=b[S],GR();
                                        if q then
                                            B[d+1]=iR;
                                            B[d+2]=g;
                                            S=K[S];
                                        end;
                                    end;
                                else
                                    B[b[S]]=k(I[S],B[j[S]]);
                                end;elseif N>=2 then
                                if N<3 then
                                    d=B[b[S]];
                                    B[K[S]]=e(W(d,j[S],d[P]));elseif N==4 then
                                    B[K[S]]=J[S]%B[j[S]];
                                else
                                    B[K[S]]=B[j[S]]<=B[b[S]];
                                end;elseif N==1 then
                                B[K[S]]=_(B[b[S]],B[j[S]]);
                            else
                                B[b[S]]=K[S]-B[j[S]];
                            end;elseif N<68 then
                            if N<56 then
                                if N>=50 then
                                    if N<53 then
                                        if N>=51 then
                                            if N~=52 then
                                                B[b[S]]=#B[j[S]];
                                            else
                                                S=b[S];
                                            end;
                                        else
                                            B[j[S]]={};
                                        end;elseif N<54 then
                                        B[K[S]][B[b[S]]]=B[j[S]];elseif N~=55 then
                                        d,q,iR=j[S],K[S],b[S];
                                        g=d+q;
                                        B[d]=e(B[d](W(B,d+1,g)));
                                    else
                                        B[K[S]]=Y(B[b[S]],B[j[S]]);
                                    end;elseif N<47 then
                                    if N==46 then
                                        d,q=b[S],B[j[S]];
                                        B[d+1]=q;
                                        B[d]=q[I[S]];
                                    else
                                        if M then
                                            for h in p,M,nil do
                                                if M then
                                                    local CR=M[h];
                                                    if CR then
                                                        CR[3]=CR;
                                                        CR[4]=B[h];
                                                        CR[5]=4;
                                                        M[h]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    end;elseif N>=48 then
                                    if N==49 then
                                        B[K[S]]=Y(J[S],B[j[S]]);
                                    else
                                        B[b[S]]=B[j[S]]>=B[K[S]];
                                    end;
                                else
                                    B[j[S]]=B[b[S]]<=K[S];
                                end;elseif N>=62 then
                                if N<65 then
                                    if N>=63 then
                                        if N~=64 then
                                            B[K[S]]=B[j[S]]%4294967296;
                                        else
                                            S=B[K[S]];
                                        end;
                                    else
                                        d,q,iR=j[S],b[S],K[S];
                                        g,n=d+iR-1,d+q;
                                        u=B[n];
                                        f=u[P];
                                        l=q+f-1;
                                        u[P]=l;
                                        Z(u,1,f,q,u);
                                        Z(B,d+1,n-1,1,u);
                                        n=e(B[d](W(u,1,u[P])));
                                        Z(n,1,iR,d,B);
                                    end;elseif N<66 then
                                    d,q,iR=K[S],b[S],j[S];
                                    g=d<16384 and 7 or(d<2097152 and 14 or 21);
                                    n,u=_(d,V(1,g)-1),a(d,g);
                                    b[S]=G:nk(k(G:nk(q),82)+G:Tk(1205250212,4294967295)+(G:Tk(3089717084,82)+G:Tk(3089717084,(v(82)))));
                                    local h,CR=K,G:nk(n);
                                    h[S]=G:nk(k(CR,120)+G:Tk(282876217,4294967295)+(G:Tk(4012091079,CR)+G:Tk(4012091079,(v(CR)))));
                                    local CR,KR,oR=j,G:nk(iR),G:nk(n);
                                    CR[S]=G:nk(k(KR,87)+G:Tk(835222049,4294967295)+(G:Tk(3459745247,oR)+G:Tk(3459745247,(v(oR)))));
                                    oR,CR,h=m,G:nk(u),G:nk(d);
                                    oR[S]=G:nk(k(CR,92)+G:Tk(1122410801,4294967295)+(G:Tk(3172556495,h)+G:Tk(3172556495,(v(h)))));
                                    S-=1;elseif N~=67 then
                                    B[K[S]](B[b[S]]);
                                else
                                    S=if B[K[S]]then b[S]else j[S];
                                end;elseif N>=59 then
                                if N<60 then
                                    if M then
                                        for h in p,M,nil do
                                            if M then
                                                local CR=M[h];
                                                if CR then
                                                    CR[3]=CR;
                                                    CR[4]=B[h];
                                                    CR[5]=4;
                                                    M[h]=nil;
                                                end;
                                            end;
                                        end;
                                    end;
                                    return I[S];elseif N==61 then
                                    B[K[S]]=B[b[S]]/j[S];
                                else
                                    B[b[S]]=k(B[j[S]],B[K[S]]);
                                end;elseif N>=57 then
                                if N==58 then
                                    B[K[S]]=_(B[j[S]],b[S]);
                                else
                                    d,q,iR=j[S],b[S],K[S];
                                    g=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,CR=b,G:nk(n);
                                    h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,CR)+(G:Tk(2147483648,8)+G:Tk(2147483647,(v((k(CR,8)))))));
                                    CR,h=K,G:nk(iR);
                                    CR[S]=G:nk(G:Tk(512753969,(k(h,61)))+G:Tk(1634729680,4294967295)+(G:Tk(2660237616,(v((k(h,61)))))+(G:Tk(2147483648,h)+G:Tk(2147483648,61))));
                                    local CR,KR,oR=j,G:nk(d),G:nk(u);
                                    CR[S]=G:nk(k(KR,86)+G:Tk(13816859,4294967295)+(G:Tk(4281150437,oR)+G:Tk(4281150437,(v(oR)))));
                                    KR,h=m,G:nk(u);
                                    KR[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,h)+(G:Tk(2147483648,75)+G:Tk(2147483647,(v((k(h,75)))))));
                                    S-=1;
                                end;
                            else
                                B[K[S]]=B[b[S]](A[S]);
                            end;elseif N>=79 then
                            if N>=85 then
                                if N<88 then
                                    if N<86 then
                                        B[b[S]]=B[K[S]]%B[j[S]];elseif N==87 then
                                        B[b[S]]=j[S]+B[K[S]];
                                    else
                                        B[j[S]]=B[b[S]]%K[S];
                                    end;elseif N>=89 then
                                    if N~=90 then
                                        B[b[S]]=not B[j[S]];
                                    else
                                        B[K[S]]=j[S];
                                    end;
                                else
                                    F,d,q={[7]=y,[9]=F,[5]=t,[8]=GR},j[S],T(X);
                                    q(G,B[d],B[d+1],B[d+2]);
                                    S,GR=b[S],q;
                                end;elseif N>=82 then
                                if N<83 then
                                    B[K[S]]=B[b[S]][j[S]];elseif N==84 then
                                    d=I[S];
                                    local h,CR=A[S],i;
                                    local KR=h and#h/2 or 0;
                                    local oR,NR=KR>0 and{};
                                    if oR then
                                        NR=M;
                                        for ZR=1,KR,1 do
                                            local KR=(ZR-1)*2;
                                            local eR,hR=h[KR+1],h[KR+2];
                                            if eR==3 then
                                                NR=if not NR then{}else NR;
                                                local h,KR=NR[hR];
                                                if not h then
                                                    h={[3]=B,[5]=hR};
                                                    NR[hR]=h;
                                                    KR=h;
                                                else
                                                    KR=h;
                                                end;
                                                oR[ZR]=KR;elseif eR==0 then
                                                oR[ZR]=B[hR];elseif eR==2 then
                                                oR[ZR]={[3]=B,[5]=hR};elseif eR==1 then
                                                oR[ZR]=CR[hR];
                                            end;
                                        end;
                                    else
                                        NR=M;
                                    end;
                                    iR=G[d[d[2]]](G,oR,nil,d);
                                    L(iR,AR);
                                    B[b[S]]=iR;
                                    q,M=oR,NR;
                                else
                                    B[j[S]]=B[b[S]]-B[K[S]];
                                end;elseif N>=80 then
                                if N~=81 then
                                    GR,t,y,F=F[8],F[5],F[7],F[9];
                                else
                                    B[b[S]]=B[j[S]]==B[K[S]];
                                end;
                            else
                                B[K[S]]=_(B[b[S]],A[S]);
                            end;elseif N<73 then
                            if N>=70 then
                                if N<71 then
                                    d=i[b[S]];
                                    d[3][d[5]]=B[j[S]];elseif N~=72 then
                                    d,q,iR=b[S],j[S],K[S];
                                    g=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,CR,KR=b,G:nk(d),G:nk(g);
                                    h[S]=G:nk(k(CR,85)+G:Tk(363438842,4294967295)+(G:Tk(3931528454,KR)+G:Tk(3931528454,(v(KR)))));
                                    h,KR,CR=K,G:nk(iR),G:nk(d);
                                    h[S]=G:nk(k(KR,16)+G:Tk(399313775,4294967295)+(G:Tk(3895653521,CR)+G:Tk(3895653521,(v(CR)))));
                                    CR,KR,h=j,G:nk(n),G:nk(u);
                                    CR[S]=G:nk(k(KR,91)+G:Tk(380007495,4294967295)+(G:Tk(3914959801,h)+G:Tk(3914959801,(v(h)))));
                                    KR,h=m,G:nk(u);
                                    KR[S]=G:nk(G:Tk(2893063771,h)+G:Tk(2893063771,114)+(G:Tk(2803807050,(_(114,h)))+G:Tk(1401903526,(k(h,114)))));
                                    S-=1;
                                else
                                    B[K[S]]=b[S]*B[j[S]];
                                end;elseif N==69 then
                                B[K[S]]=a(B[j[S]],b[S]);
                            else
                                local h,CR,KR=j[S],I[S],B[b[S]];
                                local oR,NR=_(CR,4294967295),_(KR,4294967295);
                                local CR,KR,ZR,eR=_(oR,65535),a(oR,16),_(NR,65535),a(NR,16);
                                B[h]=_(CR*ZR+V(_(CR*eR+KR*ZR,65535),16),4294967295)%4294967296;
                            end;
                        else
                            local h=S;
                            if N>=76 then
                                if N>=77 then
                                    if N~=78 then
                                        B[b[h]]=B[j[h]]+B[K[h]];
                                    else
                                        B[j[h]](B[K[h]],J[h]);
                                    end;
                                else
                                    local CR,KR,oR=b[h],j[h],B[K[h]];
                                    local NR,ZR=_(KR,4294967295),_(oR,4294967295);
                                    local KR,oR,eR,hR=_(NR,65535),a(NR,16),_(ZR,65535),a(ZR,16);
                                    B[CR]=_(KR*eR+V(_(KR*hR+oR*eR,65535),16),4294967295)%4294967296;
                                end;elseif N<74 then
                                B[j[h]]=_(J[h],I[h]);elseif N==75 then
                                local N,CR,KR=r,j[h],K[h];
                                local oR=N[N[4]];
                                N=oR[7];
                                local NR=k(N[CR],494377466);
                                N[CR]=NR;
                                N,CR=oR[6],NR+1;
                                NR=E(N,CR);
                                local ZR,eR;
                                if NR<128 then
                                    ZR,eR=NR,CR+1;
                                else
                                    oR=E(N,CR+1);
                                    if oR<128 then
                                        ZR,eR=(NR-128)*128+oR,CR+2;
                                    else
                                        local hR=E(N,CR+2);
                                        if hR<128 then
                                            ZR,eR=(NR-128)*16384+(oR-128)*128+hR,CR+3;
                                        else
                                            local PR=E(N,CR+3);
                                            ZR,eR=(NR-128)*16384+(oR-128)*2097152+(hR-128)*128+PR%128+(PR-PR%128)*2097152,CR+4;
                                        end;
                                    end;
                                end;
                                for CR=eR,eR+ZR-1,1 do
                                    z(N,CR,(k(E(N,CR),KR)));
                                end;
                                j[h],K[h],b[h],m[h]=139,26,179,6;
                            else
                                rR,S=b[h],j[h]+1;
                                break;
                            end;
                        end;
                        S+=1;
                    end;
                end;
                if rR==138 then
                    while true do
                        local N=m[S];
                        if N<46 then
                            if N<23 then
                                if N>=11 then
                                    if N>=17 then
                                        if N>=20 then
                                            if N<21 then
                                                B[j[S]]=B[K[S]]-J[S];elseif N~=22 then
                                                B[j[S]]=V(B[b[S]],K[S]);
                                            else
                                                d,q,iR=j[S],b[S],K[S];
                                                g=iR<2097152 and 7 or 14;
                                                n,u=_(iR,V(1,g)-1),a(iR,g);
                                                local h,CR,KR=b,G:nk(q),G:nk(g);
                                                h[S]=G:nk(k(CR,125)+G:Tk(65456019,4294967295)+(G:Tk(4229511277,KR)+G:Tk(4229511277,(v(KR)))));
                                                CR,KR=K,G:nk(n);
                                                CR[S]=G:nk(k(KR,72)+G:Tk(621784767,4294967295)+(G:Tk(3673182529,KR)+G:Tk(3673182529,(v(KR)))));
                                                j[S]=G:nk(k(G:nk(d),37)+G:Tk(532893953,4294967295)+(G:Tk(3762073343,37)+G:Tk(3762073343,(v(37)))));
                                                KR,CR,h=m,G:nk(u),G:nk(S);
                                                KR[S]=G:nk(k(CR,27)+G:Tk(1754116135,4294967295)+(G:Tk(2540851161,h)+G:Tk(2540851161,(v(h)))));
                                                S-=1;
                                            end;elseif N>=18 then
                                            if N~=19 then
                                                d,q,iR=b[S],K[S],j[S];
                                                g=d<16384 and 7 or(d<2097152 and 14 or 21);
                                                n,u=_(d,V(1,g)-1),a(d,g);
                                                b[S]=G:nk(k(G:nk(n),72)+G:Tk(342993008,4294967295)+(G:Tk(3951974288,72)+G:Tk(3951974288,(v(72)))));
                                                local h,CR,KR=K,G:nk(q),G:nk(iR);
                                                h[S]=G:nk(k(CR,21)+G:Tk(317970740,4294967295)+(G:Tk(3976996556,KR)+G:Tk(3976996556,(v(KR)))));
                                                CR,h,KR=j,G:nk(iR),G:nk(S);
                                                CR[S]=G:nk(k(h,106)+G:Tk(2147483648,KR)+(G:Tk(2147483648,106)+G:Tk(2147483648,(k(KR,106)))));
                                                KR,h,CR=m,G:nk(u),G:nk(iR);
                                                KR[S]=G:nk(k(h,102)+G:Tk(561407034,4294967295)+(G:Tk(3733560262,CR)+G:Tk(3733560262,(v(CR)))));
                                                S-=1;
                                            else
                                                d,q,iR=b[S],j[S],K[S];
                                                g,n,u=d+iR-1,d+q,e(B[d](W(B,d+1,d+q)));
                                                Z(u,1,iR,d,B);
                                            end;
                                        else
                                            d=i[K[S]];
                                            d[3][d[5]][B[b[S]]]=j[S];
                                        end;elseif N<14 then
                                        if N<12 then
                                            B[b[S]]=B[j[S]]*B[K[S]];elseif N~=13 then
                                            B[K[S]]=B[b[S]]>j[S];
                                        else
                                            B[K[S]]=B[j[S]]-b[S];
                                        end;elseif N<15 then
                                        d=I[S];
                                        local h,CR=A[S],i;
                                        local KR=h and#h/2 or 0;
                                        local oR,NR=KR>0 and{};
                                        if oR then
                                            NR=M;
                                            for ZR=1,KR,1 do
                                                local KR=(ZR-1)*2;
                                                local eR,hR=h[KR+1],h[KR+2];
                                                if eR==3 then
                                                    NR=if not NR then{}else NR;
                                                    local h,KR=NR[hR];
                                                    if not h then
                                                        h={[3]=B,[5]=hR};
                                                        NR[hR]=h;
                                                        KR=h;
                                                    else
                                                        KR=h;
                                                    end;
                                                    oR[ZR]=KR;elseif eR==0 then
                                                    oR[ZR]=B[hR];elseif eR==2 then
                                                    oR[ZR]={[3]=B,[5]=hR};elseif eR==1 then
                                                    oR[ZR]=CR[hR];
                                                end;
                                            end;
                                        else
                                            NR=M;
                                        end;
                                        iR=G[d[d[2]]](G,oR,nil,d);
                                        L(iR,AR);
                                        B[b[S]]=iR;
                                        q,M=oR,NR;elseif N~=16 then
                                        if M then
                                            for h in p,M,nil do
                                                if M then
                                                    local CR=M[h];
                                                    if CR then
                                                        CR[3]=CR;
                                                        CR[4]=B[h];
                                                        CR[5]=4;
                                                        M[h]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return J[S];
                                    else
                                        B[j[S]](B[b[S]]);
                                    end;elseif N>=5 then
                                    if N>=8 then
                                        local h=S;
                                        if N<9 then
                                            rR,S=b[h],K[h]+1;
                                            break;elseif N==10 then
                                            B[K[h]]=G[b[h]];
                                        else
                                            B[b[h]]=k(B[j[h]],B[K[h]]);
                                        end;elseif N<6 then
                                        B[K[S]]=j[S];
                                        B[K[S+1]]=j[S+1];
                                        S+=1;elseif N~=7 then
                                        d=i[j[S]];
                                        B[b[S]]=d[3][d[5]][B[K[S]]];
                                    else
                                        B[b[S]]=B[j[S]]>=I[S];
                                    end;elseif N>=2 then
                                    if N<3 then
                                        S=if B[b[S]]<B[K[S]]then j[S]else S;elseif N==4 then
                                        d,q,iR=b[S],j[S],K[S];
                                        g=B[d];
                                        Z(B,d+1,d+q,iR+1,g);
                                    else
                                        B[j[S]]=B[K[S]][B[b[S]]];
                                    end;elseif N==1 then
                                    S=if B[b[S]]then j[S]else K[S];
                                else
                                    B[b[S]]=B[K[S]]<=j[S];
                                end;elseif N<34 then
                                if N>=28 then
                                    if N>=31 then
                                        if N>=32 then
                                            if N~=33 then
                                                B[K[S]]=B[b[S]]<j[S];
                                            else
                                                B[j[S]]=o(K[S]);
                                            end;
                                        else
                                            if M then
                                                for h in p,M,nil do
                                                    if M then
                                                        local CR=M[h];
                                                        if CR then
                                                            CR[3]=CR;
                                                            CR[4]=B[h];
                                                            CR[5]=4;
                                                            M[h]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;elseif N>=29 then
                                        if N~=30 then
                                            B[b[S]]=Y(K[S],B[j[S]]);
                                        else
                                            S=j[S];
                                        end;
                                    else
                                        B[K[S]]=j[S];
                                    end;elseif N<25 then
                                    if N~=24 then
                                        B[K[S]]=B[b[S]]*A[S];
                                    else
                                        B[K[S]]=B[b[S]];
                                        B[K[S+1]]=j[S+1];
                                        S+=1;
                                    end;elseif N<26 then
                                    B[K[S]]=B[j[S]]-b[S];
                                    B[j[S+1]]=B[b[S+1]]*K[S+1];
                                    B[K[S+2]]=B[j[S+2]]+B[b[S+2]];
                                    S+=2;elseif N~=27 then
                                    S=if j[S]<B[b[S]]then K[S]else S;
                                else
                                    B[b[S]]=G[A[S]];
                                end;elseif N>=40 then
                                if N>=43 then
                                    if N<44 then
                                        G[K[S]]=B[b[S]];elseif N~=45 then
                                        S=if B[b[S]]<K[S]then j[S]else S;
                                    else
                                        d,q,iR=K[S],b[S],j[S];
                                        g=q<2097152 and 7 or 14;
                                        n,u=_(q,V(1,g)-1),a(q,g);
                                        local h,CR,KR=b,G:nk(n),G:nk(u);
                                        h[S]=G:nk(k(CR,3)+G:Tk(194404837,4294967295)+(G:Tk(4100562459,KR)+G:Tk(4100562459,(v(KR)))));
                                        CR,KR=K,G:nk(d);
                                        CR[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,KR)+(G:Tk(2147483648,1)+G:Tk(2147483647,(v((k(KR,1)))))));
                                        CR,KR,h=j,G:nk(iR),G:nk(d);
                                        CR[S]=G:nk(k(KR,45)+G:Tk(1898278149,4294967295)+(G:Tk(2396689147,h)+G:Tk(2396689147,(v(h)))));
                                        CR,KR,h=m,G:nk(u),G:nk(S);
                                        CR[S]=G:nk(k(KR,39)+G:Tk(23570834,4294967295)+(G:Tk(4271396462,h)+G:Tk(4271396462,(v(h)))));
                                        S-=1;
                                    end;elseif N<41 then
                                    d,q,iR=j[S],K[S],b[S];
                                    g=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,CR,KR=b,G:nk(iR),G:nk(S);
                                    h[S]=G:nk(k(CR,104)+G:Tk(1090784878,4294967295)+(G:Tk(3204182418,KR)+G:Tk(3204182418,(v(KR)))));
                                    KR,h=K,G:nk(n);
                                    KR[S]=G:nk(G:Tk(956065505,h)+G:Tk(956065505,40)+(G:Tk(2382836286,(Y(h,40)))+G:Tk(956065506,(k(h,40)))));
                                    KR,CR,h=j,G:nk(d),G:nk(g);
                                    KR[S]=G:nk(k(CR,3)+G:Tk(2478389616,4294967295)+(G:Tk(1816577680,h)+G:Tk(1816577680,(v(h)))));
                                    h,CR=m,G:nk(u);
                                    h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,CR)+(G:Tk(2147483648,88)+G:Tk(2147483647,(v((k(CR,88)))))));
                                    S-=1;elseif N==42 then
                                    d,q,iR=b[S],j[S],K[S];
                                    g=d+q;
                                    B[d]=e(B[d](W(B,d+1,g)));
                                else
                                    B[j[S]]=B[b[S]]%K[S];
                                end;elseif N<37 then
                                if N>=35 then
                                    if N==36 then
                                        B[b[S]]();
                                    else
                                        B[b[S]]=B[K[S]]>=j[S];
                                    end;
                                else
                                    local h=b[S];
                                    B[h],B[K[S]]=B[j[S]]();
                                end;elseif N>=38 then
                                if N~=39 then
                                    d=i[j[S]];
                                    d[3][d[5]]=B[b[S]];
                                else
                                    B[j[S]]={};
                                end;
                            else
                                B[K[S]]=B[b[S]];
                                B[K[S+1]]=B[b[S+1]];
                                S+=1;
                            end;elseif N<69 then
                            if N<57 then
                                if N>=51 then
                                    if N>=54 then
                                        if N<55 then
                                            d=i[j[S]];
                                            B[b[S]]=d[3][d[5]];elseif N==56 then
                                            B[K[S]]=J[S]+A[S];
                                        else
                                            B[j[S]]=B[b[S]]*K[S];
                                        end;elseif N<52 then
                                        B[j[S]]=B[K[S]]<=B[b[S]];elseif N==53 then
                                        S=if B[j[S]]<=b[S]then K[S]else S;
                                    else
                                        B[j[S]]=B[K[S]]%B[b[S]];
                                    end;elseif N<48 then
                                    if N==47 then
                                        B[j[S]][B[b[S]]]=B[K[S]];
                                    else
                                        B[j[S]]=B[K[S]]==B[b[S]];
                                    end;elseif N<49 then
                                    B[j[S]]=B[K[S]][b[S]];elseif N~=50 then
                                    d,q,iR=K[S],b[S],j[S];
                                    g=iR<16384 and 7 or(iR<2097152 and 14 or 21);
                                    n,u=_(iR,V(1,g)-1),a(iR,g);
                                    local h,CR,KR=b,G:nk(q),G:nk(n);
                                    h[S]=G:nk(k(CR,53)+G:Tk(318262809,4294967295)+(G:Tk(3976704487,KR)+G:Tk(3976704487,(v(KR)))));
                                    CR,h=K,G:nk(d);
                                    CR[S]=G:nk(G:Tk(300708129,h)+G:Tk(300708129,11)+(G:Tk(3693551038,(_(h,11)))+G:Tk(3994259168,(k(h,11)))));
                                    CR,KR,h=j,G:nk(n),G:nk(u);
                                    CR[S]=G:nk(k(KR,19)+G:Tk(533154162,4294967295)+(G:Tk(3761813134,h)+G:Tk(3761813134,(v(h)))));
                                    CR,h,KR=m,G:nk(u),G:nk(q);
                                    CR[S]=G:nk(k(h,115)+G:Tk(225758676,4294967295)+(G:Tk(4069208620,KR)+G:Tk(4069208620,(v(KR)))));
                                    S-=1;
                                else
                                    B[K[S]]=B[j[S]]==b[S];
                                end;elseif N<63 then
                                if N<60 then
                                    if N<58 then
                                        B[K[S]]=A[S];elseif N~=59 then
                                        B[b[S]]=_(B[K[S]],j[S]);
                                    else
                                        B[j[S]](B[b[S]],B[K[S]]);
                                    end;elseif N>=61 then
                                    if N==62 then
                                        B[K[S]]=j[S];
                                        B[K[S+1]]=B[b[S+1]];
                                        S+=1;
                                    else
                                        B[b[S]]=-B[j[S]];
                                    end;
                                else
                                    B[b[S]]=K[S]-B[j[S]];
                                end;elseif N<66 then
                                if N>=64 then
                                    if N~=65 then
                                        if M then
                                            for h in p,M,nil do
                                                if M then
                                                    local CR=M[h];
                                                    if CR then
                                                        CR[3]=CR;
                                                        CR[4]=B[h];
                                                        CR[5]=4;
                                                        M[h]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return B[K[S]];
                                    else
                                        B[b[S]][B[j[S]]]=K[S];
                                    end;
                                else
                                    B[b[S]]=K[S]*B[j[S]];
                                end;elseif N>=67 then
                                if not(N==68)then
                                    B[j[S]][J[S]]=B[K[S]];
                                end;
                            else
                                B[K[S]]=B[b[S]]+j[S];
                            end;elseif N>=81 then
                            if N>=87 then
                                if N<90 then
                                    if N>=88 then
                                        if N==89 then
                                            B[b[S]][j[S]]=B[K[S]];
                                        else
                                            B[b[S]]=Y(B[j[S]],B[K[S]]);
                                        end;
                                    else
                                        B[j[S]]=not B[K[S]];
                                    end;elseif N<91 then
                                    d=j[S]+1;
                                    for h=1,K[S],1 do
                                        q=_(k(b[S],h),127);
                                        b[d]=k(b[d],q);
                                        K[d]=k(K[d],q);
                                        j[d]=k(j[d],q);
                                        m[d]=k(m[d],q);
                                        d+=1;
                                    end;
                                    m[S]=68;elseif N==92 then
                                    B[K[S]]=B[b[S]];
                                else
                                    B[K[S]]=B[b[S]];
                                    d,q,iR=b[S+1],j[S+1],K[S+1];
                                    g,n,u=d+iR-1,d+q,e(B[d](W(B,d+1,d+q)));
                                    Z(u,1,iR,d,B);
                                    S+=1;
                                end;elseif N>=84 then
                                if N>=85 then
                                    if N==86 then
                                        B[j[S]]=B[K[S]](B[b[S]]);
                                    else
                                        local h=b[S];
                                        if M then
                                            local CR=M[h];
                                            if CR then
                                                CR[3]=CR;
                                                CR[4]=B[h];
                                                CR[5]=4;
                                                M[h]=nil;
                                            end;
                                        end;
                                    end;
                                else
                                    B[K[S]]=B[j[S]]+B[b[S]];
                                end;elseif N<82 then
                                S=if B[j[S]]==K[S]then b[S]else S;elseif N==83 then
                                for h=K[S],j[S],1 do
                                    B[h]=nil;
                                end;
                            else
                                d=i[b[S]];
                                d[3][d[5]]=I[S];
                            end;elseif N<75 then
                            if N>=72 then
                                if N>=73 then
                                    if N==74 then
                                        B[K[S]]=B[j[S]](W(B[b[S]],1,B[b[S]][P]));
                                    else
                                        B[K[S]]=B[b[S]]~=j[S];
                                    end;
                                else
                                    B[K[S]]=B[b[S]]>=B[j[S]];
                                end;elseif N<70 then
                                B[K[S]]=G;elseif N~=71 then
                                B[j[S]]=B[b[S]]-B[K[S]];
                            else
                                S=B[K[S]];
                            end;elseif N>=78 then
                            if N>=79 then
                                if N~=80 then
                                    B[K[S]]=B[j[S]]();
                                else
                                    local h,CR,KR=r,j[S],b[S];
                                    local oR=h[h[4]];
                                    h=oR[7];
                                    local NR=k(h[CR],494377466);
                                    h[CR]=NR;
                                    h,CR=oR[6],NR+1;
                                    NR=E(h,CR);
                                    local ZR,eR;
                                    if NR<128 then
                                        ZR,eR=NR,CR+1;
                                    else
                                        oR=E(h,CR+1);
                                        if oR<128 then
                                            ZR,eR=(NR-128)*128+oR,CR+2;
                                        else
                                            local hR=E(h,CR+2);
                                            if hR<128 then
                                                ZR,eR=(NR-128)*16384+(oR-128)*128+hR,CR+3;
                                            else
                                                local PR=E(h,CR+3);
                                                ZR,eR=(NR-128)*16384+(oR-128)*2097152+(hR-128)*128+PR%128+(PR-PR%128)*2097152,CR+4;
                                            end;
                                        end;
                                    end;
                                    for CR=eR,eR+ZR-1,1 do
                                        z(h,CR,(k(E(h,CR),KR)));
                                    end;
                                    j[S],b[S],K[S],m[S]=6,253,230,68;
                                end;
                            else
                                B[K[S]]=r;
                            end;elseif N>=76 then
                            if N==77 then
                                B[j[S]]=B[b[S]](I[S]);
                            else
                                d,q,iR=j[S],b[S],K[S];
                                g=d<2097152 and 7 or 14;
                                n,u=_(d,V(1,g)-1),a(d,g);
                                local N,h=b,G:nk(q);
                                N[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,h)+(G:Tk(2147483648,62)+G:Tk(2147483647,(v((k(h,62)))))));
                                h,N=K,G:nk(iR);
                                h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,N)+(G:Tk(2147483648,110)+G:Tk(2147483647,(v((k(N,110)))))));
                                local h,CR,KR=j,G:nk(n),G:nk(S);
                                h[S]=G:nk(k(CR,26)+G:Tk(15179921,4294967295)+(G:Tk(4279787375,KR)+G:Tk(4279787375,(v(KR)))));
                                CR,KR,N=m,G:nk(u),G:nk(S);
                                CR[S]=G:nk(k(KR,109)+G:Tk(167097145,4294967295)+(G:Tk(4127870151,N)+G:Tk(4127870151,(v(N)))));
                                S-=1;
                            end;
                        else
                            B[K[S]]=a(B[b[S]],j[S]);
                        end;
                        S+=1;
                    end;
                end;
                if rR==41 then
                    while true do
                        local N=j[S];
                        if N>=45 then
                            if N>=68 then
                                if N<79 then
                                    if N>=73 then
                                        if N<76 then
                                            if N<74 then
                                                B[b[S]]=B[K[S]][B[m[S]]];elseif N==75 then
                                                d,q,iR=K[S],m[S],b[S];
                                                g=d+q;
                                                n=B[g];
                                                u=n[P];
                                                f=q+u-1;
                                                n[P]=f;
                                                Z(n,1,u,q,n);
                                                Z(B,d+1,g-1,1,n);
                                                B[d]=e(B[d](W(n,1,n[P])));
                                            else
                                                for h=m[S],b[S],1 do
                                                    B[h]=nil;
                                                end;
                                            end;elseif N<77 then
                                            d,q,iR=b[S],K[S],m[S];
                                            g,n=d+iR-1,d+q;
                                            u=B[n];
                                            f=u[P];
                                            l=q+f-1;
                                            u[P]=l;
                                            Z(u,1,f,q,u);
                                            Z(B,d+1,n-1,1,u);
                                            n=e(B[d](W(u,1,u[P])));
                                            Z(n,1,iR,d,B);elseif N==78 then
                                            local h,f,l=b[S],c[S],I[S];
                                            local rR,CR=_(f,4294967295),_(l,4294967295);
                                            local f,l,KR,oR=_(rR,65535),a(rR,16),_(CR,65535),a(CR,16);
                                            B[h]=_(f*KR+V(_(f*oR+l*KR,65535),16),4294967295)%4294967296;
                                        else
                                            d,q,iR=m[S],K[S],b[S];
                                            g,n,u=d+iR-1,d+q,e(B[d](W(B,d+1,d+q)));
                                            Z(u,1,iR,d,B);
                                        end;elseif N<70 then
                                        if N==69 then
                                            B[m[S]]=K[S]*B[b[S]];
                                        else
                                            B[m[S]]();
                                        end;elseif N>=71 then
                                        if N==72 then
                                            B[m[S]]=I[S]+J[S];
                                        else
                                            S=B[b[S]];
                                        end;
                                    else
                                        B[m[S]](B[b[S]],B[K[S]]);
                                    end;elseif N>=85 then
                                    if N<88 then
                                        if N<86 then
                                            d=i[m[S]];
                                            B[b[S]]=d[3][d[5]];elseif N~=87 then
                                            local h=m[S];
                                            if M then
                                                local f=M[h];
                                                if f then
                                                    f[3]=f;
                                                    f[4]=B[h];
                                                    f[5]=4;
                                                    M[h]=nil;
                                                end;
                                            end;
                                        else
                                            G[I[S]]=c[S];
                                        end;elseif N>=89 then
                                        if N~=90 then
                                            B[m[S]]=G[I[S]];
                                        else
                                            B[K[S]][c[S]]=J[S];
                                        end;
                                    else
                                        B[m[S]]=B[b[S]]<K[S];
                                    end;elseif N<82 then
                                    if N>=80 then
                                        if N==81 then
                                            d,q,iR=K[S],b[S],m[S];
                                            g,n=B[d],d+q;
                                            u=B[n];
                                            Z(B,d+1,n-1,iR+1,g);
                                            Z(u,1,u[P],iR+q,g);
                                        else
                                            B[K[S]]=B[m[S]]~=J[S];
                                        end;
                                    else
                                        B[m[S]]=B[K[S]]%b[S];
                                    end;elseif N<83 then
                                    B[m[S]]=J[S]%4294967296;elseif N~=84 then
                                    B[b[S]]=B[K[S]][m[S]];
                                else
                                    B[m[S]]=B[b[S]]%4294967296;
                                end;elseif N<56 then
                                if N>=50 then
                                    if N>=53 then
                                        if N<54 then
                                            B[K[S]]=b[S];elseif N~=55 then
                                            if M then
                                                for h in p,M,nil do
                                                    if M then
                                                        local f=M[h];
                                                        if f then
                                                            f[3]=f;
                                                            f[4]=B[h];
                                                            f[5]=4;
                                                            M[h]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return B[K[S]],B[b[S]];
                                        else
                                            B[b[S]]=m[S]-B[K[S]];
                                        end;elseif N<51 then
                                        d=i[m[S]];
                                        d[3][d[5]]=B[b[S]];elseif N==52 then
                                        B[m[S]]=B[K[S]][J[S]];
                                    else
                                        B[K[S]]=G[m[S]];
                                    end;elseif N<47 then
                                    if N==46 then
                                        B[m[S]]=B[K[S]]>=B[b[S]];
                                    else
                                        G[c[S]]=B[K[S]];
                                    end;elseif N>=48 then
                                    if N==49 then
                                        B[K[S]]=B;
                                    else
                                        S=if B[m[S]]then b[S]else K[S];
                                    end;
                                else
                                    B[m[S]][B[b[S]]]=B[K[S]];
                                end;elseif N>=62 then
                                if N<65 then
                                    if N>=63 then
                                        if not(N~=64)then
                                            d,q=b[S],B[m[S]];
                                            B[d+1]=q;
                                            B[d]=q[I[S]];
                                        end;
                                    else
                                        B[K[S]][b[S]]=B[m[S]];
                                    end;elseif N<66 then
                                    S=if B[K[S]]<=m[S]then b[S]else S;elseif N~=67 then
                                    d,q,iR=K[S],b[S],m[S];
                                    g=q<2097152 and 7 or 14;
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local h,f,l=K,G:nk(d),G:nk(q);
                                    h[S]=G:nk(k(f,115)+G:Tk(1532653008,4294967295)+(G:Tk(2762314288,l)+G:Tk(2762314288,(v(l)))));
                                    l,f=m,G:nk(iR);
                                    l[S]=G:nk(k(f,72)+G:Tk(27961826,4294967295)+(G:Tk(4267005470,f)+G:Tk(4267005470,(v(f)))));
                                    h,l=b,G:nk(n);
                                    h[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,l)+(G:Tk(2147483648,74)+G:Tk(2147483647,(v((k(l,74)))))));
                                    h,f,l=j,G:nk(u),G:nk(S);
                                    h[S]=G:nk(k(f,54)+G:Tk(97008464,4294967295)+(G:Tk(4197958832,l)+G:Tk(4197958832,(v(l)))));
                                    S-=1;
                                else
                                    B[b[S]]={};
                                end;elseif N>=59 then
                                if N>=60 then
                                    if N~=61 then
                                        d,q,iR=K[S],m[S],b[S];
                                        g=B[d];
                                        Z(B,d+1,d+q,iR+1,g);
                                    else
                                        if M then
                                            for Z in p,M,nil do
                                                if M then
                                                    local h=M[Z];
                                                    if h then
                                                        h[3]=h;
                                                        h[4]=B[Z];
                                                        h[5]=4;
                                                        M[Z]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return B[m[S]];
                                    end;
                                else
                                    S=m[S];
                                end;elseif N<57 then
                                B[m[S]](B[b[S]],I[S]);elseif N==58 then
                                B[b[S]][I[S]]=B[m[S]];
                            else
                                B[K[S]]=v(B[b[S]]);
                            end;elseif N>=22 then
                            if N>=33 then
                                if N<39 then
                                    if N<36 then
                                        if N<34 then
                                            B[m[S]]=o(b[S]);elseif N==35 then
                                            B[b[S]]=B[K[S]][m[S]];
                                            B[m[S+1]](B[K[S+1]]);
                                            B[b[S+2]]=B[K[S+2]][m[S+2]];
                                            B[m[S+3]](B[K[S+3]]);
                                            S+=3;
                                        else
                                            B[K[S]]=B[m[S]]<=b[S];
                                        end;elseif N<37 then
                                        local o,Z,h=m[S],B[b[S]],B[K[S]];
                                        local f,l=_(Z,4294967295),_(h,4294967295);
                                        local Z,h,rR,CR=_(f,65535),a(f,16),_(l,65535),a(l,16);
                                        B[o]=_(Z*rR+V(_(Z*CR+h*rR,65535),16),4294967295)%4294967296;elseif N==38 then
                                        B[b[S]]=#B[K[S]];
                                    else
                                        d=J[S];
                                        local o,Z=c[S],i;
                                        local i=o and#o/2 or 0;
                                        local h,f=i>0 and{};
                                        if h then
                                            f=M;
                                            for l=1,i,1 do
                                                local i=(l-1)*2;
                                                local rR,CR=o[i+1],o[i+2];
                                                if rR==3 then
                                                    f=if not f then{}else f;
                                                    local i,o=f[CR];
                                                    if not i then
                                                        i={[3]=B,[5]=CR};
                                                        f[CR]=i;
                                                        o=i;
                                                    else
                                                        o=i;
                                                    end;
                                                    h[l]=o;elseif rR==0 then
                                                    h[l]=B[CR];elseif rR==2 then
                                                    h[l]={[3]=B,[5]=CR};elseif rR==1 then
                                                    h[l]=Z[CR];
                                                end;
                                            end;
                                        else
                                            f=M;
                                        end;
                                        iR=G[d[d[2]]](G,h,nil,d);
                                        L(iR,AR);
                                        B[K[S]]=iR;
                                        q,M=h,f;
                                    end;elseif N<42 then
                                    if N>=40 then
                                        if N~=41 then
                                            B[m[S]]=e(B[K[S]](W(B[b[S]],1,B[b[S]][P])));
                                        else
                                            S=if b[S]<B[K[S]]then m[S]else S;
                                        end;
                                    else
                                        B[K[S]]=B[b[S]](B[m[S]]);
                                    end;elseif N<43 then
                                    B[b[S]]=AR[c[S]];elseif N~=44 then
                                    d,q,iR=K[S],m[S],b[S];
                                    g=q<16384 and 7 or(q<2097152 and 14 or 21);
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local i,o=K,G:nk(d);
                                    i[S]=G:nk(k(o,35)+G:Tk(1135383478,4294967295)+(G:Tk(3159583818,o)+G:Tk(3159583818,(v(o)))));
                                    local i,o,Z=m,G:nk(n),G:nk(d);
                                    i[S]=G:nk(k(o,1)+G:Tk(209122688,4294967295)+(G:Tk(4085844608,Z)+G:Tk(4085844608,(v(Z)))));
                                    i,Z,o=b,G:nk(iR),G:nk(g);
                                    i[S]=G:nk(k(Z,120)+G:Tk(339023000,4294967295)+(G:Tk(3955944296,o)+G:Tk(3955944296,(v(o)))));
                                    j[S]=G:nk(k(G:nk(u),46)+G:Tk(631411846,4294967295)+(G:Tk(3663555450,46)+G:Tk(3663555450,(v(46)))));
                                    S-=1;
                                else
                                    d=m[S]+1;
                                    for i=1,K[S],1 do
                                        q=_(k(b[S],i),127);
                                        K[d]=k(K[d],q);
                                        m[d]=k(m[d],q);
                                        b[d]=k(b[d],q);
                                        j[d]=k(j[d],q);
                                        d+=1;
                                    end;
                                    j[S]=63;
                                end;elseif N<27 then
                                if N<24 then
                                    if N~=23 then
                                        if M then
                                            for i in p,M,nil do
                                                if M then
                                                    local o=M[i];
                                                    if o then
                                                        o[3]=o;
                                                        o[4]=B[i];
                                                        o[5]=4;
                                                        M[i]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return;
                                    else
                                        local i,o,Z=b[S],I[S],B[m[S]];
                                        local h,L=_(o,4294967295),_(Z,4294967295);
                                        local o,Z,c,f=_(h,65535),a(h,16),_(L,65535),a(L,16);
                                        B[i]=_(o*c+V(_(o*f+Z*c,65535),16),4294967295)%4294967296;
                                    end;elseif N>=25 then
                                    if N~=26 then
                                        B[K[S]]=G;
                                    else
                                        d,q,iR,g=b[S],GR();
                                        if q then
                                            B[d+1]=iR;
                                            B[d+2]=g;
                                            S=m[S];
                                        end;
                                    end;
                                else
                                    B[m[S]]=B[b[S]]();
                                end;elseif N<30 then
                                if N>=28 then
                                    if N==29 then
                                        B[b[S]][m[S]]=I[S];
                                    else
                                        G[K[S]]=B[b[S]];
                                    end;
                                else
                                    B[m[S]]=B[K[S]];
                                end;elseif N>=31 then
                                if N~=32 then
                                    B[K[S]]=_(B[m[S]],B[b[S]]);
                                else
                                    B[m[S]]=B[K[S]]+B[b[S]];
                                end;
                            else
                                B[m[S]]=B[K[S]]+b[S];
                            end;elseif N<11 then
                            if N<5 then
                                if N>=2 then
                                    if N<3 then
                                        GR,t,y,F=F[8],F[5],F[7],F[9];elseif N==4 then
                                        d,q,iR=b[S],K[S],m[S];
                                        g=d<16384 and 7 or(d<2097152 and 14 or 21);
                                        n,u=_(d,V(1,g)-1),a(d,g);
                                        local i,o=K,G:nk(q);
                                        i[S]=G:nk(k(o,125)+G:Tk(327982358,4294967295)+(G:Tk(3966984938,o)+G:Tk(3966984938,(v(o)))));
                                        local i,o,Z,h=m,G:nk(iR),G:nk(d),G:nk(n);
                                        i[S]=G:nk(k(o,102)+G:Tk(2147483648,Z)+(G:Tk(2147483648,h)+G:Tk(2147483648,(k(Z,h)))));
                                        Z,h,i=b,G:nk(n),G:nk(iR);
                                        Z[S]=G:nk(k(h,110)+G:Tk(772493305,4294967295)+(G:Tk(3522473991,i)+G:Tk(3522473991,(v(i)))));
                                        i,Z=j,G:nk(u);
                                        i[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,Z)+(G:Tk(2147483648,93)+G:Tk(2147483647,(v((k(Z,93)))))));
                                        S-=1;
                                    else
                                        d,q,iR=m[S],K[S],b[S];
                                        g=d+q;
                                        B[d]=e(B[d](W(B,d+1,g)));
                                    end;elseif N==1 then
                                    d=K[S];
                                    q,iR,g=B[d],B[d+1],B[d+2];
                                    B[d]=q(iR,g);
                                else
                                    d,q,iR=K[S],b[S],m[S];
                                    g=d<16384 and 7 or(d<2097152 and 14 or 21);
                                    n,u=_(d,V(1,g)-1),a(d,g);
                                    local i,o,Z=K,G:nk(n),G:nk(d);
                                    i[S]=G:nk(k(o,101)+G:Tk(726666908,4294967295)+(G:Tk(3568300388,Z)+G:Tk(3568300388,(v(Z)))));
                                    i,o,Z=m,G:nk(iR),G:nk(n);
                                    i[S]=G:nk(k(o,49)+G:Tk(1760082756,4294967295)+(G:Tk(2534884540,Z)+G:Tk(2534884540,(v(Z)))));
                                    Z,o,i=b,G:nk(q),G:nk(iR);
                                    Z[S]=G:nk(k(o,61)+G:Tk(805810764,4294967295)+(G:Tk(3489156532,i)+G:Tk(3489156532,(v(i)))));
                                    o,Z,i=j,G:nk(u),G:nk(g);
                                    o[S]=G:nk(k(Z,22)+G:Tk(227430924,4294967295)+(G:Tk(4067536372,i)+G:Tk(4067536372,(v(i)))));
                                    S-=1;
                                end;elseif N<8 then
                                if N>=6 then
                                    if N~=7 then
                                        B[K[S]]=e(B[m[S]](B[b[S]]));
                                    else
                                        local i,o,Z=r,b[S],K[S];
                                        local e=i[i[4]];
                                        i=e[7];
                                        local h=k(i[o],494377466);
                                        i[o]=h;
                                        i,o=e[6],h+1;
                                        e=E(i,o);
                                        local L,c;
                                        if e<128 then
                                            L,c=e,o+1;
                                        else
                                            h=E(i,o+1);
                                            if h<128 then
                                                L,c=(e-128)*128+h,o+2;
                                            else
                                                local f=E(i,o+2);
                                                if f<128 then
                                                    L,c=(e-128)*16384+(h-128)*128+f,o+3;
                                                else
                                                    local l=E(i,o+3);
                                                    L,c=(e-128)*16384+(h-128)*2097152+(f-128)*128+l%128+(l-l%128)*2097152,o+4;
                                                end;
                                            end;
                                        end;
                                        for o=c,c+L-1,1 do
                                            z(i,o,(k(E(i,o),Z)));
                                        end;
                                        b[S],K[S],m[S],j[S]=36,75,228,63;
                                    end;
                                else
                                    B[K[S]]=b[S];
                                    B[K[S+1]]=b[S+1];
                                    S+=1;
                                end;elseif N>=9 then
                                if N~=10 then
                                    B[b[S]]=I[S];
                                else
                                    B[m[S]](B[K[S]]);
                                end;
                            else
                                F,d,q={[7]=y,[9]=F,[5]=t,[8]=GR},K[S],T(X);
                                q(G,B[d],B[d+1],B[d+2]);
                                S,GR=m[S],q;
                            end;elseif N>=16 then
                            if N<19 then
                                if N<17 then
                                    B[K[S]]=not B[m[S]];elseif N==18 then
                                    B[m[S]]=k(B[b[S]],B[K[S]]);
                                else
                                    B[b[S]]=B[K[S]]<=B[m[S]];
                                end;elseif N<20 then
                                B[m[S]]=B[b[S]]-B[K[S]];elseif N~=21 then
                                B[K[S]][J[S]]=m[S];
                            else
                                B[K[S]]=B[b[S]]<B[m[S]];
                            end;elseif N>=13 then
                            if N>=14 then
                                if N~=15 then
                                    d,q,iR=b[S],m[S],K[S];
                                    g=q<2097152 and 7 or 14;
                                    n,u=_(q,V(1,g)-1),a(q,g);
                                    local i,o=K,G:nk(iR);
                                    i[S]=G:nk(k(o,49)+G:Tk(209349761,4294967295)+(G:Tk(4085617535,o)+G:Tk(4085617535,(v(o)))));
                                    local Z,e,h=m,G:nk(n),G:nk(g);
                                    Z[S]=G:nk(k(e,64)+G:Tk(2147483648,e)+(G:Tk(2147483648,h)+G:Tk(2147483648,(k(h,e)))));
                                    h,i,o=b,G:nk(d),G:nk(iR);
                                    h[S]=G:nk(k(i,98)+G:Tk(2147483648,i)+(G:Tk(2147483648,o)+G:Tk(2147483648,(k(o,i)))));
                                    e,i,Z=j,G:nk(u),G:nk(S);
                                    e[S]=G:nk(k(i,24)+G:Tk(619171761,4294967295)+(G:Tk(3675795535,Z)+G:Tk(3675795535,(v(Z)))));
                                    S-=1;
                                else
                                    B[b[S]][m[S]]=K[S];
                                end;
                            else
                                B[b[S]]=B[m[S]](I[S]);
                            end;elseif N==12 then
                            d,q,iR=b[S],K[S],m[S];
                            g=q<2097152 and 7 or 14;
                            n,u=_(q,V(1,g)-1),a(q,g);
                            local i,o=K,G:nk(n);
                            i[S]=G:nk(G:Tk(46520180,o)+G:Tk(46520180,106)+(G:Tk(4201926936,(Y(o,106)))+G:Tk(46520181,(k(o,106)))));
                            i,o=m,G:nk(iR);
                            i[S]=G:nk(G:Tk(2147483649,4294967295)+G:Tk(2147483648,o)+(G:Tk(2147483648,29)+G:Tk(2147483647,(v((k(o,29)))))));
                            local i,N,Z=b,G:nk(d),G:nk(S);
                            i[S]=G:nk(k(N,125)+G:Tk(953912837,4294967295)+(G:Tk(3341054459,Z)+G:Tk(3341054459,(v(Z)))));
                            o,Z,i=j,G:nk(u),G:nk(d);
                            o[S]=G:nk(k(Z,120)+G:Tk(2079193149,4294967295)+(G:Tk(2215774147,i)+G:Tk(2215774147,(v(i)))));
                            S-=1;
                        else
                            if M then
                                for G in p,M,nil do
                                    if M then
                                        local i=M[G];
                                        if i then
                                            i[3]=i;
                                            i[4]=B[G];
                                            i[5]=4;
                                            M[G]=nil;
                                        end;
                                    end;
                                end;
                            end;
                            return W(B[K[S]],1,B[K[S]][P]);
                        end;
                        S+=1;
                    end;
                end;
            end;elseif x<=1 then
            return Q;
        else
            A=r[r[10]];
            C=r[r[7]];
            K,x,Q,s,R,D,w,O,U,H=r[r[9]],0,12,16,15,13,14,6,8,11;
        end;
    end;
end,L=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if C<=84 then
        local k,E,z,V=K[K[13]],K[K[8]],K[K[10]],K[K[12]];
        k[0]=K[K[14]];
        local _=K[16];
        return 176,A[1],A[2],k,E,z,V,0,_,N;elseif C<=85 then
        local C,K=h+128*(N-128),i+2;
        return 133,A[1],A[2],o,P,K,Z,r,e,C;
    else
        local C,K,k,E=G[97](r,3+i),(e-128)*16384,2097152*(N-128),128*(h-128);
        local G,e=C%128+2097152*(C-C%128)+(E+k+K),4+i;
        return 17,A[1],A[2],o,P,e,Z,r,G,N;
    end;
end,[43]=next,vk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if P<=146 then
        if P<=145 then
            local E,z,V=N[1],N[2],N[5];
            local _,a=E+z,z<=0;
            local E,z,v=not a,_>=V,_<=V;
            V=a and z or E and v;
            N[1]=_;
            if V then
                return 38,N,k,e,K,_;
            else
                return 135,N,k,e,K,C;
            end;
        else
            local E=16384*(K-128);
            local z=(A-128)*128+(E+r);
            return 44,N,k,3+e,z,C;
        end;elseif P<=147 then
        local A=1+0;
        local P=1-A;
        return 132,{Z+0,N,P,nil,A},k,0,K,C;
    else
        local A=(o+k*r)%256;
        G[72](i,h,(G[47](G[97](Z,e+h),K,A)));
        return 4,N,A,e,K,C;
    end;
end,_k=function(G,i,r,A)
    local C=G[35];
    C();
    local K=G.aH;
    for G,o in i,r,A do
        C(K,G,o);
    end;
end,[48]=function(G,i,r,r,r)
    return function()
        local r,A,C,K,o,N,Z,e,h,P,k,E,z=3;
        while true do
            if r<=4 then
                if r<=1 then
                    if r<=0 then
                        local V=G[66](o+1,255);
                        local _=G[66](N+P[V],255);
                        P[V],P[_]=P[_],P[V];
                        local a=P[G[66](P[V]+P[_],255)];
                        G[72](k,C,(G[47](G[97](Z,e+C),a)));
                        r,o,N=5,V,_;
                    else
                        return k;
                    end;elseif r<=2 then
                    local V=G[66](o+1,255);
                    local _=G[66](N+P[V],255);
                    P[V],P[_]=P[_],P[V];
                    local a,v=G[53](0,(G[57](P[G[66](P[V]+P[_],255)],0))),G[66](V+1,255);
                    V=G[66](_+P[v],255);
                    r,C,K,o,N=8,a,v,V,P[V];elseif r<=3 then
                    local V=i[1][3][i[1][5]];
                    local _=i[2][3][i[2][5]];
                    local a=G[41](V)-_;
                    local v,Y,W=i[3][3][i[3][5]],G[118](a),a-a%4;
                    local i,p=W-1,4+0;
                    r,A,o,N,Z,e,h,P,k,E=6,{nil,A,0-p,p,i+0},0,0,V,_,a,v,Y,W;
                else
                    r,A=1,A[2];
                end;elseif r<=7 then
                if r<=5 then
                    local i,V,_=A[5],A[3],A[4];
                    local a,v=i+V,V<=0;
                    local V,Y,W=not v,a>=_,a<=_;
                    i=v and Y or V and W;
                    A[5]=a;
                    if i then
                        r,C=0,a;
                    else
                        r=4;
                    end;elseif r<=6 then
                    local i,V,_=A[3],A[4],A[5];
                    local a,v=i+V,V<=0;
                    local V,Y,W=not v,a>=_,a<=_;
                    i=v and Y or V and W;
                    A[3]=a;
                    if i then
                        r,z=2,a;
                    else
                        r=7;
                    end;
                else
                    r,A=9,A[2];
                end;elseif r<=8 then
                P[K],P[o]=N,P[K];
                local i,V=G[53](C,(G[57](P[G[66](P[K]+P[o],255)],8))),G[66](K+1,255);
                local _=G[66](o+P[V],255);
                P[V],P[_]=P[_],P[V];
                r,C,K,o,N=10,i,V,_,P[G[66](P[V]+P[_],255)];elseif r<=9 then
                local i,V=h-1,1+0;
                local h=E-V;
                r,A=5,{nil,A,V,i+0,h};
            else
                local i,A=G[57](N,16),G[66](K+1,255);
                local h=G[66](o+P[A],255);
                local E,V=P[h],P[A];
                P[A]=E;
                P[h]=V;
                V=G[53](C,i,(G[57](P[G[66](P[A]+P[h],255)],24)));
                G[124](k,z,(G[47](G[37](Z,e+z),V)));
                r,C,K,o,N=6,A,h,A,h;
            end;
        end;
    end;
end,b=function(G,i,r,A,C,K,o,N,Z)
    if i<=66 then
        local i=G[97](C,A+2);
        return i<128 and 237 or 296,o[1],o[2],A,Z,i;
    else
        local i,e,h,P=G[97](C,A+3),(Z-128)*16384,2097152*(N-128),128*(r-128);
        local G=i%128;
        local r,C=(i-i%128)*2097152+e+(G+(P+h)),4+A;
        return 175,o[1],o[2],C,r,K;
    end;
end,ak=function(G,i,r,A,C,K,o)
    if o<=119 then
        local N=C+A;
        local Z=G[97](i,N);
        if not(Z<128)then
            return 128,i,N,Z,K;
        else
            return 41,N,Z,A,K;
        end;elseif o<=120 then
        local o=G[97](A,r+2);
        if not(o<128)then
            return 141,i,C,A,o;
        else
            return 87,i,C,o,K;
        end;
    else
        local r=G[97](C,2+i);
        if r<128 then
            return 49,i,r,A,K;
        else
            return 182,i,C,A,r;
        end;
    end;
end,bk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if Z<=57 then
        o(P,A,(G[47](i,N,(G[97](K,A+h)))));
        local Z,k=2,(r+N*C)%256;
        G[72](P,Z,(G[47](G[97](K,h+Z),i,k)));
        Z=3;
        local P=(k*C+r)%256;
        return 196,i,K,Z,P,G[72],(G[47](P,G[97](K,h+Z),i));
    else
        local G=(K-128)*16384;
        local K=r+128*(C-128)+G;
        return 189,3+i,K,A,N,o,e;
    end;
end,[97]=buffer.readu8,[36]=buffer.fill,Sk=function(G)
    return true,45,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[59]=buffer.readu16,wk=function(G,i,r,A,C,K,o,N)
    if A<=52 then
        if A<=51 then
            local Z=(o-128)*128+C;
            return 169,2+K,Z,N,i;
        else
            local Z=r+(N-128)*128;
            return 189,K,o+2,Z,i;
        end;elseif A<=53 then
        return 138,G:n(C,K),o,N,i;
    else
        local i=G[97](r,o+2);
        return 128>i and 92 or 236,K,o,N,i;
    end;
end,[42]=coroutine.create,Uk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if i<=18 then
        if i<=17 then
            local k=h[2];
            P[r]=K;
            return 78,k,C,P,r,Z,o,A,e;
        else
            local k,E,z,V,_,a=P+1,69,79,(200+C)%256,G[118](8),0;
            local v=(z+E*V)%256;
            G[72](_,a,(G[47](v,200,(G[97](K,a+k)))));
            return 202,h,k,200,E,z,_,1,(E*v+z)%256;
        end;elseif i<=19 then
        local i,k,E,z=G[97](N,P+3),(r-128)*16384,2097152*(K-128),(Z-128)*128;
        local G=i%128;
        local N=E+((i-i%128)*2097152+z)+(G+k);
        return 180,h,C,P+4,N,Z,o,A,e;
    else
        return 11<K and 79 or 159,h,C,P,r,Z,o,A,e;
    end;
end,[94]=buffer.readi32,Qk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if i<=11 then
        if i<=10 then
            local z=G:n(C,o);
            G[h]=z;
            return 89,N,z,k,K,r;
        else
            local h,z=G[127](C),1+0;
            return 78,{nil,1-z,C+0,z,N},o,h,K,r;
        end;elseif i<=12 then
        P(E,K,(G[47](k,Z,r)));
        local i,Z=4,(A+r*C)%256;
        G[72](E,i,(G[47](Z,G[97](e,o+i),k)));
        i=5;
        local h=(A+C*Z)%256;
        G[72](E,i,(G[47](k,h,(G[97](e,i+o)))));
        return 165,N,o,k,h,6;
    else
        return not not(e~=3)and 215 or 229,N,o,k,K,r;
    end;
end,HH=function(G,i,r,A,C,K,o,N)
    if C<=216 then
        if C<=215 then
            local Z=r+1;
            return 106,N[1],N[2],Z,i,K;
        else
            local Z=G[97](A,r+2);
            return 128>Z and 4 or 58,N[1],N[2],r,i,Z;
        end;elseif C<=217 then
        local Z=G[97](A,r+1);
        return not(Z<128)and 90 or 62,N[1],N[2],r,Z,K;elseif C<=218 then
        local C,Z=(i-128)*128+o,r+2;
        return 221,N[1],N[2],Z,C,K;
    else
        local C=G[97](A,2+r);
        return not(C>=128)and 253 or 97,N[1],N[2],r,i,C;
    end;
end,[22]=bit32.lrotate,[116]=unpack,[28]=buffer.writebits,F1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if N<=232 then
        if N<=231 then
            local E=G[97](e,2+A);
            if not(E<128)then
                return 188,C,A,e,E;
            else
                return 140,C,A,E,P;
            end;
        else
            r(P,i,k);
            local r,k=6,(Z+o*K)%256;
            G[72](P,r,(G[47](k,A,(G[97](e,C+r)))));
            r=7;
            local E=(o*k+Z)%256;
            G[72](P,r,(G[47](G[97](e,r+C),A,E)));
            return 138,G[8](P,h),A,e,P;
        end;elseif N<=233 then
        return 150,A+(C-128)*128,2,e,P;
    else
        local r=(P+C*Z)%256;
        G[72](i,K,(G[47](r,e,(G[97](h,A+K)))));
        return 230,r,A,e,P;
    end;
end,[58]=buffer.writeu16,q1=function(G,i,r,A,C,K,o)
    if o<=203 then
        local o=G[97](K,2+i);
        return not(128>o)and 42 or 103,A,o;
    else
        local o,N,Z,e=G[97](i,A+3),(K-128)*16384,(r-128)*2097152,(C-128)*128;
        local G,i=o%128,2097152*(o-o%128);
        local C,K=e+Z+i+(G+N),4+A;
        return 163,C,r;
    end;
end,VH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if o<=154 then
        if o<=153 then
            local P=G[97](K,C+2);
            return not(128<=P)and 293 or 33,N[1],N[2],e,C,A,P;
        else
            local P=G[97](i,2+r);
            return not(128<=P)and 121 or 109,N[1],N[2],e,C,P,h;
        end;elseif o<=155 then
        local i=(e-128)*16384;
        local r,P=Z+((A-128)*128+i),3+C;
        return 168,N[1],N[2],r,P,A,h;elseif o<=156 then
        local i,r=Z+(A-128)*128,2+C;
        return 279,N[1],N[2],e,r,i,h;
    else
        local i=G[97](K,C+1);
        return not(128>i)and 135 or 260,N[1],N[2],e,C,A,i;
    end;
end,Mk=function(G,i,r,A,C,K,o,N)
    if o<=9 then
        if o<=8 then
            local Z,e,h,P=G[97](C,3+r),16384*(i-128),2097152*(A-128),(K-128)*128;
            local k,E=Z%128,(Z-Z%128)*2097152;
            Z=e+(P+h+(E+k));
            return 26,C,r+4,Z;
        else
            return 4,C,r+1,i;
        end;elseif o<=10 then
        local o=G[118](K);
        G[51](o,0,C,r,K);
        local Z=r+K;
        N[i]=o;
        local K,o=G[97](C,Z),1+Z;
        N[5]=0~=K;
        G[55]=o;
        K=G:n(N,A);
        return 29,G[K[K[2]]](G,G.x,nil,K),r,i;
    else
        return 10,C,1+r,i;
    end;
end,nk=function(G,G)
    return G%4294967296;
end,fH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if Z<=226 then
        if Z<=225 then
            local P=r+1;
            return 221,h[1],h[2],i,P,e,K,A,N;
        else
            C[e]=K;
            local C=G[97](o,r);
            return C<128 and 308 or 137,h[1],h[2],i,r,2,C,A,N;
        end;elseif Z<=227 then
        local C=G[97](o,r+1);
        return not(C>=128)and 201 or 216,h[1],h[2],i,r,e,K,A,C;elseif Z<=228 then
        local G,C=N+128*(A-128),2+r;
        return 194,h[1],h[2],i,C,e,K,G,N;
    else
        local G=1+i;
        return 57,h[1],h[2],G,r,e,K,A,N;
    end;
end,[56]=coroutine.wrap,[96]=string.sub,[18]=table.concat,kH=function(G,G,i,r,A,C,K,o)
    if G<=314 then
        if G<=313 then
            local N,Z,e=r[4],r[5],r[3];
            local h,P=N+Z,Z<=0;
            local N,k,E=not P,h>=e,h<=e;
            Z=P and k or N and E;
            r[4]=h;
            if Z then
                return 252,K[1],K[2],i,A,h;
            else
                return 297,K[1],K[2],i,A,C;
            end;
        else
            local r,N=128*(C-128)+o,A+2;
            return 254,K[1],K[2],i,N,r;
        end;elseif G<=315 then
        local r,N=o+128*(C-128),2+A;
        return 231,K[1],K[2],i,N,r;elseif G<=316 then
        local G=1+i;
        return 284,K[1],K[2],G,A,C;
    else
        local G=A+1;
        return 276,K[1],K[2],i,G,C;
    end;
end,Xk=function(G,i,r,A,C,K,o,N,Z)
    if r<=4 then
        if r<=3 then
            return not(26<A)and 160 or 197,i,C,o,A,K;
        else
            local e,h,P=i[3],i[2],i[5];
            local k,E=e+h,h<=0;
            local e,z,V=not E,k>=P,k<=P;
            h=E and z or e and V;
            i[3]=k;
            if h then
                return 148,i,C,o,A,k;
            else
                return 61,i,C,o,A,K;
            end;
        end;elseif r<=5 then
        return 138,i[4],C,o,A,K;
    else
        local r,A=N[6],N[7][Z]+1;
        local C=G[97](r,A);
        return not not(128<=C)and 219 or 129,i,r,A,C,K;
    end;
end,[1]=coroutine.status,r=function(G,G,i,r,A,C,K,o,N,Z)
    if N<=129 then
        if N<=128 then
            local e,h=G+(K-128)*128,2+r;
            return 46,o[1],o[2],i,h,e,A;
        else
            local e=r+1;
            return 311,o[1],o[2],i,e,K,A;
        end;elseif N<=130 then
        local e=(i-128)*16384;
        local h,P=(K-128)*128+G+e,r+3;
        return 71,o[1],o[2],h,P,K,A;elseif N<=131 then
        local G=(A-128)*16384;
        local N,e=128*(C-128)+(Z+G),3+r;
        return 231,o[1],o[2],i,e,K,N;
    else
        local G=16384*(A-128);
        local A,N=128*(C-128)+(Z+G),3+r;
        return 254,o[1],o[2],i,N,K,A;
    end;
end,O=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if e<=76 then
        local E,z=A+(16384*(P-128)+(r-128)*128),3+o;
        return 39,K,k[1],k[2],N,h,C,z,Z,E;elseif e<=77 then
        local A,e=K[1],G[97](i,0);
        return e<128 and 184 or 110,A,k[1],k[2],h,{},e,o,Z,P;
    else
        local A,e,E,z=G[97](i,o+3),(Z-128)*16384,2097152*(P-128),128*(r-128);
        local G=A%128;
        local i,r=(A-A%128)*2097152+(G+e+(E+z)),o+4;
        return 174,K,k[1],k[2],N,h,C,r,i,P;
    end;
end,Y=function(G,i,r,A,C,K,o,N,Z,e,h)
    if N<=11 then
        if N<=10 then
            local P=G[97](h,1+r);
            return P<128 and 268 or 145,C[1],C[2],Z,o,i,P;
        else
            local r=G[97](h,Z+1);
            return not(r<128)and 75 or 164,C[1],C[2],Z,o,r,K;
        end;elseif N<=12 then
        local G,r=(i-128)*128+K,Z+2;
        return 245,C[1],C[2],r,o,G,K;elseif N<=13 then
        local G,r,N=e[5],e[1],e[3];
        local h,P=G+r,r<=0;
        local G,k,E=not P,h>=N,h<=N;
        r=P and k or G and E;
        e[5]=h;
        if r then
            return 326,C[1],C[2],Z,o,h,K;
        else
            return 161,C[1],C[2],Z,o,i,K;
        end;
    else
        local G,r=(o-128)*128+A,Z+2;
        return 263,C[1],C[2],r,G,i,K;
    end;
end,GH=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if N then
        if i<=318 then
            local N,E,z,V=G[97](Z,3+h),16384*(e-128),(P-128)*2097152,(k-128)*128;
            local k,_=N%128+(z+(N-N%128)*2097152+(V+E)),4+h;
            return 18,o[1],o[2],_,r,A,k,P;
        else
            local N,k=C[3],G[97](Z,h);
            return not not(k>=128)and 89 or 98,o[1],o[2],h,N,k,e,P;
        end;elseif i<=320 then
        local C=G[97](Z,1+r);
        return not(128<=C)and 314 or 196,o[1],o[2],h,r,A,e,C;elseif i<=321 then
        local G=r+1;
        return 245,o[1],o[2],h,G,A,e,P;
    else
        local G=(A-128)*16384;
        local i,A=e+(128*(K-128)+G),h+3;
        return 57,o[1],o[2],A,r,i,e,P;
    end;
end,W=function(G,...)
    (...)[...]=nil;
end,ZH=function(G,i,r,A,C,K,o,N,Z,e,h)
    if N<=302 then
        local P=K+1;
        return 304,e[1],e[2],P,h,o,C;elseif N<=303 then
        local N=(C-128)*16384;
        local P,k=Z+128*(r-128)+N,K+3;
        return 63,e[1],e[2],k,h,o,P;
    else
        i[h]=o;
        local i=G[97](A,K);
        return not(i>=128)and 246 or 2,e[1],e[2],K,1,i,C;
    end;
end,Jk=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if Z<=63 then
        if Z<=62 then
            return not(231<K)and 1 or 6,o,A,N,r,K,e,P,C;
        else
            local k,E,z,V=G[97](i,3+N),16384*(r-128),(K-128)*2097152,(e-128)*128;
            local i=k%128;
            local _=(k-k%128)*2097152+E+i+(z+V);
            return 119,o,A,4+N,_,K,e,P,C;
        end;elseif Z<=64 then
        local i,Z,k,E,z=G[93],(225+A)%256,G[118](h),h-1,1+0;
        return 145,{0-z,z,o,nil,E+0},Z,225,r,i,69,79,k;
    else
        return not not(K<=132)and 142 or 199,o,A,N,r,K,e,P,C;
    end;
end,Rk=function(G,i,r,A,C,K,o,N,Z)
    if N<=18 then
        if N<=17 then
            local e=(o-128)*128+i;
            return 10,2+r,Z,K,e;
        else
            local e,h,P,k=G[97](A,3+r),(K-128)*16384,(o-128)*2097152,(i-128)*128;
            local G=e%128;
            local i=(e-e%128)*2097152+(h+G+(k+P));
            return 5,r+4,Z,i,o;
        end;elseif N<=19 then
        local G,i,A=C[3],C[4],C[2];
        local N,e=G+i,i<=0;
        local i,h,P=not e,N>=A,N<=A;
        G=e and h or i and P;
        C[3]=N;
        if G then
            return 14,r,Z,K,N;
        else
            return 13,r,Z,K,o;
        end;
    else
        local G=16384*(Z-128);
        local i=o+(128*(K-128)+G);
        return 26,r+3,i,K,o;
    end;
end,e=function(G,i,r,A,C,K,o,N)
    if o<=51 then
        local o,Z,e,h=G[97](i,N+3),(A-128)*16384,(r-128)*2097152,128*(K-128);
        local G=o%128;
        local i,K=e+(2097152*(o-o%128)+G)+(h+Z),4+N;
        return 166,C[1],C[2],K,i;
    else
        local G,i=128*(A-128)+r,2+N;
        return 39,C[1],C[2],i,G;
    end;
end,Yk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if k<=0 then
        local E=C+(e-128)*128;
        return 130,r+2,E,C,K,Z,i,P,h,A,N;elseif k<=1 then
        local k,E,z,V,_=e+1,69,79,(94+r)%256,0;
        return 123,k,94,E,z,G[118](2),_,(z+V*E)%256,G[72],G[97],_+k;
    else
        local G=(e-128)*16384;
        local e=o+(128*(C-128)+G);
        return 130,3+r,e,C,K,Z,i,P,h,A,N;
    end;
end,pH=function(G,i,r,A,C,K,o,N,Z)
    if o<=212 then
        N[Z]=r;
        local N=G[97](K,i);
        return not not(N>=128)and 26 or 215,A[1],A[2],C,13,N;elseif o<=213 then
        local o=G[97](K,2+i);
        return not(128>o)and 115 or 130,A[1],A[2],C,o,r;
    else
        local G=A[1][4];
        if not not G then
            return 79,A[1],A[2],G,Z,r;
        else
            return 152,A[1],A[2],C,Z,r;
        end;
    end;
end,Ik=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if Z<=82 then
        if Z<=81 then
            return 122,o+1,A,r,C,e,N,K,h,i,k;
        else
            local E,z,V,_=1+A,(231+o)%256,G[118](1),0;
            G[72](V,_,(G[47]((79+z*69)%256,G[97](r,_+E),231)));
            return 138,-G[97](V,P),A,r,C,e,N,K,h,i,k;
        end;elseif Z<=83 then
        local r,Z,E,z,V,_=1+A,69,79,(216+o)%256,G[118](16),0;
        local a=(E+z*Z)%256;
        G[72](V,_,(G[47](a,216,(G[97](P,_+r)))));
        _=1;
        return 200,r,216,Z,E,V,_,(E+a*Z)%256,G[72],G[97],_+r;
    else
        local r=G[97](P,o+2);
        return not(128<=r)and 206 or 228,o,A,r,C,e,N,K,h,i,k;
    end;
end,ok=function(G,i,r,A,C,K,o,N)
    if i<=104 then
        local Z,e,h,P=G[97](o,3),(K-128)*16384,(r-128)*2097152,(N-128)*128;
        local N=Z%128;
        return 150,e+((Z-Z%128)*2097152+N+P)+h,4,A;elseif i<=105 then
        local i=1+r;
        local N=G[97](C,i);
        return not(N<128)and 198 or 81,i,N,A;
    else
        local i=G[97](o,2+r);
        return not(i>=128)and 58 or 223,K,r,i;
    end;
end,[78]=table.pack,S=function(G,i,r,A,C,K,o,N)
    if C<=7 then
        local Z=G[97](o,1+N);
        return 128>Z and 73 or 307,r[1],r[2],N,K,Z;elseif C<=8 then
        local C=N+1;
        return 63,r[1],r[2],C,K,A;
    else
        local C,Z,e,h=G[97](o,3+N),16384*(K-128),(i-128)*2097152,(A-128)*128;
        local G,i=e+(C%128+(h+(C-C%128)*2097152)+Z),4+N;
        return 189,r[1],r[2],i,G,A;
    end;
end,g=function(G,i,r,A,C,K,o,N,Z,e,h,P)
    if e<=47 then
        if e<=46 then
            local k,E=G[97](r,Z),Z+1;
            G[36](o,P+i,k,C);
            return N[1][5]and 124 or 214,N[1],N[2],Z,A;
        else
            local G=1+Z;
            return 263,N[1],N[2],G,A;
        end;elseif e<=48 then
        local G=16384*(A-128);
        local i,r=(K-128)*128+G+h,Z+3;
        return 175,N[1],N[2],r,i;elseif e<=49 then
        local G,i=h+((A-128)*16384+(K-128)*128),Z+3;
        return 294,N[1],N[2],i,G;
    else
        local G,i=(A-128)*128+K,2+Z;
        return 294,N[1],N[2],i,G;
    end;
end,xH=function(G,i,r,A,C,K,o,N,Z,e)
    if C<=160 then
        if C<=158 then
            local h=(i-128)*128+e;
            return 306,K,N[1],N[2],h,2,o,A;elseif C<=159 then
            local h,P=(A-128)*128+r,2+i;
            return 171,K,N[1],N[2],P,e,o,h;
        else
            local r=1+e;
            return 287,K,N[1],N[2],i,r,o,A;
        end;elseif C<=161 then
        return 93,K[4],N[1],N[2],i,e,o,A;elseif C<=162 then
        local r=G[97](Z,e);
        return not not(r>=128)and 126 or 193,K,N[1],N[2],r,e,o,A;
    else
        local G,r,C=K[5],K[1],K[2];
        local Z,h=G+r,r<=0;
        local G,r,P=not h,Z>=C,Z<=C;
        C=h and r or G and P;
        K[5]=Z;
        if C then
            return 197,K,N[1],N[2],i,e,Z,A;
        else
            return 172,K,N[1],N[2],i,e,o,A;
        end;
    end;
end,o=function(G,i,r,A,C,K,o,N,Z,e)
    if e<=102 then
        local e,h=G[37](i,A),A+4;
        local P,k,E,z=G[37](i,h),4+h,o-o%1,1+0;
        h=E-z;
        return 122,{e+0,z,Z,h,nil},K[1],K[2],e,P,N,k;
    else
        r[N]=C;
        local r=G[97](i,o);
        return not(r>=128)and 205 or 320,Z,K[1],K[2],A,o,6,r;
    end;
end,[54]=Vector2.new,R=function(G,...)
    return(...)[...];
end,Hk=function(G,i,r,A,C,K,o,N)
    if C<=26 then
        if C<=25 then
            local Z=K+1;
            local e=G[97](i,Z);
            return not not(e>=128)and 166 or 16,Z,e,o,A;
        else
            local Z,e,h=r[2],r[3],r[1];
            local P,k=Z+e,e<=0;
            local e,E,z=not k,P>=h,P<=h;
            Z=k and E or e and z;
            r[2]=P;
            if Z then
                return 97,N,K,P,A;
            else
                return 5,N,K,o,A;
            end;
        end;elseif C<=27 then
        local r=G[97](i,2+N);
        return not not(r>=128)and 195 or 75,N,K,o,r;
    else
        local G=(K-128)*16384;
        local r=(o-128)*128+(i+G);
        return 122,N+3,r,o,A;
    end;
end,Q1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if k<=201 then
        local k=G[97](E,2+i);
        return not not(128<=k)and 212 or 146,k,N,P,r,K,o;
    else
        G[72](A,N,(G[47](G[97](e,N+Z),i,P)));
        local r,K=2,(P*h+C)%256;
        G[72](A,r,(G[47](G[97](e,Z+r),K,i)));
        r=3;
        return 168,C,r,(C+h*K)%256,G[72],G[97],r+Z;
    end;
end,jH=function(G,i,r,A,C,K,o,N,Z,e)
    if o<=180 then
        if o<=179 then
            local h=G[97](e,K+2);
            return not not(128<=h)and 186 or 183,C[1],C[2],i,K,N,r,h;
        else
            local h=G[97](e,K);
            return not(128<=h)and 310 or 267,C[1],C[2],i,K,h,r,Z;
        end;elseif o<=181 then
        local G=16384*(N-128);
        local e,h=A+((r-128)*128+G),i+3;
        return 171,C[1],C[2],h,K,e,r,Z;elseif o<=182 then
        local G,o=A+128*(r-128),K+2;
        return 274,C[1],C[2],i,o,N,G,Z;
    else
        local G=16384*(r-128);
        local r,o=128*(A-128)+(G+Z),K+3;
        return 106,C[1],C[2],i,o,N,r,Z;
    end;
end,yk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E,z)
    if E<=123 then
        if E<=122 then
            local V,_,_=G[97](C,o),1+o,G[118](z);
            G[36](_,0,V);
            return 138,_,e;
        else
            r(K,A,(G[47](z,N,(h(P,i)))));
            local i=1;
            G[72](K,i,(G[47](z,(N*Z+e)%256,(G[97](P,i+o)))));
            return 138,G[59](K,C),e;
        end;elseif E<=124 then
        local G,i,r=k[1],k[4],k[3];
        local A,C=G+i,i<=0;
        local G,K,N=not C,A>=r,A<=r;
        i=C and K or G and N;
        k[1]=A;
        if i then
            return 67,o,A;
        else
            return 17,o,e;
        end;
    else
        return 80<P and 193 or 31,o,e;
    end;
end,tk=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if k<=89 then
        local z=N[N[3]]-1;
        N[N[3]]=z;
        return z==0 and 207 or 138,N,P;elseif k<=90 then
        local k,z,V=h[4],h[2],h[3];
        local _,a=k+z,z<=0;
        local k,v,Y=not a,_>=V,_<=V;
        z=a and v or k and Y;
        h[4]=_;
        if z then
            return 40,N,_;
        else
            return 100,N,P;
        end;
    else
        P(Z,K,(G[47](A,e,(r(o,N+K)))));
        local r,K=15,(E*A+i)%256;
        G[72](Z,r,(G[47](G[97](o,N+r),K,e)));
        return 138,G[85](G[64](Z,C),G[64](Z,4),G[64](Z,8),(G[64](Z,12))),P;
    end;
end,[90]=buffer.writef64,j1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k)
    if C<=182 then
        local C,E,z,V=G[97](Z,K+3),16384*(i-128),(P-128)*2097152,(r-128)*128;
        local _=C%128;
        local a,v=z+2097152*(C-C%128)+E+(_+V),K+4;
        return 11,N,K,a,i,P,r,A,e,o,k,h;
    else
        local i,r,A,C,o=1+K,69,79,(N+250)%256,0;
        return 237,i,250,Z,r,A,G[118](2),o,(r*C+A)%256,G[72],G[97],o+i;
    end;
end,[51]=buffer.copy,Ok=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E,z)
    if K<=67 then
        if K<=66 then
            C(e,o,(G[47](z,i(N,A),r)));
            local i,A=2,(P+h*z)%256;
            G[72](e,i,(G[47](r,G[97](N,i+E),A)));
            i=3;
            local C=(A*h+P)%256;
            G[72](e,i,(G[47](G[97](N,E+i),C,r)));
            return 138,k,G[37](e,Z),N,h,P,e,o;
        else
            h[P]=G[47](E,Z*P);
            return 124,k,E,N,h,P,e,o;
        end;elseif K<=68 then
        local i=16384*(h-128);
        local r=e+(128*(P-128)+i);
        return 119,k,E,3+N,r,P,e,o;
    else
        local i,r,A,C=(124+E)%256,G[118](h),h-1,1+0;
        local G=0-C;
        return 230,{A+0,k,nil,G,C},i,N,124,69,79,r;
    end;
end,[13]=buffer.readi8,YH=function(G,i,r,A,C,K,o,N,Z,e)
    if N<=194 then
        e[Z]=o;
        e[e[1]]=i;
        local N=G[97](A,K);
        return not not(N>=128)and 118 or 262,r[1],r[2],5,C,N;
    else
        local K,N,e,h=G[97](A,i+3),(C-128)*16384,2097152*(Z-128),128*(o-128);
        local G,A=K%128+(h+(K-K%128)*2097152+(N+e)),i+4;
        return 28,r[1],r[2],A,G,Z;
    end;
end,h1=function(G,i,r,A,C,K,o,N,Z,e,h,P,k,E)
    if E<=198 then
        if E<=197 then
            return not(r>52)and 162 or 125,C,i,e;
        else
            local z=G[97](k,1+h);
            return not not(z>=128)and 222 or 43,z,i,e;
        end;elseif E<=199 then
        return not(134<Z)and 144 or 238,C,i,e;
    else
        o(N,i,(G[47](e,A,(K(k,P)))));
        local i,K=2,(Z+r*e)%256;
        G[72](N,i,(G[47](K,G[97](k,h+i),A)));
        i=3;
        local o=(r*K+Z)%256;
        G[72](N,i,(G[47](A,o,(G[97](k,h+i)))));
        return 29,C,4,Z+r*o;
    end;
end,[34]=xpcall,fk=function(G,i,r,A,C,K,o,N,Z,e)
    if A<=33 then
        if A<=32 then
            return 69,1+N,e,Z,K;
        else
            local h=1+N;
            return 11,N,e,Z,K;
        end;elseif A<=34 then
        local A=G[97](e,N+1);
        if not(A>=128)then
            return 47,N,A,Z,K;
        else
            return 121,N,e,A,K;
        end;
    else
        G[72](o,K,(G[47](C,G[97](e,i+K),N)));
        local A,K=10,(Z+r*C)%256;
        G[72](o,A,(G[47](N,K,(G[97](e,A+i)))));
        A=11;
        local C=(Z+K*r)%256;
        G[72](o,A,(G[47](N,G[97](e,i+A),C)));
        return 133,N,e,Z,C;
    end;
end},{}):J1(...);