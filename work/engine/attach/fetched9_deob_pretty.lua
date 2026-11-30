return setmetatable({v=function(O,J,Y,M,H,W,m,F,X,g,z)
    if g<=82 then
        if g<=81 then
            local x=O[71](z,H+1);
            return 128>x and 23 or 20,z,W,m,x;
        else
            local x=O[71](z,H);
            return x>=128 and 50 or 78,z,x,m,F;
        end;elseif g<=83 then
        if W~=1 then
            return 41,M,W,m,F;
        else
            return 134,z,W,m,F;
        end;elseif g<=84 then
        local O,M,g=J[3],J[5],J[2];
        local x,i=O+M,M<=0;
        M,O=x>=g,x<=g;
        g=i and M or not i and O;
        J[3]=x;
        if g then
            return 158,z,W,x,F;
        else
            return 111,z,W,m,F;
        end;
    else
        X[H]=Y;
        return 150,z,W,m,F;
    end;
end,[4]=pairs,K=function(O,J,Y,M,H,W,m,F)
    if W<=127 then
        local W=O[71](m,J+3);
        local O,X,g,z,x=(Y-128)*16384,128*(H-128),(F-128)*2097152,W%128,2097152*(W-W%128);
        return 143,O+(g+z)+x+X,J+4;
    else
        Y[F]=M;
        return 133,m,J;
    end;
end,q7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if g<=152 then
        local k,h,h=W+1,0,(171+(X+31)%256*229)%256;
        O[96](O.Qo,0,(O[57](31,h,(O[71](Y,0+k)))));
        return 88,M,W,O[71](O.Qo,M),Y,z,i,H,F,x;elseif g<=153 then
        local g,k,h,T=W+1,(X+55)%256,926365495,0;
        local C,S,Q=O[80],O.Qo,O[92](J,g+T);
        C(S,T,(O[57](O.Uo[k],Q,h)));
        Q=O.go[k];
        T=4;
        return 19,g,h,Q,T,O[80],O.Qo,O[92](J,g+T),O.Uo[Q],O[57];
    else
        local O=W-128;
        local J=16384*(Y-128)+(O+128*m);
        return 3,3+M,J,X,Y,z,i,H,F,x;
    end;
end,E7=function(O,J,Y,M,H,W,m,F,X)
    if Y<=72 then
        local g=O[71](X,m+1);
        return 128>g and 146 or 122,F,g;elseif Y<=73 then
        return 88,m+4294967296*M,W;
    else
        local Y=O[71](W,3+M);
        local O,W,m,g=(J-128)*16384,(X-128)*128,2097152*(H-128),Y%128;
        local J,H=m+(Y-Y%128)*2097152+(O+(g+W)),4+M;
        return 170,F,J;
    end;
end,t=function(O,O,J,Y,M,H)
    if Y<=0 then
        return 117,J+1,M;
    else
        local J,Y,W=H[1],H[3],H[5];
        local m,F=J+Y,Y<=0;
        Y,J=m>=W,m<=W;
        W=F and Y or not F and J;
        H[1]=m;
        if W then
            return 36,O,m;
        else
            return 152,O,M;
        end;
    end;
end,[106]=function(O,O,O,O,O)
    return function(O,J,J)
        local J=O[1];
        local Y=O[2];
        return function()
            local O=0;
            while true do
                if O<=1 then
                    if O<=0 then
                        J[6][J[5]]=(779091*J[6][J[5]]+52845815)%268435456;
                        J[6][J[5]]=(410411*J[6][J[5]]+75472699)%268435456;
                        J[6][J[5]],O=(994155*J[6][J[5]]+21374691)%268435456,2;
                    else
                        J[6][J[5]]=(413375*J[6][J[5]]+210177307)%268435456;
                        J[6][J[5]]=(1012965*J[6][J[5]]+95242991)%268435456;
                        J[6][J[5]],O=(652581*J[6][J[5]]+261690033)%268435456,3;
                    end;elseif O<=2 then
                    Y[6][Y[5]]=(1*Y[6][Y[5]]+55730210)%268435456;
                    J[6][J[5]]=(360903*J[6][J[5]]+78063871)%268435456;
                    J[6][J[5]],O=(77335*J[6][J[5]]+69536353)%268435456,1;
                else
                    return;
                end;
            end;
        end;
    end;
end,e7=function(O,J,Y,M,H,W,m,F)
    if H<=33 then
        return W~=148 and 82 or 42,M,Y,F;elseif H<=34 then
        local H=O[71](J,2+Y);
        return H<128 and 4 or 159,M,Y,H;
    else
        local J=Y+1;
        local Y=O[71](m,J);
        return Y<128 and 12 or 67,J,Y,F;
    end;
end,po=function(O,J,Y,M,H,W,m,F,X)
    if F<=10 then
        if F<=9 then
            local g=O[71](X,W+3);
            local z,x,i,k=(M-128)*16384,(m-128)*128,2097152*(J-128),g%128;
            local J=2097152*(g-g%128)+x+(k+i)+z;
            return 33,Y,4+W,J,m,H;
        else
            local J=O[71](X,2+W);
            return J<128 and 3 or 34,Y,W,M,m,J;
        end;elseif F<=11 then
        local J=O[71](X,W+1);
        return 128<=J and 26 or 6,Y,W,M,J,H;
    else
        return 23,Y[1],W,M,m,H;
    end;
end,V7=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if J<=13 then
        if J<=12 then
            return 26,X,g,F,z,W,(O[71](g,2+F));
        else
            return 24,1+X,g,F,z,W,H;
        end;elseif J<=14 then
        local J,i=M[6][x],M[5];
        local M=J+1;
        J=O[71](i,M);
        return J>=128 and 23 or 9,X,i,M,J,W,H;
    else
        local J=O[71](Y,3+X);
        local O,Y,M,x,i=(W-128)*16384,(H-128)*128,(m-128)*2097152,J%128,J%128;
        local W=2097152*(J-i);
        i=x+O+(W+(Y+M));
        return 24,4+X,g,F,z,i,H;
    end;
end,z=function(O,...)
    return(...)();
end,D7=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if H<=108 then
        if H<=106 then
            local i,k=J-128,16384*(X-128);
            local h=i+(128*Y+k);
            return 65,W,3+z,h,X,Y;elseif H<=107 then
            local i,k=O[95](g),1+0;
            return 38,{nil,1-k,W,g+0,k},z,J,X,i;
        else
            return 41,W,z,1+J,X,Y;
        end;elseif H<=109 then
        local i=(F+X*x)%256;
        O[96](m,J,(O[57](i,g,(O[71](M,z+J)))));
        return 84,W,z,J,i,Y;elseif H<=110 then
        return 47>=Y and 141 or 40,W,z,J,X,Y;
    else
        local Y=O[71](g,1+J);
        return Y>=128 and 98 or 14,W,z,J,X,Y;
    end;
end,R7=function(O,J,Y,M,H,W,m,F,X)
    if F<=119 then
        if F<=117 then
            return 211~=X and 10 or 95,H,m,X,M;elseif F<=118 then
            local g=O[71](W,Y+1);
            return g<128 and 27 or 34,H,m,X,g;
        else
            local g,z=3*(m-1),O[71](W,Y);
            return z>=128 and 114 or 108,H,g,z,M;
        end;elseif F<=120 then
        return 121,H[4],m,X,M;elseif F<=121 then
        local W,F=Y-1,1+0;
        return 84,{H,M-F,nil,F,W+0},m,X,M;
    else
        local Y=O[71](m,J+2);
        return Y<128 and 178 or 8,H,m,Y,M;
    end;
end,t7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if F<=8 then
        local x,i,k,h=O[71](X,M+3),16384*(z-128),(J-128)*128,2097152*(g-128);
        local J=x%128+(x-x%128)*2097152+i+(h+k);
        return 53,4+M,J,Y,W;elseif F<=9 then
        local J,F,g=H[1],H[4],H[2];
        local x,i=J+F,F<=0;
        J,F=x>=g,x<=g;
        g=i and J or not i and F;
        H[1]=x;
        if g then
            return 180,M,z,Y,x;
        else
            return 54,M,z,Y,W;
        end;
    else
        local J,H,H=z+1,0,(229*((Y+71)%256)+171)%256;
        O[96](O.Qo,0,(O[57](H,O[71](X,0+J),71)));
        return 88,M,z,-O[71](O.Qo,m),W;
    end;
end,[68]=setfenv,d=function(O,J,Y,M,H,W,m,F,X,g)
    if g<=56 then
        if g<=55 then
            local z=128*(m-128)+X;
            return 160,F,J+2,z,Y,W,H,M;
        else
            local X=O[71](F,m);
            if X>=128 then
                return 26,F,J,m,Y,W,H,X;
            else
                return 51,X,J,m,Y,W,H,M;
            end;
        end;elseif g<=57 then
        local X=O[71](F,m+1);
        return X<128 and 73 or 132,F,J,m,Y,W,X,M;elseif g<=58 then
        local X=O[71](F,m);
        return 128<=X and 88 or 146,F,J,m,Y,X,H,M;
    else
        local Y=O[71](F,m+2);
        return Y<128 and 47 or 3,F,J,m,Y,W,H,M;
    end;
end,s=function(O,J,Y,M,H,W,m,F,X)
    if W<=139 then
        local g=O[71](Y,1+m);
        return 128<=g and 59 or 31,m,g,F;elseif W<=140 then
        local W,g,z,x=O[71](Y,3+m),16384*(F-128),128*(M-128),2097152*(J-128);
        local J=W%128+((W-W%128)*2097152+z+x)+g;
        return 105,m+4,H,J;
    else
        local J=O[71](Y,2+X);
        return J<128 and 138 or 80,m,J,F;
    end;
end,x7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if J<=36 then
        O[80](X,M,(O[57](m,O[92](z,H+M),O.Uo[g])));
        return 39,O.go[g],z;elseif J<=37 then
        local J,M,m=Y+1,(g+248)%256,0;
        O[80](O.Qo,0,(O[57](4177066232,O[92](F,J+0),O.Uo[M])));
        J=O.go[M];
        return 88,O[11](O.Qo,H),z;
    else
        local O,J,Y=W[2],W[5],W[4];
        local M,H=O+J,J<=0;
        J,O=M>=Y,M<=Y;
        Y=H and J or not H and O;
        W[2]=M;
        if Y then
            return 136,g,M;
        else
            return 132,g,z;
        end;
    end;
end,[111]=buffer.writef32,[98]=getfenv,xo=function(O,J,Y,M)
    local H,W,m,F,X,g,z,x=O[49],O[41],O[90],4,J,M,Y;
    while true do
        if F<=3 then
            if F<=1 then
                if F<=0 then
                    H(X,0);
                    F=3;
                else
                    F,x=2,"?";
                end;elseif F<=2 then
                g(z..x..": "..X,0);
                F=3;
            else
                return;
            end;elseif F<=5 then
            if F<=4 then
                F=W(X)=="string"and 5 or 6;
            else
                F=m(X,"%:[^%d%D]-([%d]%d*)[:\13\10][^%l%L]-")and 7 or 0;
            end;elseif F<=6 then
            H(X,1);
            F=3;
        else
            J=g[z];
            if J then
                F,g,z,x=2,H,"LPH:",J;
            else
                F,g,z=1,H,"LPH:";
            end;
        end;
    end;
end,Q7=function(O,J,Y,M,H,W,m,F)
    if M<=63 then
        if M<=61 then
            local X=O[71](H,3);
            local H,g,z,x,i=(J-128)*16384,128*(W-128),2097152*(Y-128),X%128,X%128;
            local k,h=(X-i)*2097152,g+H+(x+z);
            return 24,h+k,4,Y,m;elseif M<=62 then
            return 164,J,W,Y+1,m;
        else
            local H=1+W;
            local X=O[71](m,H);
            return 128>X and 169 or 162,H,X,Y,m;
        end;elseif M<=64 then
        return F<68 and 37 or 177,J,W,Y,m;elseif M<=65 then
        return 88,J,W,O[95](W,O[71](m,J),J+1),m;
    else
        local O,M=m+128*(F-128),2+W;
        return 170,J,W,Y,O;
    end;
end,Vo=function(O,J,Y,M,H,W,m,F)
    if Y<=175 then
        local X=O[71](F,2+H);
        return 128>X and 106 or 31,J,W,F,X,m;elseif Y<=176 then
        local Y=O[71](F,1+J);
        if 128<=Y then
            return 91,J,W,F,M,Y;
        else
            return 66,J,W,Y,M,m;
        end;
    else
        local Y,M,H,X=J+1,(95+W)%256,1600085855,0;
        local J,W,g=O[80],O.Qo,O[92](F,Y+X);
        J(W,X,(O[57](O.Uo[M],g,H)));
        return 167,Y,M,F,H,m;
    end;
end,[55]=Rect.new,to=function(O,J,Y,M,H,W)
    if W<=22 then
        local W=(Y-128)*128+M;
        return 16,2+H,W,M;
    else
        local Y=O[71](J,H);
        return Y<128 and 27 or 1,H,5,Y;
    end;
end,[102]=string.rep,[123]=table.concat,k=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if M<=159 then
        if M<=157 then
            local k=F+(i-128)*128;
            return 125,J,m,x+2,k,g;elseif M<=158 then
            z[Y]=g;
            return 84,J,m,x,i,g;
        else
            local F,z,k=m-128,16384*(x-128),H*128;
            return 22,J,k+(F+z),3,i,g;
        end;elseif M<=160 then
        local H=O[71](J,X);
        if 128>H then
            return 130,H,m,x,i,g;
        else
            return 71,J,m,x,H,g;
        end;elseif M<=161 then
        local M=O[71](J,x+3);
        local O,H,F,X=(g-128)*16384,(W-128)*128,2097152*(Y-128),M%128;
        local Y=(M-M%128)*2097152+(X+(H+F))+O;
        return 102,J,m,x+4,i,Y;
    else
        return 128,J,m,x+1,i,g;
    end;
end,f7=function(O,J,Y,M,H,W,m,F)
    if Y<=39 then
        local X,g,z=m[2],m[1],m[3];
        local x,i=X+g,g<=0;
        g,X=x>=z,x<=z;
        z=i and g or not i and X;
        m[2]=x;
        if z then
            return 36,W,H,F,x;
        else
            return 120,W,H,F,M;
        end;elseif Y<=40 then
        return 53>=J and 157 or 64,W,H,F,M;
    else
        local J,Y,H=O[78](W,3),O[48](W,2),6987;
        if J==2 then
            return 45,J,Y,F,M;
        else
            return 93,J,Y,H,M;
        end;
    end;
end,[115]=bit32.countrz,J=function(O,J,Y,M,H,W,m,F,X,g,z)
    if g<=143 then
        if g<=142 then
            local x=O[71](z,m+1);
            return 128>x and 157 or 123,W,m,J,x,F;
        else
            M[-2]=W;
            M[-1]={};
            O[75](M,Y);
            return 41,O[m](O,M,nil),X,J,H,F;
        end;elseif g<=144 then
        local Y=O[71](z,m);
        return 128<=Y and 57 or 115,W,m,J,H,Y;elseif g<=145 then
        local Y=O[71](z,X);
        return 128>Y and 48 or 49,W,m,Y,H,F;
    else
        return 21,W,1+m,J,H,F;
    end;
end,[119]=function(O,O,O,O,O)
    return function(O)
        local J=O[1];
        local Y=O[2];
        return function()
            local O=0;
            while true do
                if O<=0 then
                    J[6][J[5]](Y[6][Y[5]]);
                    O=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,P={2949,367713321,2701179352,3698626121,3927401600,2539487801,3522044425,3944341715,1211781184},No=function(O,J,Y,M,H,W,m,F,X)
    if F<=28 then
        if F<=27 then
            return 31,M,1+W,X,H;
        else
            local g=128*(X-128)+H;
            return 31,M,2+W,g,H;
        end;elseif F<=29 then
        local g=O[71](M,W);
        return 128>g and 35 or 4,M,W,X,g;elseif F<=30 then
        local F=(M*W+Y)%256;
        local g=(F*M+Y)%256;
        local z=(Y+M*g)%256;
        local x=(Y+M*z)%256;
        local i,k,h,T=O.Uo,g*256,65536*z,16777216*x;
        i[W]=F+h+k+T;
        O.go[W]=x;
        return 17,M,W,X,H;
    else
        local F=O[64](X);
        O[88](F,0,M,W,X);
        local M=W+X;
        Y[J]=F;
        O[94]=M;
        return 8,O:bo(Y,m,197)(O.B,773041902,nil,3568091683),W,X,H;
    end;
end,Bo=function(O,J,Y,M,H,W,m,F,X,g)
    if X<=14 then
        if X<=13 then
            H[m]=g;
            return 18,W,F,H,M;
        else
            local m=O[71](Y,2+F);
            return 128<=m and 25 or 5,W,F,H,m;
        end;elseif X<=15 then
        return 16,W,F+1,H,M;elseif X<=16 then
        local Y=H-96426;
        local m=O[95](Y);
        J[6]=m;
        local O=1+0;
        return 18,{W,O,1-O,nil,Y+0},F,m,M;
    else
        local O,J,Y=W[5],W[4],W[1];
        local m,X=O+J,J<=0;
        O,J=m>=Y,m<=Y;
        Y=X and O or not X and J;
        W[5]=m;
        if Y then
            return 30,W,m,H,M;
        else
            return 20,W,F,H,M;
        end;
    end;
end,i=function(O,J,Y,M,H,W,m,F,X,g,z)
    if m<=17 then
        local x,i,k=H[2],H[5],H[1];
        local h,T=x+i,i<=0;
        i,x=h>=k,h<=k;
        k=T and i or not T and x;
        H[2]=h;
        if k then
            return 99,M,F,Y,g,h;
        else
            return 149,M,F,Y,g,z;
        end;elseif m<=18 then
        local H=O[71](M,3+F);
        local m,x,i,k,h=16384*(g-128),(W-128)*128,2097152*(J-128),H%128,H%128;
        local J=(H-h)*2097152;
        h=m+(i+x+J)+k;
        return 96,M,4+F,Y,h,z;
    else
        local J=O[71](M,X+2);
        if 128<=J then
            return 127,M,F,J,g,z;
        else
            return 14,J,F,Y,g,z;
        end;
    end;
end,[56]=Color3.new,Ao=function(O,J,Y,M,H)
    local W,m,F,X,g,z,x,i,k,h,T,C,S=O:B7();
    local Q,j,I,f,s,l,Z,e,A,_,K,N,d,n,R,u=m,F,Y,J,M,H,X,g,z,x,i,k,h,T,C,S;
    while W do
        if Q<=89 then
            if Q<=44 then
                if Q<=21 then
                    if Q<=10 then
                        if Q<=4 then
                            m=Q<=1;
                            H,z,k,i,X,g,h,J,T,M,S,x=O:m7(Q,A,Z,I,K,m,l,f,e,_,d,n,s,j,N);
                            Q,j,I,f,s,l,Z,A,_,K,N,d=H,z,k,i,X,g,h,J,T,M,S,x;elseif Q<=7 then
                            Q,j,f,s,A=O:u7(j,f,Q,_,s,l,A);
                        else
                            Q,I,f,s,n=O:t7(l,s,I,j,n,Z,Q,e,A,f);
                        end;elseif Q<=15 then
                        Q,I,f,s,A=O:T7(A,s,f,I,Q,e,Z);elseif Q<=18 then
                        Q,I,f,s=O:N7(e,l,Q,I,f,s,Z);
                    else
                        Q,s,Z=O:W7(Q,A,u,l,s,e,_,f,n,K,N,Z,I,d);
                    end;elseif Q<=32 then
                    if Q<=26 then
                        Q,j,s,e=O:M7(j,Q,Z,R,I,e,f,K,A,s);
                    else
                        Q,j,I,f,s,N=O:i7(Q,d,N,j,I,f,l,s,Z);
                    end;elseif Q<=38 then
                    if Q<=35 then
                        Q,I,f,n=O:e7(K,f,I,Q,A,e,n);
                    else
                        Q,s,e=O:x7(Q,f,n,I,j,N,l,K,s,e);
                    end;elseif Q<=41 then
                    Q,A,_,N,n=O:f7(Z,Q,n,_,A,j,N);
                else
                    Q,j,I,f,s=O:U7(l,f,I,j,Q,s,e);
                end;elseif Q<=66 then
                if Q<=55 then
                    if Q<=49 then
                        Q,j,I,f,s,l,N=O:g7(N,I,Q,j,f,e,Z,l,K,s);elseif Q<=52 then
                        Q,I,f=O:A7(K,I,A,f,e,Q);
                    else
                        Q,j,s,l,A,_,K,N,d=O:S7(f,K,N,j,I,_,l,e,s,Z,Q,A,d);
                    end;elseif Q<=60 then
                    Q,f,l,Z=O:d7(e,f,I,j,Z,l,Q,s);
                else
                    Q,I,f,s,l=O:Q7(I,s,Q,K,f,l,Z);
                end;elseif Q<=77 then
                if Q<=71 then
                    Q,j,l,Z,N=O:b7(N,A,l,f,d,Q,Z,e,j,I);elseif Q<=74 then
                    Q,s,l=O:E7(Z,Q,f,A,l,I,s,e);
                else
                    Q,j,I,l,Z=O:o7(f,Q,l,I,j,s,e,Z);
                end;elseif Q<=83 then
                if Q<=80 then
                    Q,j,I,f,s,l,A,_,K,N,d,n=O:a7(s,N,K,j,A,Q,e,f,_,d,n,I,Z,l);
                else
                    Q,I,f,s,Z=O:C7(I,f,Z,Q,s,l,e);
                end;elseif Q<=86 then
                Q,I,f,s=O:v7(f,A,s,l,I,j,Q);
            else
                local J,Y,M,H,W=O:G7(Z,K,f,Q,u,j);
                if J==1 then
                    Q,f,Z,u=Y,M,H,W;elseif J==2 then
                    return s;
                end;
            end;elseif Q<=134 then
            if Q<=111 then
                if Q<=100 then
                    if Q<=94 then
                        Q,I,f,l,A=O:h7(N,e,Q,A,l,_,Z,I,f);elseif Q<=97 then
                        Q,s=O:r7(s,I,f,Q,K,l,e);
                    else
                        Q,f,Z,e,A=O:Z7(A,_,f,e,N,K,Q,Z,l);
                    end;elseif Q<=105 then
                    if Q<=102 then
                        Q,l=O:F7(Z,l,j,Q);
                    else
                        Q,I,f,l,Z=O:Y7(Q,s,A,f,Z,I,l,e);
                    end;
                else
                    Q,j,I,f,s,Z=O:D7(f,Z,e,Q,j,K,_,s,l,I,A);
                end;elseif Q<=122 then
                if Q<=116 then
                    if Q<=113 then
                        Q,f,s=O:X7(n,f,e,A,Z,l,Q,N,_,s,I,K,d);
                    else
                        Q,I,f,s,l,_=O:I7(l,Q,s,e,A,_,K,I,f);
                    end;
                else
                    Q,j,e,A,d=O:R7(I,f,d,j,K,e,Q,A);
                end;elseif Q<=128 then
                Q,j,I,l,Z,e,A=O:K7(f,Z,I,Q,l,A,j,K,e);elseif Q<=131 then
                Q,j,s,Z,A,_,K,N,d,n,R=O:l7(Z,A,Q,d,R,_,N,f,s,j,n,e,l,I,K);
            else
                Q,j,f=O:O7(s,Z,f,Q,j);
            end;elseif Q<=157 then
            if Q<=145 then
                if Q<=139 then
                    Q,I,f,s,Z,e=O:n7(e,Q,s,I,A,f,Z,l);elseif Q<=142 then
                    Q,I,f=O:s7(A,I,Q,e,f,Z);
                else
                    Q,Z,e,A=O:J7(s,j,A,I,e,Q,Z);
                end;elseif Q<=151 then
                Q,j,I,f,s,N=O:w7(_,j,s,Q,N,Z,d,l,f,I,K);elseif Q<=154 then
                Q,I,f,s,l,A,_,K,N,d=O:q7(e,l,I,K,f,Z,N,s,Q,A,d,_);
            else
                Q,f,s,Z,e,A,_,K,N,d,n=O:k7(Z,N,e,d,K,f,n,A,Q,_,s,l);
            end;elseif Q<=168 then
            if Q<=162 then
                Q,f,s,N=O:j7(s,f,K,l,n,Q,I,d,N);elseif Q<=165 then
                Q,Z,e,A=O:L7(e,Z,K,A,f,Q,j);
            else
                Q,I,f,s=O:y7(j,Z,f,Q,s,l,I);
            end;elseif Q<=174 then
            Q,j,I,f,s,l,Z=O:Ho(l,I,f,j,Q,K,s,e,Z);elseif Q<=177 then
            Q,f,s,l,Z,e=O:Vo(f,Q,Z,I,s,e,l);
        else
            Q,j,I,f,s,Z=O:Po(e,n,f,N,j,Q,A,l,s,Z,K,I);
        end;
    end;
end,[20]=coroutine.wrap,G7=function(O,J,Y,M,H,W,m)
    if H<=87 then
        local F,X,g=m[4],m[1],m[2];
        local z,x=F+X,X<=0;
        X,F=z>=g,z<=g;
        g=x and X or not x and F;
        m[4]=z;
        if g then
            return 1,20,M,J,z;
        else
            return 1,125,M,J,W;
        end;elseif H<=88 then
        return 2;
    else
        local H,m=O[71](Y,M),M+1;
        if H<=18 then
            return 1,128,m,J,W;
        else
            return 1,21,H,m,W;
        end;
    end;
end,[88]=buffer.copy,U=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h)
    if Y<=36 then
        if Y<=35 then
            local T=O[71](W,3+i);
            local C,S,Q,j=(J-128)*16384,128*(z-128),(M-128)*2097152,T%128;
            local M=(T-T%128)*2097152+(Q+(C+j+S));
            return 30,H,h,i+4,m,X,M;
        else
            local M=O[71](W,i);
            return 128<=M and 139 or 79,H,h,i,M,X,J;
        end;elseif Y<=37 then
        return 117,h+(H-128)*128,2+i,i,m,X,J;elseif Y<=38 then
        g[k]=m;
        return 1,H,h,i,m,X,J;
    else
        local O,Y=X-128,(x-128)*16384;
        local M=F*128+(Y+O);
        return 21,H,h,3+i,m,M,J;
    end;
end,[65]=function(O,O,O,O,O)
    return function(O,O,O,J)
        local J=O[1];
        local Y=O[2];
        local M=O[3];
        return function()
            local O=1;
            while true do
                if O<=0 then
                    return;
                else
                    J[6][J[5]]=true;
                    Y[6][Y[5]]=Y[6][Y[5]]-Y[6][Y[5]]%2+1;
                    M[6][M[5]]=(803623*M[6][M[5]]+124849303)%268435456;
                    M[6][M[5]],O=(649127*M[6][M[5]]+101105845)%268435456,0;
                end;
            end;
        end;
    end;
end,[44]=function(O,O,O)
    return function(O,O,J)
        local J=O[1];
        local Y=O[2];
        return function()
            local O=0;
            while true do
                if O<=0 then
                    J[6][J[5]](Y[6][Y[5]]);
                    O=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,E=function(O,J,Y,M,H,W,m,F)
    if H<=65 then
        local H=O[71](Y,W+2);
        return 128>H and 39 or 62,W,J,H;
    else
        local O=J-128;
        local J=(M-128)*16384+F*128+O;
        return 128,3+W,J,m;
    end;
end,[95]=table.create,[30]=table.insert,q=function(O,J,Y,M,H,W,m,F)
    if m<=153 then
        if m<=152 then
            return 103,M[4],H,J,F;
        else
            local X=O[71](W,F+3);
            local g,z,x,i=16384*(H-128),(J-128)*128,2097152*(Y-128),X%128;
            return 117,M,g+2097152*(X-X%128)+(x+z+i),F+4,F;
        end;elseif m<=154 then
        local Y=O[71](W,1);
        return 128>Y and 24 or 11,M,H,J,Y;elseif m<=155 then
        return 147,M,H,J,F+1;
    else
        return 125,M,H,J,1+F;
    end;
end,fo=function(O,J)
    local Y={[2]=J};
    local J,M=O:p7(Y);
    if J==1 then
        return M;
    end;
end,[75]=setmetatable,j=function(O)
    return true,14,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,B={},[114]=typeof,l7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h,T)
    if M<=129 then
        local C,S,Q,j=O[108],(g+27)%256,O[64](X),X-X%4;
        local X,I=j-1,4+0;
        local f=0-I;
        return 87,{I,X+0,z,f,nil},g,S,27,C,229,171,Q,454761243,j;elseif M<=130 then
        local M=(m+Y*g)%256;
        O[96](T,F,(O[57](M,k,(O[71](i,h+F)))));
        return 148,z,M,J,Y,m,T,F,H,x,W;
    else
        return J>13 and 92 or 140,z,g,J,Y,m,T,F,H,x,W;
    end;
end,eo=function(O,J,Y,M)
    local H=O[12];
    H();
    for O,W in J,Y,M do
        H(true,O,W);
    end;
end,[116]=pcall,S7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k)
    if x<=53 then
        local h,T,C=(130+g)%256,O[64](J),J-J%4;
        local S,Q=C-1,4+0;
        return 39,{Q,0-Q,S+0,H,nil},h,130,229,171,T,2189591170,C;elseif x<=54 then
        return 70,H[3],g,F,i,m,Y,M,k;
    else
        local x,h,T=O[80],O.Qo,O[92](F,J+X);
        x(h,X,(O[57](g,O.Uo[z],T)));
        T,h=O.go[z],O.Qo;
        local J,X=O[11](h,W),O[11](h,4);
        return 88,H,O[82](J,X),F,i,m,Y,M,k;
    end;
end,[99]=string.char,B7=function(O)
    return true,127,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,r7=function(O,J,Y,M,H,W,m,F)
    if H<=95 then
        local X=m[J];
        if X then
            return 88,X;
        else
            return 18,J;
        end;elseif H<=96 then
        local H=O[126](F,Y,M);
        m[J]=H;
        return 88,H;
    else
        local J=O[71](W,2);
        return 128<=J and 61 or 83,J;
    end;
end,T7=function(O,J,Y,M,H,W,m,F)
    if W<=12 then
        if W<=11 then
            local X=O[71](m,H+2);
            return 128<=X and 142 or 0,H,M,Y,X;
        else
            return 96,H+1,M,Y,J;
        end;elseif W<=13 then
        local X=O[71](m,H+3);
        local O,m,g,z=16384*(M-128),128*(F-128),(J-128)*2097152,X%128;
        local x=g+(2097152*(X-X%128)+O)+(z+m);
        return 96,H+4,x,Y,J;elseif W<=14 then
        local O=F+128*(Y-128);
        return 58,H,2+M,O,J;
    else
        return 24,M+128*(H-128),2,Y,J;
    end;
end,Qo=buffer.create(16),Y7=function(O,J,Y,M,H,W,m,F,X)
    if J<=103 then
        local g,z=W-128,(X-128)*16384;
        local x=M*128+g+z;
        return 163,m,H+3,F,x;elseif J<=104 then
        local J=H-128;
        local g=(W-128)*16384+(J+128*M);
        return 96,m+3,g,F,W;
    else
        local J=O[71](X,Y+3);
        local O,X,g,z=(F-128)*16384,(W-128)*128,2097152*(M-128),J%128;
        local M,F=g+(J-J%128)*2097152+(O+z)+X,Y+4;
        return 6,m,H,M,W;
    end;
end,S=function(O,J,Y,M,H,W,m)
    if m<=51 then
        if m<=50 then
            local F=O[71](Y,M+1);
            return F<128 and 9 or 100,M,F,W,J;
        else
            return 101,1+M,H,W,J;
        end;elseif m<=52 then
        local F=O[71](Y,M);
        return 128<=F and 4 or 92,M,H,F,J;elseif m<=53 then
        local m=O[71](Y,2+M);
        return m<128 and 64 or 10,M,H,W,m;
    else
        return 30,M+1,H,W,J;
    end;
end,[109]=coroutine.status,y7=function(O,J,Y,M,H,W,m,F)
    if H<=166 then
        local X=(M-128)*128+m;
        return 3,F+2,X,W;elseif H<=167 then
        local H,X=O.go[W],4;
        local g,z,x=O[80],O.Qo,O[92](m,X+M);
        g(z,X,(O[57](O.Uo[H],x,Y)));
        X=O.go[H];
        return 88,F,M,(O[110](O.Qo,F));
    else
        local O,Y,H=J[3],J[5],J[4];
        local m,X=O+Y,Y<=0;
        O,Y=m>=H,m<=H;
        H=X and O or not X and Y;
        J[3]=m;
        if H then
            return 107,F,M,m;
        else
            return 29,F,M,W;
        end;
    end;
end,U7=function(O,J,Y,M,H,W,m,F)
    if W<=42 then
        local X=Y+1;
        local g=O[71](F,X);
        return 128<=g and 72 or 28,H,X,g,m;elseif W<=43 then
        local W,F,X=Y+1,(2+m)%256,0;
        O[80](O.Qo,0,(O[57](O[92](J,0+W),33686018,O.Uo[F])));
        W=O.go[F];
        return 88,H,M,Y,(O[92](O.Qo,M));
    else
        return 56,H[1],M,Y,m;
    end;
end,g7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if M<=46 then
        if M<=45 then
            local x=O[71](g,W);
            return 128>x and 158 or 118,H,Y,W,z,X,x;
        else
            local x,i=H[1],O[71](g,F);
            return i<128 and 134 or 51,x,i,W,z,X,J;
        end;elseif M<=47 then
        local x;
        z[X],x=O[92](g,F),F+4;
        return 101,H,Y,x,z,X,J;elseif M<=48 then
        local M=O[71](m,Y+1);
        return 128>M and 166 or 174,H,Y,W,z,M,J;
    else
        local M,g,x=O[80],O.Qo,O[92](m,X+Y);
        M(g,X,(O[57](W,O.Uo[z],x)));
        x,g=O.go[z],O.Qo;
        local M,m=O[92](g,F),O[92](g,4);
        if 0==m then
            return 88,H,Y,W,M,X,J;
        else
            return 155,H,M,m,z,X,J;
        end;
    end;
end,y=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if i<=5 then
        if i<=4 then
            local k=Y-128+(16384*(M-128)+128*m);
            return 24,X,x,F,J+3,g,k;
        else
            local m=(M+F*Y)%256;
            O[96](z,g,(O[57](J,O[71](W,H+g),m)));
            return 2,X,x,m,J,g,Y;
        end;elseif i<=6 then
        local H=X[3];
        x[7]=O:fo(x);
        local W,m,i=O:Mo(x,z);
        local k=O[71](z,i);
        return 128>k and 3 or 30,H,W,m,i,k,Y;
    else
        local O,H=g-128,16384*(Y-128);
        local W=128*M+(H+O);
        return 19,X,x,F,J+3,W,Y;
    end;
end,w7=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if H<=148 then
        if H<=146 then
            local i=(g-128)*128+X;
            return 53,Y,2+z,i,M,W;elseif H<=147 then
            local i,k=Y[4],J(F);
            X[M]=k;
            return 88,i,z,g,k,W;
        else
            local J,F,i=Y[2],Y[3],Y[1];
            local k,h=J+F,F<=0;
            J,F=k>=i,k<=i;
            i=h and J or not h and F;
            Y[2]=k;
            if i then
                return 130,Y,z,g,M,k;
            else
                return 172,Y,z,g,M,W;
            end;
        end;elseif H<=149 then
        local J=Y[1];
        M[-2]=z;
        return 88,J,z,g,M,W;elseif H<=150 then
        local J=m+128*(g-128);
        return 129,Y,2+z,J,M,W;
    else
        local J;
        M[X],J=O[92](x,m),m+4;
        return 101,Y,z,J,M,W;
    end;
end,l=function(O,J,Y,M,H,W,m,F,X)
    if J<=129 then
        local g=O[71](H,3+W);
        local z,x,i,k=16384*(X-128),(m-128)*128,(Y-128)*2097152,g%128;
        return 101,(g-g%128)*2097152+i+(z+k+x),F,W+4,M;elseif J<=130 then
        return 143,H,1+F,W,M;
    else
        local J=O[71](H,1+W);
        return 128>J and 8 or 75,H,F,W,J;
    end;
end,k7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if g<=155 then
        return 2147483648>m and 73 or 160,m,x,J,M,X,z,W,Y,H,F;elseif g<=156 then
        x[0]=i;
        x[-1]=J;
        return 101,m,x,J,M,X,z,W,Y,H,F;
    else
        local J,Y,M=1+m,229,171;
        local H,W=0,(Y*((142+x)%256)+M)%256;
        return 113,J,142,Y,M,H,W,O[96],O.Qo,O[71](i,H+J),O[57];
    end;
end,W=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if i<=11 then
        if i<=10 then
            local k=O[71](J,3+g);
            local h,T,C,S,Q=(z-128)*16384,(F-128)*128,2097152*(M-128),k%128,k%128;
            local M=2097152*(k-Q);
            k=C+T+(M+h+S);
            return 56,X,J,m,Y,g+4,x,k;
        else
            local M=O[71](J,2);
            return M>=128 and 15 or 159,X,J,m,Y,g,M,z;
        end;elseif i<=12 then
        return 58,X[4],J,m,Y,g,x,z;elseif i<=13 then
        local M=O[71](J,0);
        return M>=128 and 154 or 91,X,J,nil,M,g,x,z;
    else
        local O,M=W-128,16384*(H-128);
        return 143,X,128*J+O+M,m+3,Y,g,x,z;
    end;
end,z7=function(O,J,Y,M,H,W)
    if J<=29 then
        if J<=28 then
            return 1,25,H,Y,(O[71](M,1+H));
        else
            return 2;
        end;elseif J<=30 then
        local J=O[71](M,H+1);
        return 1,J>=128 and 20 or 0,H,J,W;
    else
        local O=W+(Y-128)*128;
        return 1,24,2+H,O,W;
    end;
end,G=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if Y<=87 then
        if Y<=86 then
            local k=M-13732;
            local h,T,C=O[95](k),O[95](k),1+0;
            return 1,{1-C,nil,C,J,k+0},h,F,T,W,g,X,m;
        else
            local k=O[71](H,F);
            return 128>k and 148 or 131,J,M,F,z,W,g,X,k;
        end;elseif Y<=88 then
        local k=O[71](H,1+F);
        return 128>k and 6 or 65,J,M,F,z,W,g,k,m;elseif Y<=89 then
        local Y,k=X-128,16384*(i-128);
        local i=Y+128*x+k;
        return 147,J,M,F+3,z,W,g,i,m;
    else
        local Y,g=O[92](H,F),F+4;
        local F,x,i,k=O[92](H,g),g+4,W-W%1,1+0;
        g=i-k;
        return 84,{J,Y+0,g,nil,k},M,Y,z,F,x,X,m;
    end;
end,x=function(O,J,Y,M,H,W,m,F,X,g,z)
    if Y<=26 then
        if Y<=25 then
            local x=M+128*(g-128);
            return 147,X,m,2+H,J,F,x,W;
        else
            local M=O[71](X,1+H);
            if M<128 then
                return 16,M,m,H,J,F,g,W;
            else
                return 69,X,m,H,J,F,g,M;
            end;
        end;elseif Y<=27 then
        local M=O[71](X,2+H);
        return M<128 and 66 or 67,X,m,H,J,M,g,W;elseif Y<=28 then
        local Y=z+128*(J-128);
        return 85,X,m+2,H,Y,F,g,W;
    else
        local J=O[71](X,1+m);
        return J>=128 and 95 or 55,X,m,H,J,F,g,W;
    end;
end,[63]=buffer.writei16,c=function(O,...)
    (...)[...]=nil;
end,[6]=string.format,T=function(O,J,Y,M,H,W,m,F,X)
    if M<=2 then
        local g=O[71](H,Y);
        return 128<=g and 29 or 110,g,X,F;elseif M<=3 then
        local Y,M,g,z=O[71](H,3+J),16384*(X-128),(m-128)*128,2097152*(W-128);
        local W=Y%128+(M+(2097152*(Y-Y%128)+g))+z;
        return 38,J+4,W,F;
    else
        local Y=O[71](H,J+1);
        return 128<=Y and 63 or 135,J,X,Y;
    end;
end,[67]=coroutine.create,p7=function(O,J)
    local Y,M,H,W=0,J[2];
    while true do
        if Y<=1 then
            if Y<=0 then
                Y,H,M=J[2][4]and 1 or 3,J[1],J[2];
            else
                return 1,(O[45](J[2]));
            end;elseif Y<=2 then
            J[1]=J[2][6];
            local m={__index=function(F,X)
                local g,z=O:So(J,F,X);
                if g==1 then
                    return z;
                end;
            end};
            J[2][7]=m;
            Y,H,M,W=4,J[1],J[2],m;elseif Y<=3 then
            local O=J[2][7];
            if O then
                Y,H,M,W=4,J[1],J[2],O;
            else
                Y,H,M=2,J[1],J[2];
            end;
        else
            return 1,W;
        end;
    end;
    J[2]=M;
    J[1]=H;
    return 0;
end,[33]=coroutine.running,Eo=function(O,...)
    local J,Y,M,H,W,m,F,X,g,z,x,i=O:co();
    local k,h,T,C,S,Q,j,I,f,s,l,Z=Y,M,O[101](...),H,W,m,F,X,g,z,x,i;
    while J do
        if k<=17 then
            if k<=8 then
                if k<=3 then
                    k,Q,j,I,s=O:_o(j,I,C,l,Q,k,f,s);
                else
                    F,Y,i,X,m,x=O:zo(l,f,s,C,I,j,Q,k);
                    if F==1 then
                        k,Q,j,f,l=Y,i,X,m,x;elseif F==2 then
                        return C;
                    end;
                end;elseif k<=12 then
                k,h,Q,j,I,s=O:po(f,h,j,s,Q,I,k,C);
            else
                k,h,Q,I,l=O:Bo(S,C,l,I,h,f,Q,k,s);
            end;elseif k<=26 then
            if k<=21 then
                z=O[101](O:uo(Q,Z,h,C,S,k,k<=19,f,j,O:mo(T)));
                local J,Y,M,H,W,m,F,X=O:mo(z);
                k,h,C,S,Q,j,f,Z=J,Y,M,H,W,m,F,X;elseif k<=23 then
                k,Q,I,f=O:to(C,I,f,Q,k);
            else
                k,Q,f,s=O:To(s,f,k,C,Z,l,Q);
            end;elseif k<=31 then
            k,C,Q,f,s=O:No(I,S,C,s,Q,j,k,f);
        else
            k,Q,I,f,s=O:Wo(Q,f,Z,l,s,k,C,I);
        end;
    end;
end,I=function(O,O,J,Y,M,H,W,m,F,X,g)
    if O<=119 then
        local z=(J-128)*128+H;
        return 105,2+Y,m,z,W;elseif O<=120 then
        local O,H=W-128,16384*(X-128);
        local X=128*F+(H+O);
        return 30,3+Y,m,J,X;
    else
        local O,H,F=m-128,(g-128)*16384,M*128;
        local M=H+O+F;
        return 102,3+Y,M,J,W;
    end;
end,X7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k)
    if F<=112 then
        local F=O[71](m,3+Y);
        local h,T,C,S=16384*(z-128),128*(W-128),(M-128)*2097152,F%128;
        local Q=(F-F%128)*2097152+(C+(T+h))+S;
        return 58,Y+4,Q;
    else
        i(X,H,(J(g,k,z)));
        local J=1;
        O[96](O.Qo,J,(O[57](z,(M+W*g)%256,(O[71](m,Y+J)))));
        return 88,Y,(O[122](O.Qo,x));
    end;
end,[57]=bit32.bxor,[101]=table.pack,[19]=ipairs,[53]=string.unpack,Wo=function(O,J,Y,M,H,W,m,F,X)
    if m<=33 then
        if m<=32 then
            local g,z=W-128,16384*(H-128);
            local H=128*M+(g+z);
            return 13,3+J,X,Y,H;
        else
            local M=O[71](F,J);
            return M<128 and 15 or 36,J,M,Y,W;
        end;elseif m<=34 then
        local M=O[71](F,3+J);
        local H,g,z,x=(X-128)*16384,(Y-128)*128,2097152*(W-128),M%128;
        local i=(M-M%128)*2097152+x+g+(H+z);
        return 16,J+4,i,Y,W;elseif m<=35 then
        return 13,1+J,X,Y,W;
    else
        local Y=O[71](F,J+1);
        return 128>Y and 22 or 10,J,X,Y,W;
    end;
end,[11]=buffer.readf32,i7=function(O,J,Y,M,H,W,m,F,X,g)
    if J<=29 then
        if J<=27 then
            local z=(M-128)*128+Y;
            return 69,H,W,m+2,X,z;elseif J<=28 then
            return 53,H,W+1,m,X,M;
        else
            return 88,H[2],W,m,m,M;
        end;elseif J<=30 then
        return 3,H,W+1,m,X,M;elseif J<=31 then
        local J=O[71](F,3+W);
        local O,Y,F,z=16384*(m-128),128*(X-128),(g-128)*2097152,J%128;
        local g=Y+(O+(F+((J-J%128)*2097152+z)));
        return 65,H,4+W,g,X,M;
    else
        return 58,H,W,1+m,X,M;
    end;
end,[82]=Vector2.new,[113]=string.find,M7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if Y<=23 then
        if Y<=22 then
            local x=O[71](X,1+F);
            return x<128 and 57 or 165,J,z,x;
        else
            local X,x,x=1+F,0,((236+z)%256*229+171)%256;
            O[96](O.Qo,0,(O[57](236,x,(O[71](m,0+X)))));
            return 88,J,218~=O[71](O.Qo,M),m;
        end;elseif Y<=24 then
        local M,X=O[95](W),1+0;
        local O=1-X;
        return 101,{J,nil,W+0,X,O},M,m;elseif Y<=25 then
        return 199<g and 117 or 52,J,z,m;
    else
        local O,Y=F-1,1+0;
        local M=H-Y;
        return 133,{Y,O+0,M,J,nil},z,m;
    end;
end,[62]=function(O,J,J,J,J)
    return function(J,J)
        local Y=J[1];
        local M=J[2];
        local H=J[3];
        return function()
            local J,W,m,F,X,g,z,x,i,k,h,T,C,S,Q=0;
            while true do
                local j,I;
                if J<=5 then
                    if J<=2 then
                        if J<=0 then
                            local f,s=Y[6][Y[5]],M[6][M[5]];
                            local Y,M,l,Z=O[54](f)-s;
                            M,j,I,l,Z=H[6][H[5]],0,0,O[64](Y),Y-Y%4;
                            local H,e=Z-1,4+0;
                            local A,_=0-e;
                            _,J={A,W,nil,H+0,e},10;
                            W,X,g,z,x,i,k,h,T=_,0,0,f,s,Y,M,l,Z;elseif J<=1 then
                            local Y=O[78](g,255);
                            local M=O[78](F+k[Y],255);
                            k[Y],k[M]=k[M],k[Y];
                            local H;
                            g,J,F,H=O[85](k[O[78](k[Y]+k[M],255)],8),2,M,O[78](Y+1,255);
                            S=H;
                        else
                            local Y=O[78](F+k[S],255);
                            k[S],k[Y]=k[Y],k[S];
                            local M;
                            F,J,M=O[85](k[O[78](k[S]+k[Y],255)],16),5,O[78](S+1,255);
                            S,Q=M,Y+k[M];
                        end;elseif J<=3 then
                        local Y,M=0,O[78](X+1,255);
                        local H=O[78](g+k[M],255);
                        k[M],k[H]=k[H],k[M];
                        J,m,F,X,g=1,Y,H,O[85](k[O[78](k[M]+k[H],255)],0),M+1;elseif J<=4 then
                        return h;
                    else
                        local Y=O[78](Q,255);
                        k[S],k[Y]=k[Y],k[S];
                        local M=O[60](m,X,g,F,(O[85](k[O[78](k[S]+k[Y],255)],24)));
                        O[80](h,C,(O[57](O[92](z,x+C),M)));
                        J,m,F,X,g=10,S,Y,S,Y;
                    end;elseif J<=8 then
                    if J<=6 then
                        j=O[78](X+1,255);
                        I=O[78](g+k[j],255);
                        k[j],k[I]=k[I],k[j];
                        local Y=k[O[78](k[j]+k[I],255)];
                        O[96](h,m,(O[57](O[71](z,x+m),Y)));
                        J,X,g=9,j,I;elseif J<=7 then
                        local O=W[5];
                        J,W=4,O;
                    else
                        local O,Y=i-1,1+0;
                        local M={T-Y,Y,nil,O+0,W};
                        J,W=9,M;
                    end;elseif J<=9 then
                    local O,Y,M=W[1],W[2],W[4];
                    local H,F=O+Y,Y<=0;
                    Y,O=H>=M,H<=M;
                    M=F and Y or not F and O;
                    W[1]=H;
                    if M then
                        J,m=6,H;
                    else
                        J=7;
                    end;elseif J<=10 then
                    local O,Y,M=W[1],W[5],W[4];
                    local H,m=O+Y,Y<=0;
                    O,Y=H>=M,H<=M;
                    M=m and O or not m and Y;
                    W[1]=H;
                    if M then
                        J,C=3,H;
                    else
                        J=11;
                    end;
                else
                    local O=W[2];
                    J,W=8,O;
                end;
            end;
        end;
    end;
end,[108]=buffer.tostring,Uo={},F7=function(O,O,J,Y,M)
    if M<=101 then
        local M,H,W=Y[5],Y[4],Y[3];
        local m,F=M+H,H<=0;
        M,H=m>=W,m<=W;
        W=F and M or not F and H;
        Y[5]=m;
        if W then
            return 89,m;
        else
            return 149,J;
        end;
    else
        return O<=22 and 131 or 110,J;
    end;
end,p=function(O,O,J)
    return O(nil,nil,2752824603,4156946140,J,nil);
end,[32]=function(O,J,J,Y,M,H,W,m,m,F,X,g,g,g,z,x,i)
    local k,h,T,C,S,Q,j,I,f,s,l,Z,e,A,_,K,N,d,n=O[95],O[48],O[78],O[57],O[85],O[101],O[46],O[47],O[71],O[80],O[92],O[96],O[60],O[26],O[52],O[20],O.eo,O.io,O[107];
    return function(R,u,q,q,U,U)
        local U,a,P,c,o,D,B,r,w,L,t,E,b,G,V,v,y,p,OK=k,h,T,C,S,Q,j,I,f,s,l,Z,e,A,_,K,N,d,n;
        return function(...)
            local k,h,T,C,S,Q,j,I,f,s,l,Z,e,A,_,K;
            local N=U(F);
            local F,d,n,JK;
            if i==16 then
                F,d,n,JK=W,q,i,u;
                while true do
                    local YK=m[F];
                    if YK<44 then
                        if YK>=22 then
                            if YK<33 then
                                if YK>=27 then
                                    if YK>=30 then
                                        if YK>=31 then
                                            if YK~=32 then
                                                N[M[F]](J[F],X[F]);
                                            else
                                                Q,Z=(c(M[F],(P(c(d,(P(a(d,29),7))),536870911)))),Y[F]+1;
                                                for MK=1,H[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                    M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                m[F]=61;
                                            end;
                                        else
                                            F=if N[H[F]]then M[F]else Y[F];
                                        end;
                                    else
                                        if YK<28 then
                                            N[Y[F]]=N[M[F]]-N[H[F]];
                                        else
                                            if YK~=29 then
                                                Z,Q,I=Y[F],H[F],M[F];
                                                k,f,h=Z+I-1,Z+Q,D(N[Z](B(N,Z+1,Z+Q)));
                                                r(h,1,I,Z,N);
                                            else
                                                N[Y[F]][M[F]]=N[H[F]];
                                            end;
                                        end;
                                    end;
                                else
                                    if YK>=24 then
                                        if YK>=25 then
                                            if YK~=26 then
                                                N[Y[F]]=N[H[F]]<=M[F];
                                            else
                                                N[H[F]]=Y[F];
                                            end;
                                        else
                                            N[H[F]]=c(N[Y[F]],N[M[F]]);
                                        end;elseif YK~=23 then
                                        N[H[F]]=N[Y[F]]>=N[M[F]];
                                    else
                                        N[M[F]]=N[Y[F]]-J[F];
                                    end;
                                end;
                            else
                                if YK<38 then
                                    if YK>=35 then
                                        if YK<36 then
                                            F=if M[F]<N[H[F]]then F else Y[F];
                                        else
                                            if YK==37 then
                                                local MK,HK,WK=M[F],N[Y[F]];
                                                repeat
                                                    local mK=HK%4294967296;
                                                    if mK~=mK then
                                                        WK=0;
                                                        break;
                                                    end;
                                                    WK=mK-mK%1;
                                                until true;
                                                N[MK]=WK;
                                            else
                                                N[H[F]]=N[M[F]];
                                            end;
                                        end;
                                    else
                                        if YK==34 then
                                            Z=R[H[F]];
                                            N[Y[F]]=Z[6][Z[5]];
                                        else
                                            F=N[H[F]];
                                        end;
                                    end;
                                else
                                    if YK>=41 then
                                        if YK<42 then
                                            N[Y[F]]=N[M[F]]~=H[F];
                                        else
                                            if YK~=43 then
                                                d=N[M[F]];
                                            else
                                                F=if N[M[F]]then Y[F]else H[F];
                                            end;
                                        end;
                                    else
                                        if YK>=39 then
                                            if YK==40 then
                                                N[Y[F]]=N[H[F]]<=N[M[F]];
                                            else
                                                N[H[F]]=P(N[M[F]],N[Y[F]]);
                                            end;
                                        else
                                            return N[H[F]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if YK>=11 then
                                if YK<16 then
                                    if YK>=13 then
                                        if YK>=14 then
                                            if YK~=15 then
                                                S,Z={[8]=C,[6]=s,[5]=e,[7]=_,[9]=S},M[F];
                                                _,e=N[Z+2]+0,N[Z+1]+0;
                                                C=N[Z]-_;
                                                F=Y[F];
                                            else
                                                Z,Q,I,k=Y[F],M[F],H[F],c(d,P(a(d,14),262143),(P(a(d,28),15)));
                                                f=I<2097152 and 7 or 14;
                                                h,A=a(I,f),P(I,o(1,f)-1);
                                                Y[F]=c(Z,17,(P(k,127)));
                                                m[F]=c(h,46,(P(a(k,21),127)));
                                                H[F]=c(A,59,(P(a(k,14),127)));
                                                M[F]=c(Q,122,(P(a(k,7),127)));
                                                F=F-1;
                                            end;
                                        else
                                            N[H[F]]=N[Y[F]]+M[F];
                                        end;
                                    else
                                        local MK=F;
                                        if YK==12 then
                                            N[H[MK]]=N[Y[MK]]-M[MK];
                                        else
                                            n=Y[MK];
                                            F=M[MK]+1;
                                            break;
                                        end;
                                        F=MK;
                                    end;
                                else
                                    if YK<19 then
                                        if YK>=17 then
                                            if YK==18 then
                                                local MK,HK,WK=M[F],Y[F],z[6];
                                                local mK=c(WK[MK],193813133);
                                                WK[MK]=mK;
                                                MK,WK=z[5],mK+1;
                                                mK=w(MK,WK);
                                                local FK,XK;
                                                if mK<128 then
                                                    FK,XK=mK,WK+1;
                                                else
                                                    local gK=w(MK,WK+1);
                                                    if gK<128 then
                                                        FK,XK=(mK-128)*128+gK,WK+2;
                                                    else
                                                        local zK=w(MK,WK+2);
                                                        if zK<128 then
                                                            FK,XK=mK-128+(gK-128)*16384+zK*128,WK+3;
                                                        else
                                                            local xK=w(MK,WK+3);
                                                            FK,XK=(mK-128)*16384+(gK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,WK+4;
                                                        end;
                                                    end;
                                                end;
                                                mK,WK=HK*16843009,XK+FK;
                                                local gK=WK-FK%4;
                                                for FK=XK,gK-1,4 do
                                                    L(MK,FK,(c(t(MK,FK),mK)));
                                                end;
                                                for mK=gK,WK-1,1 do
                                                    E(MK,mK,(c(w(MK,mK),HK)));
                                                end;
                                                M[F]=132;
                                                Y[F]=193;
                                                H[F]=181;
                                                m[F]=61;
                                            else
                                                N[Y[F]]=N[M[F]][H[F]];
                                            end;
                                        else
                                            N[H[F]]=X[F]+x[F];
                                        end;elseif YK<20 then
                                        N[H[F]]=N[Y[F]][x[F]];elseif YK~=21 then
                                        N[H[F]]=N[Y[F]](N[M[F]]);
                                    else
                                        N[M[F]]=N[H[F]][N[Y[F]]];
                                    end;
                                end;
                            else
                                if YK<5 then
                                    if YK<2 then
                                        if YK~=1 then
                                            Z=R[Y[F]];
                                            N[M[F]]=Z[6][Z[5]][N[H[F]]];
                                        else
                                            Q,Z=M[F],Y[F]+1;
                                            for MK=1,H[F],1 do
                                                Q=P(c(Q,(o(Q,13))),536870911);
                                                Q=c(Q,(a(Q,13)));
                                                Q=P(c(Q,(o(Q,14))),536870911);
                                                Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                Z=Z+1;
                                            end;
                                            m[F]=61;
                                        end;
                                    else
                                        if YK<3 then
                                            return;elseif YK==4 then
                                            N[H[F]]=N[Y[F]]==M[F];
                                        else
                                            N[H[F]]=c(X[F],x[F]);
                                        end;
                                    end;
                                else
                                    if YK<8 then
                                        if YK<6 then
                                            C+=_;
                                            Z=if _<=0 then C>=e else C<=e;
                                            if Z then
                                                N[H[F]]=C;
                                                F=M[F];
                                            else
                                                F=Y[F];
                                            end;
                                        else
                                            if YK~=7 then
                                                N[M[F]]=b(N[H[F]],N[Y[F]]);
                                            else
                                                N[M[F]]=O[Y[F]];
                                            end;
                                        end;
                                    else
                                        if YK<9 then
                                            N[M[F]]=H[F]*N[Y[F]];
                                        else
                                            if YK~=10 then
                                                N[H[F]]=x[F];
                                            else
                                                Z=R[Y[F]];
                                                Z[6][Z[5]]=J[F];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if YK<66 then
                            if YK>=55 then
                                if YK>=60 then
                                    if YK>=63 then
                                        if YK<64 then
                                            Z=M[F];
                                            N[Z],N[Z+1]=N[H[F]],N[Y[F]];
                                        else
                                            if YK==65 then
                                                local MK,HK,WK=H[F],N[Y[F]],N[M[F]];
                                                local mK,FK=P(HK,4294967295),P(WK,4294967295);
                                                local HK,XK,gK,zK=P(mK,65535),a(mK,16),P(FK,65535),a(FK,16);
                                                FK=P(HK*gK+o(P(HK*zK+XK*gK,65535),16),4294967295);
                                                mK=nil;
                                                repeat
                                                    WK=FK%4294967296;
                                                    if WK~=WK then
                                                        mK=0;
                                                        break;
                                                    end;
                                                    mK=WK-WK%1;
                                                until true;
                                                N[MK]=mK;
                                            else
                                                N[M[F]]=Y[F]+N[H[F]];
                                            end;
                                        end;
                                    else
                                        if YK>=61 then
                                            if YK~=62 then
                                             else
                                                Z=Y[F];
                                                Q,I,k=N[Z],N[Z+1],N[Z+2];
                                                N[Z]=Q(I,k);
                                            end;
                                        else
                                            Z,Q,I,k=M[F],H[F],Y[F],c(d,P(a(d,14),262143),(P(a(d,28),15)));
                                            f=I<16384 and 7 or(I<2097152 and 14 or 21);
                                            h,A=a(I,f),P(I,o(1,f)-1);
                                            H[F]=c(Q,42,(P(a(k,14),127)));
                                            m[F]=c(h,47,(P(a(k,21),127)));
                                            Y[F]=c(A,120,(P(k,127)));
                                            M[F]=c(Z,9,(P(a(k,7),127)));
                                            F=F-1;
                                        end;
                                    end;
                                else
                                    if YK<57 then
                                        if YK==56 then
                                            N[H[F]](N[M[F]]);
                                        else
                                            N[M[F]]=Y[F]-N[H[F]];
                                        end;elseif YK>=58 then
                                        if YK~=59 then
                                            N[H[F]]=R[Y[F]][N[M[F]]];
                                        else
                                            local MK,HK,WK=Y[F],c(M[F],(P(c(d,(P(a(d,29),7))),536870911))),z[6];
                                            local mK=c(WK[MK],193813133);
                                            WK[MK]=mK;
                                            WK,MK=z[5],mK+1;
                                            mK=w(WK,MK);
                                            local FK,XK;
                                            if mK<128 then
                                                FK,XK=mK,MK+1;
                                            else
                                                local gK=w(WK,MK+1);
                                                if gK<128 then
                                                    FK,XK=(mK-128)*128+gK,MK+2;
                                                else
                                                    local zK=w(WK,MK+2);
                                                    if zK<128 then
                                                        FK,XK=mK-128+(gK-128)*16384+zK*128,MK+3;
                                                    else
                                                        local xK=w(WK,MK+3);
                                                        FK,XK=(mK-128)*16384+(gK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,MK+4;
                                                    end;
                                                end;
                                            end;
                                            mK,MK=HK*16843009,XK+FK;
                                            local gK=MK-FK%4;
                                            for FK=XK,gK-1,4 do
                                                L(WK,FK,(c(t(WK,FK),mK)));
                                            end;
                                            for mK=gK,MK-1,1 do
                                                E(WK,mK,(c(w(WK,mK),HK)));
                                            end;
                                            Y[F]=23;
                                            M[F]=153;
                                            H[F]=192;
                                            m[F]=61;
                                        end;
                                    else
                                        N[H[F]]=N[Y[F]]/M[F];
                                    end;
                                end;
                            else
                                if YK<49 then
                                    if YK>=46 then
                                        if YK<47 then
                                            F=Y[F];
                                        else
                                            if YK==48 then
                                                N[H[F]]=N[M[F]]+N[Y[F]];
                                            else
                                                N[H[F]]=JK;
                                            end;
                                        end;
                                    else
                                        if YK==45 then
                                            JK=N[M[F]];
                                        else
                                            N[H[F]]={};
                                        end;
                                    end;
                                else
                                    if YK>=52 then
                                        if YK<53 then
                                            N[Y[F]]=d;
                                        else
                                            if YK==54 then
                                                Q,Z=(c(M[F],(P(c(JK,(P(a(JK,29),7))),536870911)))),Y[F]+1;
                                                for MK=1,H[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                    M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                m[F]=61;
                                            else
                                                N[H[F]]=c(N[M[F]],Y[F]);
                                            end;
                                        end;
                                    else
                                        if YK<50 then
                                            F=if N[M[F]]<Y[F]then F else H[F];
                                        else
                                            if YK==51 then
                                                N[Y[F]]=U(M[F]);
                                            else
                                                N[M[F]]=N[H[F]]%Y[F];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if YK>=77 then
                                if YK>=83 then
                                    if YK>=86 then
                                        if YK>=87 then
                                            if YK==88 then
                                                Z,Q=M[F],Y[F];
                                                I={n=Q-Z+1};
                                                r(N,Z,Q,1,I);
                                                N[H[F]]=I;
                                            else
                                                Z,Q,I=H[F],{...},Y[F];
                                                r(Q,1,Z-1,I,N);
                                                N[I+Z-1]=D(G(Z,...));
                                            end;
                                        else
                                            N[Y[F]]=b(N[H[F]],x[F]);
                                        end;
                                    else
                                        if YK<84 then
                                            N[M[F]]=R[H[F]];
                                        else
                                            if YK==85 then
                                                Z,Q={...},H[F];
                                                r(Z,1,M[F],Q,N);
                                            else
                                                local G,MK,HK=Y[F],c(M[F],(P(c(JK,(P(a(JK,29),7))),536870911))),z[6];
                                                local WK=c(HK[G],193813133);
                                                HK[G]=WK;
                                                G,HK=z[5],WK+1;
                                                WK=w(G,HK);
                                                local mK,FK;
                                                if WK<128 then
                                                    mK,FK=WK,HK+1;
                                                else
                                                    local XK=w(G,HK+1);
                                                    if XK<128 then
                                                        mK,FK=(WK-128)*128+XK,HK+2;
                                                    else
                                                        local gK=w(G,HK+2);
                                                        if gK<128 then
                                                            mK,FK=WK-128+(XK-128)*16384+gK*128,HK+3;
                                                        else
                                                            local zK=w(G,HK+3);
                                                            mK,FK=(WK-128)*16384+(XK-128)*128+(gK-128)*2097152+zK%128+(zK-zK%128)*2097152,HK+4;
                                                        end;
                                                    end;
                                                end;
                                                HK,WK=MK*16843009,FK+mK;
                                                local XK=WK-mK%4;
                                                for mK=FK,XK-1,4 do
                                                    L(G,mK,(c(t(G,mK),HK)));
                                                end;
                                                for HK=XK,WK-1,1 do
                                                    E(G,HK,(c(w(G,HK),MK)));
                                                end;
                                                Y[F]=178;
                                                M[F]=241;
                                                H[F]=5;
                                                m[F]=61;
                                            end;
                                        end;
                                    end;
                                else
                                    if YK<80 then
                                        if YK>=78 then
                                            if YK~=79 then
                                                F=if M[F]<=N[Y[F]]then F else H[F];
                                            else
                                                N[M[F]][N[H[F]]]=N[Y[F]];
                                            end;
                                        else
                                            N[H[F]]=O;
                                        end;
                                    else
                                        if YK<81 then
                                            N[M[F]]();
                                        else
                                            if YK~=82 then
                                                Z=R[M[F]];
                                                Z[6][Z[5]]=N[Y[F]];
                                            else
                                                Z,Q,I=Y[F],M[F],H[F];
                                                k=N[Z];
                                                r(N,Z+1,Z+Q,I+1,k);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if YK>=71 then
                                    if YK<74 then
                                        if YK<72 then
                                            Z=H[F];
                                            Q,I,k,f=N[Z],N[Z+1],N[Z+2],N[Z+3];
                                            N[Z]=Q(I,k,f);
                                        else
                                            if YK~=73 then
                                                N[Y[F]]=not N[M[F]];
                                            else
                                                N[H[F]]=N[M[F]]*Y[F];
                                            end;
                                        end;
                                    else
                                        if YK>=75 then
                                            if YK==76 then
                                                F=if N[M[F]]~=Y[F]then H[F]else F;
                                            else
                                                N[H[F]]=N[M[F]]+X[F];
                                            end;
                                        else
                                            F=if N[Y[F]]<=M[F]then F else H[F];
                                        end;
                                    end;
                                else
                                    if YK<68 then
                                        if YK==67 then
                                            N[H[F]]=N[Y[F]](x[F]);
                                        else
                                            N[H[F]]=c(N[M[F]],X[F]);
                                        end;
                                    else
                                        if YK<69 then
                                            Z=R[H[F]];
                                            Z[6][Z[5]][N[M[F]]]=N[Y[F]];
                                        else
                                            if YK==70 then
                                                C,e,_=S[8],S[5],S[7];
                                                s,S=S[6],S[9];
                                            else
                                                N[M[F]]=N[H[F]]//Y[F];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    F=F+1;
                end;
            else
                JK,d,F,n=u,q,W,i;
            end;
            if n==125 then
                while true do
                    local W,i=H[F];
                    if W<43 then
                        if W>=21 then
                            if W<32 then
                                if W<26 then
                                    if W>=23 then
                                        if W<24 then
                                            N[Y[F]]=c(N[M[F]],N[m[F]]);
                                        else
                                            if W~=25 then
                                                Z,Q,I=M[F],Y[F],m[F];
                                                k,f,h=Z+I-1,Z+Q,D(N[Z](B(N,Z+1,Z+Q)));
                                                r(h,1,I,Z,N);
                                            else
                                                Q,Z=Y[F],m[F]+1;
                                                for u=1,M[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    m[Z]=c(m[Z],(P(a(Q,0),127)));
                                                    M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                    Y[Z]=c(Y[Z],(P(a(Q,14),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                H[F]=69;
                                            end;
                                        end;
                                    else
                                        if W~=22 then
                                            N[m[F]]=N[Y[F]]+x[F];
                                        else
                                            Z,Q,I=Y[F],m[F],M[F];
                                            k,f=Z+I-1,Z+Q;
                                            h=N[f];
                                            A=h.n;
                                            l=Q+A-1;
                                            h.n=l;
                                            r(h,1,A,Q,h);
                                            r(N,Z+1,f-1,1,h);
                                            K=D(N[Z](B(h,1,h.n)));
                                            r(K,1,I,Z,N);
                                        end;
                                    end;
                                else
                                    if W>=29 then
                                        if W<30 then
                                            N[m[F]]=d;
                                        else
                                            if W~=31 then
                                                Z,Q,I,k=m[F],M[F],c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),Y[F];
                                                f=Z<2097152 and 7 or 14;
                                                h,A=P(Z,o(1,f)-1),a(Z,f);
                                                H[F]=c(A,3,(P(a(I,21),127)));
                                                m[F]=c(h,99,(P(I,127)));
                                                Y[F]=c(k,50,(P(a(I,14),127)));
                                                M[F]=c(Q,7,(P(a(I,7),127)));
                                                F=F-1;
                                            else
                                                local u,q,G=Y[F],m[F],z[6];
                                                local YK=c(G[u],193813133);
                                                G[u]=YK;
                                                u,G=z[5],YK+1;
                                                YK=w(u,G);
                                                local MK,HK;
                                                if YK<128 then
                                                    MK,HK=YK,G+1;
                                                else
                                                    local WK=w(u,G+1);
                                                    if WK<128 then
                                                        MK,HK=(YK-128)*128+WK,G+2;
                                                    else
                                                        local mK=w(u,G+2);
                                                        if mK<128 then
                                                            MK,HK=YK-128+(WK-128)*16384+mK*128,G+3;
                                                        else
                                                            local FK=w(u,G+3);
                                                            MK,HK=(YK-128)*16384+(WK-128)*128+(mK-128)*2097152+FK%128+(FK-FK%128)*2097152,G+4;
                                                        end;
                                                    end;
                                                end;
                                                G,YK=q*16843009,HK+MK;
                                                local WK=YK-MK%4;
                                                for MK=HK,WK-1,4 do
                                                    L(u,MK,(c(t(u,MK),G)));
                                                end;
                                                for G=WK,YK-1,1 do
                                                    E(u,G,(c(w(u,G),q)));
                                                end;
                                                Y[F]=223;
                                                m[F]=200;
                                                M[F]=203;
                                                H[F]=69;
                                            end;
                                        end;
                                    else
                                        if W>=27 then
                                            if W==28 then
                                                if j then
                                                    for u in V,j,nil do
                                                        local q=j[u];
                                                        if q then
                                                            q[6]=q;
                                                            q[4]=N[u];
                                                            q[5]=4;
                                                            j[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if T then
                                                    for u,q in V,T,nil do
                                                        local G=q[4];
                                                        if T then
                                                            q=T[u];
                                                            if q then
                                                                local YK,MK=u+G-1,U(G);
                                                                r(N,u,YK,1,MK);
                                                                q[6]=MK;
                                                                q[5]=1;
                                                                T[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                local u;
                                                local q,G,YK=Y[F],g[F],x[F];
                                                local MK=YK[-1];
                                                if MK then
                                                    local HK=#MK/3;
                                                    if HK>0 then
                                                        u={};
                                                        local WK,mK=j,T;
                                                        for FK=1,HK,1 do
                                                            local HK=(FK-1)*3;
                                                            local XK,gK=MK[HK+1],MK[HK+3];
                                                            if XK==0 then
                                                                WK=WK or{};
                                                                local zK=WK[gK];
                                                                if zK then
                                                                 else
                                                                    zK={[6]=N,[5]=gK};
                                                                    WK[gK]=zK;
                                                                end;
                                                                u[FK]=zK;
                                                            else
                                                                if XK==1 then
                                                                    u[FK]=N[gK];
                                                                else
                                                                    if XK==3 then
                                                                        u[FK]=R[gK];
                                                                    else
                                                                        if XK==2 then
                                                                            mK=mK or{};
                                                                            local XK=mK[gK];
                                                                            if XK then
                                                                             else
                                                                                XK={[5]=gK,[4]=MK[HK+2],[6]=N};
                                                                                mK[gK]=XK;
                                                                            end;
                                                                            u[FK]=XK;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        j,T=WK,mK;
                                                    else
                                                    end;
                                                else
                                                end;
                                                MK=YK[0];
                                                YK[MK]=u;
                                                local u=G(B(YK,1,YK[-2]));
                                                YK[MK]=nil;
                                                N[q]=u;
                                            end;
                                        else
                                            N[Y[F]]=m;
                                        end;
                                    end;
                                end;
                            else
                                if W>=37 then
                                    if W<40 then
                                        if W>=38 then
                                            if W~=39 then
                                                i=S;
                                                S,Z,Q={[8]=C,[6]=s,[5]=e,[7]=_,[9]=i},M[F],v(y);
                                                Q(O,N[Z],N[Z+1],N[Z+2]);
                                                s=Y[F];
                                                F,C=m[F],Q;
                                            else
                                                N[M[F]]=N[m[F]][N[Y[F]]];
                                            end;
                                        else
                                            N[m[F]]=N[Y[F]]*x[F];
                                        end;
                                    else
                                        if W>=41 then
                                            if W==42 then
                                                N[Y[F]]=M[F]*N[m[F]];
                                            else
                                                N[M[F]][N[Y[F]]]=N[m[F]];
                                            end;
                                        else
                                            N[Y[F]]=N[m[F]]==M[F];
                                        end;
                                    end;
                                else
                                    if W>=34 then
                                        if W>=35 then
                                            if W==36 then
                                                N[Y[F]]=Y;
                                            else
                                                F=if N[m[F]]<M[F]then F else Y[F];
                                            end;
                                        else
                                            F=if N[Y[F]]<=M[F]then F else m[F];
                                        end;
                                    else
                                        if W==33 then
                                            F=if N[M[F]]then m[F]else Y[F];
                                        else
                                            local u,q,G=m[F],N[M[F]],Y[F];
                                            local YK,MK=P(q,4294967295),P(G,4294967295);
                                            local HK,WK,mK,FK=P(YK,65535),a(YK,16),P(MK,65535),a(MK,16);
                                            q=P(HK*mK+o(P(HK*FK+WK*mK,65535),16),4294967295);
                                            G=nil;
                                            repeat
                                                mK=q%4294967296;
                                                if mK~=mK then
                                                    G=0;
                                                    break;
                                                end;
                                                G=mK-mK%1;
                                            until true;
                                            N[u]=G;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W>=10 then
                                if W>=15 then
                                    if W<18 then
                                        local u=F;
                                        if W>=16 then
                                            if W==17 then
                                                local q,G,YK=m[u],c(M[u],(P(c(JK,(P(a(JK,29),7))),536870911))),z[6];
                                                local MK=c(YK[q],193813133);
                                                YK[q]=MK;
                                                q,YK=z[5],MK+1;
                                                MK=w(q,YK);
                                                local HK,WK;
                                                if MK<128 then
                                                    HK,WK=MK,YK+1;
                                                else
                                                    local mK=w(q,YK+1);
                                                    if mK<128 then
                                                        HK,WK=(MK-128)*128+mK,YK+2;
                                                    else
                                                        local FK=w(q,YK+2);
                                                        if FK<128 then
                                                            HK,WK=MK-128+(mK-128)*16384+FK*128,YK+3;
                                                        else
                                                            local XK=w(q,YK+3);
                                                            HK,WK=(MK-128)*16384+(mK-128)*128+(FK-128)*2097152+XK%128+(XK-XK%128)*2097152,YK+4;
                                                        end;
                                                    end;
                                                end;
                                                YK,MK=G*16843009,WK+HK;
                                                local mK=MK-HK%4;
                                                for HK=WK,mK-1,4 do
                                                    L(q,HK,(c(t(q,HK),YK)));
                                                end;
                                                for YK=mK,MK-1,1 do
                                                    E(q,YK,(c(w(q,YK),G)));
                                                end;
                                                m[u]=32;
                                                M[u]=14;
                                                Y[u]=231;
                                                H[u]=69;
                                            else
                                                N[M[u]]=N[m[u]](N[Y[u]]);
                                            end;
                                        else
                                            n=m[u];
                                            F=M[u]+1;
                                            break;
                                        end;
                                        F=u;
                                    else
                                        if W>=19 then
                                            if W~=20 then
                                                F=Y[F];
                                            else
                                                N[m[F]]=b(N[Y[F]],N[M[F]]);
                                            end;
                                        else
                                            F=if N[m[F]]~=N[Y[F]]then M[F]else F;
                                        end;
                                    end;
                                else
                                    if W>=12 then
                                        if W>=13 then
                                            if W~=14 then
                                                F=if N[Y[F]]then m[F]else M[F];
                                            else
                                                N[Y[F]]=N[m[F]]+M[F];
                                            end;
                                        else
                                            Z=R[Y[F]];
                                            Z[6][Z[5]][N[m[F]]]=N[M[F]];
                                        end;
                                    else
                                        if W==11 then
                                            Z=R[Y[F]];
                                            N[M[F]]=Z[6][Z[5]][N[m[F]]];
                                        else
                                            if j then
                                                for u in V,j,nil do
                                                    local q=j[u];
                                                    if q then
                                                        q[6]=q;
                                                        q[4]=N[u];
                                                        q[5]=4;
                                                        j[u]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for u,q in V,T,nil do
                                                    local G=q[4];
                                                    if T then
                                                        q=T[u];
                                                        if q then
                                                            local YK=U(G);
                                                            r(N,u,u+G-1,1,YK);
                                                            q[6]=YK;
                                                            q[5]=1;
                                                            T[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return g[F];
                                        end;
                                    end;
                                end;
                            else
                                if W>=5 then
                                    if W>=7 then
                                        if W<8 then
                                            F=if g[F]<=N[M[F]]then F else Y[F];
                                        else
                                            if W==9 then
                                                N[M[F]]=N[Y[F]]+N[m[F]];
                                            else
                                                C+=_;
                                                Z=if _<=0 then C>=e else C<=e;
                                                if Z then
                                                    N[Y[F]]=C;
                                                    F=m[F];
                                                else
                                                    F=M[F];
                                                end;
                                            end;
                                        end;
                                    else
                                        if W==6 then
                                            N[M[F]]=R[Y[F]];
                                        else
                                            N[m[F]]=N[Y[F]]-x[F];
                                        end;
                                    end;
                                else
                                    if W>=2 then
                                        if W>=3 then
                                            if W~=4 then
                                                F=N[Y[F]];
                                            else
                                                N[M[F]]=Y[F];
                                            end;
                                        else
                                            Q,Z=(c(M[F],(P(c(d,(P(a(d,29),7))),536870911)))),m[F]+1;
                                            for u=1,Y[F],1 do
                                                Q=P(c(Q,(o(Q,13))),536870911);
                                                Q=c(Q,(a(Q,13)));
                                                Q=P(c(Q,(o(Q,14))),536870911);
                                                m[Z]=c(m[Z],(P(a(Q,0),127)));
                                                M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                Y[Z]=c(Y[Z],(P(a(Q,14),127)));
                                                H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                Z=Z+1;
                                            end;
                                            H[F]=69;
                                        end;
                                    else
                                        if W~=1 then
                                            N[m[F]]=N[Y[F]]~=M[F];
                                        else
                                            N[M[F]]=m[F]+N[Y[F]];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if W>=65 then
                            if W<76 then
                                if W<70 then
                                    if W>=67 then
                                        if W>=68 then
                                            if W==69 then
                                             else
                                                Z=Y[F];
                                                local u,q=C();
                                                if u then
                                                    N[Z]=q;
                                                    F=M[F];
                                                else
                                                    F=m[F];
                                                end;
                                                Q,I=u,q;
                                            end;
                                        else
                                            N[Y[F]]=not N[m[F]];
                                        end;
                                    else
                                        if W==66 then
                                            Z=N[M[F]];
                                            N[m[F]]=D(B(Z,Y[F],Z.n));
                                        else
                                            N[M[F]]=z;
                                        end;
                                    end;
                                else
                                    if W>=73 then
                                        if W<74 then
                                            F=if N[M[F]]~=m[F]then Y[F]else F;
                                        else
                                            if W~=75 then
                                                N[M[F]]=N[Y[F]]==N[m[F]];
                                            else
                                                N[m[F]]=c(N[M[F]],X[F]);
                                            end;
                                        end;
                                    else
                                        if W>=71 then
                                            if W~=72 then
                                                N[M[F]]=N[Y[F]](g[F]);
                                            else
                                                local u,q,G=m[F],N[M[F]],N[Y[F]];
                                                local YK,MK=P(q,4294967295),P(G,4294967295);
                                                local q,HK,WK,mK=P(YK,65535),a(YK,16),P(MK,65535),a(MK,16);
                                                G=P(q*WK+o(P(q*mK+HK*WK,65535),16),4294967295);
                                                q=nil;
                                                repeat
                                                    HK=G%4294967296;
                                                    if HK~=HK then
                                                        q=0;
                                                        break;
                                                    end;
                                                    q=HK-HK%1;
                                                until true;
                                                N[u]=q;
                                            end;
                                        else
                                            N[M[F]]=P(N[m[F]],X[F]);
                                        end;
                                    end;
                                end;
                            else
                                if W>=81 then
                                    if W<84 then
                                        if W<82 then
                                            N[Y[F]]=N[M[F]]-N[m[F]];elseif W~=83 then
                                            N[Y[F]]=N[M[F]]%m[F];
                                        else
                                            N[Y[F]]=P(N[m[F]],N[M[F]]);
                                        end;
                                    else
                                        if W<85 then
                                            Z=R[m[F]];
                                            Z[6][Z[5]][N[M[F]]]=X[F];
                                        else
                                            if W~=86 then
                                                Z=R[M[F]];
                                                Z[6][Z[5]]=g[F];
                                            else
                                                C,e,_=S[8],S[5],S[7];
                                                s,S=S[6],S[9];
                                            end;
                                        end;
                                    end;
                                else
                                    if W<78 then
                                        if W==77 then
                                            N[Y[F]]=N[m[F]]*N[M[F]];
                                        else
                                            F=if M[F]<N[Y[F]]then F else m[F];
                                        end;
                                    else
                                        if W<79 then
                                            N[M[F]]=N[m[F]]*Y[F];
                                        else
                                            if W~=80 then
                                                Z=R[M[F]];
                                                Z[6][Z[5]]=N[m[F]];
                                            else
                                                local u,q,G=M[F],N[m[F]];
                                                repeat
                                                    local YK=q%4294967296;
                                                    if YK~=YK then
                                                        G=0;
                                                        break;
                                                    end;
                                                    G=YK-YK%1;
                                                until true;
                                                N[u]=G;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W<54 then
                                if W<48 then
                                    if W<45 then
                                        if W==44 then
                                            d=N[M[F]];
                                        else
                                            N[Y[F]]=M;
                                        end;
                                    else
                                        if W<46 then
                                            JK=N[M[F]];
                                        else
                                            if W~=47 then
                                                N[m[F]]();
                                            else
                                                N[M[F]]=H;
                                            end;
                                        end;
                                    end;
                                else
                                    if W<51 then
                                        if W>=49 then
                                            if W==50 then
                                                Z,Q,I,k=m[F],Y[F],c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),M[F];
                                                f=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                                h,A=a(Z,f),P(Z,o(1,f)-1);
                                                H[F]=c(h,2,(P(a(I,21),127)));
                                                Y[F]=c(Q,9,(P(a(I,14),127)));
                                                m[F]=c(A,103,(P(I,127)));
                                                M[F]=c(k,70,(P(a(I,7),127)));
                                                F=F-1;
                                            else
                                                Z=Y[F];
                                                Q,I,k=N[Z],N[Z+1],N[Z+2];
                                                N[Z]=Q(I,k);
                                            end;
                                        else
                                            N[m[F]]=O[Y[F]];
                                        end;
                                    else
                                        if W>=52 then
                                            if W==53 then
                                                N[m[F]]=x[F];
                                            else
                                                N[m[F]]=N[M[F]]%N[Y[F]];
                                            end;
                                        else
                                            local u,q,G=m[F],c(M[F],(P(c(d,(P(a(d,29),7))),536870911))),z[6];
                                            local YK=c(G[u],193813133);
                                            G[u]=YK;
                                            G,u=z[5],YK+1;
                                            YK=w(G,u);
                                            local MK,HK;
                                            if YK<128 then
                                                MK,HK=YK,u+1;
                                            else
                                                local WK=w(G,u+1);
                                                if WK<128 then
                                                    MK,HK=(YK-128)*128+WK,u+2;
                                                else
                                                    local mK=w(G,u+2);
                                                    if mK<128 then
                                                        MK,HK=YK-128+(WK-128)*16384+mK*128,u+3;
                                                    else
                                                        local FK=w(G,u+3);
                                                        MK,HK=(YK-128)*16384+(WK-128)*128+(mK-128)*2097152+FK%128+(FK-FK%128)*2097152,u+4;
                                                    end;
                                                end;
                                            end;
                                            YK,u=q*16843009,HK+MK;
                                            local WK=u-MK%4;
                                            for MK=HK,WK-1,4 do
                                                L(G,MK,(c(t(G,MK),YK)));
                                            end;
                                            for YK=WK,u-1,1 do
                                                E(G,YK,(c(w(G,YK),q)));
                                            end;
                                            m[F]=92;
                                            M[F]=239;
                                            Y[F]=248;
                                            H[F]=69;
                                        end;
                                    end;
                                end;
                            else
                                if W>=59 then
                                    if W>=62 then
                                        if W>=63 then
                                            if W~=64 then
                                                N[m[F]]=N[M[F]];
                                            else
                                                Z=Y[F];
                                                N[Z],N[Z+1]=N[m[F]],N[M[F]];
                                            end;
                                        else
                                            N[m[F]]=c(N[Y[F]],M[F]);
                                        end;
                                    else
                                        if W<60 then
                                            Q,Z=(c(M[F],(P(c(JK,(P(a(JK,29),7))),536870911)))),m[F]+1;
                                            for u=1,Y[F],1 do
                                                Q=P(c(Q,(o(Q,13))),536870911);
                                                Q=c(Q,(a(Q,13)));
                                                Q=P(c(Q,(o(Q,14))),536870911);
                                                m[Z]=c(m[Z],(P(a(Q,0),127)));
                                                M[Z]=c(M[Z],(P(a(Q,7),127)));
                                                Y[Z]=c(Y[Z],(P(a(Q,14),127)));
                                                H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                Z=Z+1;
                                            end;
                                            H[F]=69;
                                        else
                                            if W==61 then
                                                N[m[F]]=N[M[F]]//N[Y[F]];
                                            else
                                                N[Y[F]]=JK;
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=56 then
                                        if W<57 then
                                            i=S;
                                            S,Z={[8]=C,[6]=s,[5]=e,[7]=_,[9]=i},M[F];
                                            _,e=N[Z+2]+0,N[Z+1]+0;
                                            C=N[Z]-_;
                                            F=m[F];
                                        else
                                            if W~=58 then
                                                Z=R[M[F]];
                                                N[m[F]]=Z[6][Z[5]];
                                            else
                                                N[m[F]]=a(N[M[F]],Y[F]);
                                            end;
                                        end;
                                    else
                                        if W~=55 then
                                            N[Y[F]](x[F],g[F]);
                                        else
                                            N[Y[F]]=N[M[F]]-m[F];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    F=F+1;
                end;
            else
            end;
            if n==222 then
                while true do
                    local W,i=H[F];
                    if W<80 then
                        if W<40 then
                            if W>=20 then
                                if W>=30 then
                                    if W>=35 then
                                        if W<37 then
                                            if W==36 then
                                                N[m[F]]=N[M[F]]~=X[F];
                                            else
                                                N[M[F]]=#N[Y[F]];
                                            end;
                                        else
                                            if W<38 then
                                                N[M[F]]=P(N[m[F]],X[F]);
                                            else
                                                if W~=39 then
                                                    N[M[F]]=O[g[F]];
                                                else
                                                    N[M[F]]=Y[F];
                                                    N[Y[F+1]]=N[M[F+1]];
                                                    F+=1;
                                                end;
                                            end;
                                        end;
                                    else
                                        if W>=32 then
                                            if W<33 then
                                                local u,q,G=m[F],N[M[F]];
                                                repeat
                                                    local YK=q%4294967296;
                                                    if YK~=YK then
                                                        G=0;
                                                        break;
                                                    end;
                                                    G=YK-YK%1;
                                                until true;
                                                N[u]=G;
                                            else
                                                if W==34 then
                                                    if j then
                                                        local u=m[F];
                                                        local q=j[u];
                                                        if q then
                                                            q[6]=q;
                                                            q[4]=N[u];
                                                            q[5]=4;
                                                            j[u]=nil;
                                                        end;
                                                        q=Y[F];
                                                        u=j[q];
                                                        if u then
                                                            u[6]=u;
                                                            u[4]=N[q];
                                                            u[5]=4;
                                                            j[q]=nil;
                                                        end;
                                                        u=M[F];
                                                        q=j[u];
                                                        if q then
                                                            q[6]=q;
                                                            q[4]=N[u];
                                                            q[5]=4;
                                                            j[u]=nil;
                                                        end;
                                                    end;
                                                else
                                                    Z=R[Y[F]];
                                                    N[M[F]]=Z[6][Z[5]];
                                                    N[m[F+1]](X[F+1],x[F+1]);
                                                    Z=R[Y[F+2]];
                                                    Z[6][Z[5]]=g[F+2];
                                                    Z=R[Y[F+3]];
                                                    N[M[F+3]]=Z[6][Z[5]];
                                                    N[M[F+4]]();
                                                    F=F+4;
                                                end;
                                            end;
                                        else
                                            if W==31 then
                                                N[M[F]][Y[F]]=m[F];
                                            else
                                                if j then
                                                    for u in V,j,nil do
                                                        local q=j[u];
                                                        if q then
                                                            q[6]=q;
                                                            q[4]=N[u];
                                                            q[5]=4;
                                                            j[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if T then
                                                    for u,q in V,T,nil do
                                                        local G=q[4];
                                                        if T then
                                                            q=T[u];
                                                            if q then
                                                                local YK,MK=u+G-1,U(G);
                                                                r(N,u,YK,1,MK);
                                                                q[6]=MK;
                                                                q[5]=1;
                                                                T[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return N[Y[F]];
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=25 then
                                        if W<27 then
                                            if W~=26 then
                                                N[m[F]]=N[Y[F]]<=M[F];
                                            else
                                                N[M[F]]=-N[m[F]];
                                            end;
                                        else
                                            if W<28 then
                                                Q,Z=(c(m[F],(P(c(d,(P(a(d,29),7))),536870911)))),Y[F]+1;
                                                for u=1,M[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,7),127)));
                                                    M[Z]=c(M[Z],(P(a(Q,14),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                H[F]=76;
                                            else
                                                if W~=29 then
                                                    N[Y[F]](g[F]);
                                                else
                                                    N[Y[F]]=N[m[F]]%x[F];
                                                end;
                                            end;
                                        end;
                                    else
                                        if W<22 then
                                            if W==21 then
                                                N[M[F]]=N[m[F]]//N[Y[F]];
                                            else
                                                N[m[F]]=x[F]+N[Y[F]];
                                            end;elseif W>=23 then
                                            if W==24 then
                                                N[Y[F]]=N[M[F]]-m[F];
                                            else
                                                N[Y[F]]=N[M[F]]%m[F];
                                            end;
                                        else
                                            N[m[F]](X[F],x[F]);
                                        end;
                                    end;
                                end;
                            else
                                if W<10 then
                                    if W>=5 then
                                        if W>=7 then
                                            if W<8 then
                                                N[M[F]]=N[Y[F]]>=N[m[F]];
                                            else
                                                if W~=9 then
                                                    N[Y[F]]=N[m[F]]==N[M[F]];
                                                else
                                                    Z=M[F];
                                                    N[Z],N[Z+1]=Y[F],m[F];
                                                end;
                                            end;
                                        else
                                            if W==6 then
                                                F=if N[Y[F]]<=M[F]then F else m[F];
                                            else
                                                Z,Q,I,k=M[F],m[F],c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),Y[F];
                                                f=k<16384 and 7 or(k<2097152 and 14 or 21);
                                                h,A=P(k,o(1,f)-1),a(k,f);
                                                m[F]=c(Q,33,(P(a(I,7),127)));
                                                H[F]=c(A,9,(P(a(I,21),127)));
                                                M[F]=c(Z,55,(P(a(I,14),127)));
                                                Y[F]=c(h,95,(P(I,127)));
                                                F=F-1;
                                            end;
                                        end;
                                    else
                                        if W<2 then
                                            if W==1 then
                                                N[M[F]]=b(N[m[F]],N[Y[F]]);
                                            else
                                                N[m[F]]=Y[F]-N[M[F]];
                                            end;
                                        else
                                            if W<3 then
                                                N[Y[F]]=N[m[F]]-x[F];
                                            else
                                                if W~=4 then
                                                    C,e,_,s=S[8],S[5],S[7],S[6];
                                                    S=S[9];
                                                else
                                                    N[M[F]]=N[m[F]]*Y[F];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if W<15 then
                                        if W>=12 then
                                            if W>=13 then
                                                if W~=14 then
                                                    local u,q,G=Y[F],c(m[F],(P(c(d,(P(a(d,29),7))),536870911))),z[6];
                                                    local YK=c(G[u],193813133);
                                                    G[u]=YK;
                                                    u,G=z[5],YK+1;
                                                    YK=w(u,G);
                                                    local MK,HK;
                                                    if YK<128 then
                                                        MK,HK=YK,G+1;
                                                    else
                                                        local WK=w(u,G+1);
                                                        if WK<128 then
                                                            MK,HK=(YK-128)*128+WK,G+2;
                                                        else
                                                            local mK=w(u,G+2);
                                                            if mK<128 then
                                                                MK,HK=YK-128+(WK-128)*16384+mK*128,G+3;
                                                            else
                                                                local FK=w(u,G+3);
                                                                MK,HK=(YK-128)*16384+(WK-128)*128+(mK-128)*2097152+FK%128+(FK-FK%128)*2097152,G+4;
                                                            end;
                                                        end;
                                                    end;
                                                    G,YK=q*16843009,HK+MK;
                                                    local WK=YK-MK%4;
                                                    for MK=HK,WK-1,4 do
                                                        L(u,MK,(c(t(u,MK),G)));
                                                    end;
                                                    for G=WK,YK-1,1 do
                                                        E(u,G,(c(w(u,G),q)));
                                                    end;
                                                    Y[F]=249;
                                                    m[F]=146;
                                                    M[F]=235;
                                                    H[F]=76;
                                                else
                                                    Z,Q,I=m[F],Y[F],M[F];
                                                    k=N[Z];
                                                    r(N,Z+1,Z+Q,I+1,k);
                                                end;
                                            else
                                                N[M[F]]=N;
                                            end;
                                        else
                                            if W==11 then
                                                N[m[F]]=N[M[F]]//Y[F];
                                            else
                                                N[m[F]]=N[Y[F]]%N[M[F]];
                                            end;
                                        end;
                                    else
                                        if W<17 then
                                            if W~=16 then
                                                N[Y[F]]=c(m[F],N[M[F]]);
                                            else
                                                Z=R[Y[F]];
                                                Z[6][Z[5]]=g[F];
                                            end;
                                        else
                                            if W<18 then
                                                i=S;
                                                S,Z={[8]=C,[6]=s,[5]=e,[7]=_,[9]=i},Y[F];
                                                _,e=N[Z+2]+0,N[Z+1]+0;
                                                C=N[Z]-_;
                                                F=M[F];
                                            else
                                                if W==19 then
                                                    n=m[F];
                                                    F=Y[F]+1;
                                                    break;
                                                else
                                                    Z,Q,I,k=c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),Y[F],M[F],m[F];
                                                    f=k<2097152 and 7 or 14;
                                                    h,A=P(k,o(1,f)-1),a(k,f);
                                                    H[F]=c(A,11,(P(a(Z,21),127)));
                                                    M[F]=c(I,101,(P(a(Z,14),127)));
                                                    m[F]=c(h,98,(P(a(Z,7),127)));
                                                    Y[F]=c(Q,86,(P(Z,127)));
                                                    F-=1;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W>=60 then
                                if W>=70 then
                                    if W<75 then
                                        if W<72 then
                                            if W~=71 then
                                                Z=R[m[F]];
                                                N[M[F]]=Z[6][Z[5]][X[F]];
                                            else
                                                Z=Y[F];
                                                N[Z],N[Z+1]=m[F],N[M[F]];
                                            end;
                                        else
                                            if W<73 then
                                                F=if N[m[F]]<M[F]then F else Y[F];
                                            else
                                                if W==74 then
                                                    N[Y[F]]=P(x[F],N[m[F]]);
                                                else
                                                    N[Y[F]](N[M[F]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if W>=77 then
                                            if W>=78 then
                                                if W~=79 then
                                                    N[Y[F]]=N[M[F]][m[F]];
                                                else
                                                    local u,q,G=Y[F],m[F],z[6];
                                                    local YK=c(G[u],193813133);
                                                    G[u]=YK;
                                                    G,u=z[5],YK+1;
                                                    YK=w(G,u);
                                                    local MK,HK;
                                                    if YK<128 then
                                                        MK,HK=YK,u+1;
                                                    else
                                                        local WK=w(G,u+1);
                                                        if WK<128 then
                                                            MK,HK=(YK-128)*128+WK,u+2;
                                                        else
                                                            local mK=w(G,u+2);
                                                            if mK<128 then
                                                                MK,HK=YK-128+(WK-128)*16384+mK*128,u+3;
                                                            else
                                                                local FK=w(G,u+3);
                                                                MK,HK=(YK-128)*16384+(WK-128)*128+(mK-128)*2097152+FK%128+(FK-FK%128)*2097152,u+4;
                                                            end;
                                                        end;
                                                    end;
                                                    YK,u=q*16843009,HK+MK;
                                                    local WK=u-MK%4;
                                                    for MK=HK,WK-1,4 do
                                                        L(G,MK,(c(t(G,MK),YK)));
                                                    end;
                                                    for YK=WK,u-1,1 do
                                                        E(G,YK,(c(w(G,YK),q)));
                                                    end;
                                                    Y[F]=14;
                                                    m[F]=71;
                                                    M[F]=144;
                                                    H[F]=76;
                                                end;
                                            else
                                                N[m[F]]=x[F];
                                            end;elseif not(W==76)then
                                            N[M[F]]=JK;
                                        end;
                                    end;
                                else
                                    if W>=65 then
                                        if W>=67 then
                                            if W<68 then
                                                N[M[F]]={};elseif W==69 then
                                                N[Y[F]]=p[g[F]];
                                            else
                                                N[M[F]]();
                                            end;elseif W==66 then
                                            N[m[F]]=N[Y[F]]==x[F];
                                        else
                                            N[Y[F]](N[M[F]],g[F]);
                                        end;
                                    else
                                        if W<62 then
                                            if W==61 then
                                                N[m[F]][N[M[F]]]=N[Y[F]];
                                            else
                                                N[M[F]]=P(N[m[F]],N[Y[F]]);
                                            end;
                                        else
                                            if W>=63 then
                                                if W~=64 then
                                                    local u,q,G=Y[F],x[F],g[F];
                                                    local YK,MK=P(q,4294967295),P(G,4294967295);
                                                    local G,HK,WK,mK=P(YK,65535),a(YK,16),P(MK,65535),a(MK,16);
                                                    q=P(G*WK+o(P(G*mK+HK*WK,65535),16),4294967295);
                                                    MK=nil;
                                                    repeat
                                                        YK=q%4294967296;
                                                        if YK~=YK then
                                                            MK=0;
                                                            break;
                                                        end;
                                                        MK=YK-YK%1;
                                                    until true;
                                                    N[u]=MK;
                                                else
                                                    N[m[F]]=a(N[M[F]],Y[F]);
                                                end;
                                            else
                                                F=N[m[F]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if W<50 then
                                    if W<45 then
                                        if W>=42 then
                                            if W<43 then
                                                N[Y[F]]=P(m[F],N[M[F]]);
                                            else
                                                if W~=44 then
                                                    F=if N[m[F]]<N[Y[F]]then F else M[F];
                                                else
                                                    N[Y[F]][N[M[F]]]=m[F];
                                                end;
                                            end;
                                        else
                                            if W~=41 then
                                                N[M[F]]=Y[F];
                                                N[m[F+1]]=x[F+1];
                                                F=F+1;
                                            else
                                                Z=M[F];
                                                N[Z],N[Z+1]=g[F],Y[F];
                                            end;
                                        end;
                                    else
                                        if W<47 then
                                            if W~=46 then
                                                Z=R[M[F]];
                                                N[m[F]]=Z[6][Z[5]][N[Y[F]]];
                                            else
                                                N[Y[F]](N[M[F]],N[m[F]]);
                                            end;
                                        else
                                            if W<48 then
                                                F=if Y[F]<=N[m[F]]then F else M[F];
                                            else
                                                if W~=49 then
                                                    N[m[F]]=N[Y[F]]<N[M[F]];
                                                else
                                                    local u,q,G=Y[F],M[F],N[m[F]];
                                                    local YK,MK=P(q,4294967295),P(G,4294967295);
                                                    local q,HK,WK,mK=P(YK,65535),a(YK,16),P(MK,65535),a(MK,16);
                                                    MK=P(q*WK+o(P(q*mK+HK*WK,65535),16),4294967295);
                                                    mK=nil;
                                                    repeat
                                                        G=MK%4294967296;
                                                        if G~=G then
                                                            mK=0;
                                                            break;
                                                        end;
                                                        mK=G-G%1;
                                                    until true;
                                                    N[u]=mK;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if W<55 then
                                        if W>=52 then
                                            if W<53 then
                                                N[M[F]]=N[m[F]]();
                                            else
                                                if W==54 then
                                                    F=if N[m[F]]~=Y[F]then M[F]else F;
                                                else
                                                    d=N[m[F]];
                                                end;
                                            end;
                                        else
                                            if W==51 then
                                                N[Y[F]]=M[F]*N[m[F]];
                                            else
                                                Z,Q=Y[F],N[m[F]];
                                                N[Z+1]=Q;
                                                N[Z]=Q[x[F]];
                                            end;
                                        end;
                                    else
                                        if W<57 then
                                            if W==56 then
                                                N[m[F]]=O;
                                            else
                                                O[g[F]]=x[F];
                                            end;
                                        else
                                            if W>=58 then
                                                if W==59 then
                                                    Q,Z=(c(m[F],(P(c(JK,(P(a(JK,29),7))),536870911)))),Y[F]+1;
                                                    for u=1,M[F],1 do
                                                        Q=P(c(Q,(o(Q,13))),536870911);
                                                        Q=c(Q,(a(Q,13)));
                                                        Q=P(c(Q,(o(Q,14))),536870911);
                                                        Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                        m[Z]=c(m[Z],(P(a(Q,7),127)));
                                                        M[Z]=c(M[Z],(P(a(Q,14),127)));
                                                        H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                        Z=Z+1;
                                                    end;
                                                    H[F]=76;
                                                else
                                                    N[m[F]]=N[M[F]]+X[F];
                                                end;
                                            else
                                                Z,Q,I=M[F],m[F],Y[F];
                                                k,f=Z+I-1,Z+Q;
                                                h=N[f];
                                                A=h.n;
                                                l=Q+A-1;
                                                h.n=l;
                                                r(h,1,A,Q,h);
                                                r(N,Z+1,f-1,1,h);
                                                K=D(N[Z](B(h,1,h.n)));
                                                r(K,1,I,Z,N);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if W>=120 then
                            if W<140 then
                                if W<130 then
                                    if W>=125 then
                                        if W<127 then
                                            if W~=126 then
                                                Z,Q,I=Y[F],m[F],M[F];
                                                k,f=N[Z],Z+Q;
                                                h=N[f];
                                                r(N,Z+1,f-1,I+1,k);
                                                r(h,1,h.n,I+Q,k);
                                            else
                                                F=N[m[F]];
                                            end;
                                        else
                                            if W<128 then
                                                N[M[F]][Y[F]]=N[m[F]];
                                            else
                                                if W==129 then
                                                    N[M[F]]=N[Y[F]]/m[F];
                                                else
                                                    N[Y[F]]=N[M[F]];
                                                    Z,Q,I=M[F+1],m[F+1],Y[F+1];
                                                    k,f,h=Z+I-1,Z+Q,D(N[Z](B(N,Z+1,Z+Q)));
                                                    r(h,1,I,Z,N);
                                                    F=F+1;
                                                end;
                                            end;
                                        end;
                                    else
                                        if W<122 then
                                            if W~=121 then
                                                N[m[F]]=O[M[F]];
                                            else
                                                N[M[F]]=N[Y[F]][g[F]];
                                            end;
                                        else
                                            if W>=123 then
                                                if W~=124 then
                                                    N[Y[F]]=N[M[F]]/N[m[F]];
                                                else
                                                    N[Y[F]]=N[m[F]](N[M[F]]);
                                                end;
                                            else
                                                Z,Q,I=M[F],m[F],Y[F];
                                                k,f,h=Z+I-1,Z+Q,D(N[Z](B(N,Z+1,Z+Q)));
                                                r(h,1,I,Z,N);
                                            end;
                                        end;
                                    end;
                                else
                                    if W<135 then
                                        if W>=132 then
                                            if W>=133 then
                                                if W==134 then
                                                    N[Y[F]][x[F]]=N[m[F]];
                                                else
                                                    Z=R[m[F]];
                                                    Z[6][Z[5]]=N[Y[F]];
                                                end;
                                            else
                                                N[Y[F]]=p[g[F]][x[F]];
                                            end;
                                        else
                                            if W==131 then
                                                N[Y[F]]=N[m[F]]<=N[M[F]];
                                            else
                                                Z,Q,I=M[F],m[F],Y[F];
                                                k=Z+Q;
                                                N[Z]=D(N[Z](B(N,Z+1,k)));
                                            end;
                                        end;
                                    else
                                        if W>=137 then
                                            if W<138 then
                                                F=m[F];
                                            else
                                                if W~=139 then
                                                    N[M[F]]=o(N[Y[F]],m[F]);
                                                else
                                                    N[m[F]]=x[F];
                                                    N[Y[F+1]]=N[M[F+1]];
                                                    F+=1;
                                                end;
                                            end;
                                        else
                                            if W==136 then
                                                N[m[F]]=b(N[Y[F]],x[F]);
                                            else
                                                N[Y[F]]=c(N[m[F]],N[M[F]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if W<150 then
                                    if W>=145 then
                                        if W<147 then
                                            if W~=146 then
                                                if j then
                                                    local l=Y[F];
                                                    local K=j[l];
                                                    if K then
                                                        K[6]=K;
                                                        K[4]=N[l];
                                                        K[5]=4;
                                                        j[l]=nil;
                                                    end;
                                                    K=M[F];
                                                    l=j[K];
                                                    if l then
                                                        l[6]=l;
                                                        l[4]=N[K];
                                                        l[5]=4;
                                                        j[K]=nil;
                                                    end;
                                                end;
                                            else
                                                N[Y[F]]=N[M[F]][m[F]];
                                                N[Y[F+1]]=N[M[F+1]][m[F+1]];
                                                N[Y[F+2]]=N[M[F+2]][m[F+2]];
                                                N[M[F+3]]=N[Y[F+3]]+N[m[F+3]];
                                                N[m[F+4]]=N[Y[F+4]]<=M[F+4];
                                                F+=4;
                                            end;
                                        else
                                            if W<148 then
                                                if j then
                                                    local l=Y[F];
                                                    local K=j[l];
                                                    if K then
                                                        K[6]=K;
                                                        K[4]=N[l];
                                                        K[5]=4;
                                                        j[l]=nil;
                                                    end;
                                                end;
                                            else
                                                if W==149 then
                                                    Z=R[m[F]];
                                                    Z[6][Z[5]][x[F]]=N[Y[F]];
                                                else
                                                    N[M[F]]=N[Y[F]]~=m[F];
                                                end;
                                            end;
                                        end;
                                    else
                                        if W>=142 then
                                            if W<143 then
                                                N[m[F]]=x[F]+X[F];
                                            else
                                                if W==144 then
                                                    local l,K,u=m[F],N[Y[F]],M[F];
                                                    local q,G=P(K,4294967295),P(u,4294967295);
                                                    local p,YK,MK,HK=P(q,65535),a(q,16),P(G,65535),a(G,16);
                                                    K=P(p*MK+o(P(p*HK+YK*MK,65535),16),4294967295);
                                                    YK=nil;
                                                    repeat
                                                        u=K%4294967296;
                                                        if u~=u then
                                                            YK=0;
                                                            break;
                                                        end;
                                                        YK=u-u%1;
                                                    until true;
                                                    N[l]=YK;
                                                else
                                                    Z=M[F];
                                                    N[Z],N[Z+1]=N[Y[F]],N[m[F]];
                                                end;
                                            end;
                                        else
                                            if W~=141 then
                                                N[m[F]](X[F],N[M[F]]);
                                            else
                                                Z=R[Y[F]];
                                                N[M[F]]=Z[6][Z[5]];
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=155 then
                                        if W>=158 then
                                            if W>=159 then
                                                if W==160 then
                                                    Q,Z=Y[F],m[F]+1;
                                                    for l=1,M[F],1 do
                                                        Q=P(c(Q,(o(Q,13))),536870911);
                                                        Q=c(Q,(a(Q,13)));
                                                        Q=P(c(Q,(o(Q,14))),536870911);
                                                        Y[Z]=c(Y[Z],(P(a(Q,0),127)));
                                                        m[Z]=c(m[Z],(P(a(Q,7),127)));
                                                        M[Z]=c(M[Z],(P(a(Q,14),127)));
                                                        H[Z]=c(H[Z],(P(a(Q,21),127)));
                                                        Z=Z+1;
                                                    end;
                                                    H[F]=76;
                                                else
                                                    N[Y[F]]=N[m[F]]==M[F];
                                                end;
                                            else
                                                F=if N[Y[F]]then m[F]else M[F];
                                            end;
                                        else
                                            if W<156 then
                                                Z=Y[F];
                                                N[Z],N[Z+1]=M[F],g[F];
                                            else
                                                if W==157 then
                                                    N[M[F]]=N[m[F]]*X[F];
                                                else
                                                    N[Y[F]]=N[M[F]]+m[F];
                                                end;
                                            end;
                                        end;
                                    else
                                        if W<152 then
                                            if W==151 then
                                                N[m[F]]=X[F]%N[M[F]];
                                            else
                                                N[M[F]]=b(X[F],N[m[F]]);
                                            end;elseif W<153 then
                                            N[M[F]]=N[Y[F]]+N[m[F]];elseif W~=154 then
                                            local l,K,u=Y[F],N[m[F]],N[M[F]];
                                            local q,G=P(K,4294967295),P(u,4294967295);
                                            local p,YK,MK,HK=P(q,65535),a(q,16),P(G,65535),a(G,16);
                                            K=P(p*MK+o(P(p*HK+YK*MK,65535),16),4294967295);
                                            u=nil;
                                            repeat
                                                YK=K%4294967296;
                                                if YK~=YK then
                                                    u=0;
                                                    break;
                                                end;
                                                u=YK-YK%1;
                                            until true;
                                            N[l]=u;
                                        else
                                            N[M[F]][N[m[F]]]=X[F];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W<100 then
                                if W<90 then
                                    if W<85 then
                                        if W<82 then
                                            if W~=81 then
                                                F=if M[F]<N[Y[F]]then F else m[F];
                                            else
                                                N[Y[F]]=b(N[M[F]],m[F]);
                                            end;
                                        else
                                            if W<83 then
                                                N[m[F]]=not N[M[F]];
                                            else
                                                if W==84 then
                                                    Z=m[F];
                                                    local l,K=C();
                                                    if l then
                                                        N[Z]=K;
                                                        F=M[F];
                                                    else
                                                        F=Y[F];
                                                    end;
                                                    Q,I=l,K;
                                                else
                                                    N[Y[F]]=N[M[F]](g[F]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if W>=87 then
                                            if W>=88 then
                                                if W==89 then
                                                    F=if N[Y[F]]then m[F]else M[F];
                                                else
                                                    N[m[F]](X[F],x[F]);
                                                    N[M[F+1]]=Y[F+1];
                                                    N[M[F+2]]();
                                                    N[M[F+3]]=Y[F+3];
                                                    F+=3;
                                                end;
                                            else
                                                local l,K=Y[F];
                                                local u,q=g[F],x[F];
                                                local G=q[-1];
                                                if G then
                                                    local p=#G/3;
                                                    if p>0 then
                                                        K={};
                                                        local YK,MK=j,T;
                                                        for HK=1,p,1 do
                                                            local p=(HK-1)*3;
                                                            local WK,mK=G[p+1],G[p+3];
                                                            if WK==0 then
                                                                YK=YK or{};
                                                                local FK=YK[mK];
                                                                if FK then
                                                                 else
                                                                    FK={[6]=N,[5]=mK};
                                                                    YK[mK]=FK;
                                                                end;
                                                                K[HK]=FK;
                                                            else
                                                                if WK==1 then
                                                                    K[HK]=N[mK];
                                                                else
                                                                    if WK==3 then
                                                                        K[HK]=R[mK];
                                                                    else
                                                                        if WK==2 then
                                                                            MK=MK or{};
                                                                            local WK=MK[mK];
                                                                            if WK then
                                                                             else
                                                                                WK={[5]=mK,[4]=G[p+2],[6]=N};
                                                                                MK[mK]=WK;
                                                                            end;
                                                                            K[HK]=WK;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        j,T=YK,MK;
                                                    else
                                                    end;
                                                else
                                                end;
                                                G=q[0];
                                                q[G]=K;
                                                local K=u(B(q,1,q[-2]));
                                                q[G]=nil;
                                                N[l]=K;
                                            end;
                                        else
                                            if W~=86 then
                                                N[Y[F]]=d;
                                            else
                                                N[m[F]]=N[Y[F]]*N[M[F]];
                                            end;
                                        end;
                                    end;
                                else
                                    if W<95 then
                                        if W<92 then
                                            if W~=91 then
                                                N[m[F]]=Y[F]+N[M[F]];
                                            else
                                                N[m[F]](X[F],x[F]);
                                                Z=R[Y[F+1]];
                                                Z[6][Z[5]]=g[F+1];
                                                Z=R[Y[F+2]];
                                                N[M[F+2]]=Z[6][Z[5]];
                                                N[M[F+3]]();
                                                F=F+3;
                                            end;
                                        else
                                            if W>=93 then
                                                if W~=94 then
                                                    N[Y[F]]=N[M[F]]-N[m[F]];
                                                else
                                                    N[Y[F]](N[m[F]],B(N[M[F]],1,N[M[F]].n));
                                                end;
                                            else
                                                N[M[F]]=N[m[F]][N[Y[F]]];
                                            end;
                                        end;
                                    else
                                        if W>=97 then
                                            if W<98 then
                                                N[Y[F]]=N[M[F]];
                                            else
                                                if W~=99 then
                                                    Z=R[M[F]];
                                                    Z[6][Z[5]][N[m[F]]]=Y[F];
                                                else
                                                    Z=Y[F];
                                                    N[Z],N[Z+1]=x[F],g[F];
                                                end;
                                            end;
                                        else
                                            if W==96 then
                                                N[M[F]]=U(Y[F]);
                                            else
                                                local l,K,u=M[F],g[F],N[Y[F]];
                                                local q,G=P(K,4294967295),P(u,4294967295);
                                                local K,p,YK,MK=P(q,65535),a(q,16),P(G,65535),a(G,16);
                                                u=P(K*YK+o(P(K*MK+p*YK,65535),16),4294967295);
                                                YK=nil;
                                                repeat
                                                    MK=u%4294967296;
                                                    if MK~=MK then
                                                        YK=0;
                                                        break;
                                                    end;
                                                    YK=MK-MK%1;
                                                until true;
                                                N[l]=YK;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if W>=110 then
                                    if W<115 then
                                        if W>=112 then
                                            if W<113 then
                                                N[m[F]]=c(N[M[F]],X[F]);elseif W~=114 then
                                                N[M[F]]=N[m[F]](B(N[Y[F]],1,N[Y[F]].n));
                                            else
                                                N[M[F]][g[F]]=X[F];
                                            end;
                                        else
                                            if W~=111 then
                                                O[Y[F]]=N[M[F]];
                                            else
                                                Z=Y[F];
                                                local l,K,u=C();
                                                if l then
                                                    N[Z]=K;
                                                    N[Z+1]=u;
                                                    F=M[F];
                                                else
                                                    F=m[F];
                                                end;
                                                Q,I,k=l,K,u;
                                            end;
                                        end;
                                    else
                                        if W>=117 then
                                            if W<118 then
                                                C+=_;
                                                Z=if _<=0 then C>=e else C<=e;
                                                if Z then
                                                    N[M[F]]=C;
                                                    F=Y[F];
                                                else
                                                    F=m[F];
                                                end;
                                            else
                                                if W==119 then
                                                    N[Y[F]]=c(x[F],g[F]);
                                                else
                                                    N[M[F]]=OK(N[m[F]]);
                                                end;
                                            end;
                                        else
                                            if W==116 then
                                                i=S;
                                                S,Z,Q={[8]=C,[6]=s,[5]=e,[7]=_,[9]=i},m[F],v(y);
                                                Q(O,N[Z],N[Z+1],N[Z+2]);
                                                s=M[F];
                                                F,C=Y[F],Q;
                                            else
                                                N[M[F]]=Y[F];
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=105 then
                                        if W<107 then
                                            if W~=106 then
                                                N[m[F]][M[F]]=X[F];
                                            else
                                                N[m[F]]=b(M[F],N[Y[F]]);
                                            end;elseif W<108 then
                                            N[M[F]]=P(N[m[F]],Y[F]);elseif W~=109 then
                                            N[Y[F]]=N[M[F]]<m[F];
                                        else
                                            N[Y[F]]=c(N[m[F]],M[F]);
                                        end;
                                    else
                                        if W>=102 then
                                            if W<103 then
                                                JK=N[m[F]];
                                            else
                                                if W~=104 then
                                                    N[Y[F]][g[F]]=M[F];
                                                else
                                                    Z,Q,I=M[F],m[F],Y[F];
                                                    k=Z+Q;
                                                    f=N[k];
                                                    h=f.n;
                                                    A=Q+h-1;
                                                    f.n=A;
                                                    r(f,1,h,Q,f);
                                                    r(N,Z+1,k-1,1,f);
                                                    N[Z]=D(N[Z](B(f,1,f.n)));
                                                end;
                                            end;
                                        else
                                            if W==101 then
                                                if j then
                                                    for W in V,j,nil do
                                                        local g=j[W];
                                                        if g then
                                                            g[6]=g;
                                                            g[4]=N[W];
                                                            g[5]=4;
                                                            j[W]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if T then
                                                    for W,g in V,T,nil do
                                                        local i=g[4];
                                                        if T then
                                                            g=T[W];
                                                            if g then
                                                                local l,K=W+i-1,U(i);
                                                                r(N,W,l,1,K);
                                                                g[6]=K;
                                                                g[5]=1;
                                                                T[W]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                local W,g,i=Y[F],c(m[F],(P(c(JK,(P(a(JK,29),7))),536870911))),z[6];
                                                local l=c(i[W],193813133);
                                                i[W]=l;
                                                W,i=z[5],l+1;
                                                l=w(W,i);
                                                local z,K;
                                                if l<128 then
                                                    z,K=l,i+1;
                                                else
                                                    local u=w(W,i+1);
                                                    if u<128 then
                                                        z,K=(l-128)*128+u,i+2;
                                                    else
                                                        local q=w(W,i+2);
                                                        if q<128 then
                                                            z,K=l-128+(u-128)*16384+q*128,i+3;
                                                        else
                                                            local G=w(W,i+3);
                                                            z,K=(l-128)*16384+(u-128)*128+(q-128)*2097152+G%128+(G-G%128)*2097152,i+4;
                                                        end;
                                                    end;
                                                end;
                                                l,i=g*16843009,K+z;
                                                local u=i-z%4;
                                                for z=K,u-1,4 do
                                                    L(W,z,(c(t(W,z),l)));
                                                end;
                                                for z=u,i-1,1 do
                                                    E(W,z,(c(w(W,z),g)));
                                                end;
                                                Y[F]=132;
                                                m[F]=7;
                                                M[F]=167;
                                                H[F]=76;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    F=F+1;
                end;
            else
            end;
            if n==122 then
                while true do
                    local W=m[F];
                    if W<39 then
                        if W<19 then
                            if W<9 then
                                if W<4 then
                                    if W<2 then
                                        if W~=1 then
                                            Z=R[Y[F]];
                                            N[M[F]]=Z[6][Z[5]][N[H[F]]];
                                        else
                                            N[M[F]]=c(N[H[F]],X[F]);
                                        end;
                                    else
                                        if W~=3 then
                                            N[Y[F]]=N[M[F]]*H[F];
                                        else
                                            if j then
                                                for g in V,j,nil do
                                                    local z=j[g];
                                                    if z then
                                                        z[6]=z;
                                                        z[4]=N[g];
                                                        z[5]=4;
                                                        j[g]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for g,z in V,T,nil do
                                                    local i=z[4];
                                                    if T then
                                                        z=T[g];
                                                        if z then
                                                            local l=U(i);
                                                            r(N,g,g+i-1,1,l);
                                                            z[6]=l;
                                                            z[5]=1;
                                                            T[g]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return N[Y[F]];
                                        end;
                                    end;
                                else
                                    if W>=6 then
                                        if W>=7 then
                                            if W==8 then
                                                Q,Z=Y[F],M[F]+1;
                                                for g=1,H[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    M[Z]=c(M[Z],(P(a(Q,0),127)));
                                                    Y[Z]=c(Y[Z],(P(a(Q,7),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                m[F]=43;
                                            else
                                                Z=R[M[F]];
                                                N[Y[F]]=Z[6][Z[5]];
                                            end;
                                        else
                                            N[M[F]]=N[Y[F]]<H[F];
                                        end;
                                    else
                                        if W~=5 then
                                            N[H[F]]=N[M[F]]~=Y[F];
                                        else
                                            F=if N[M[F]]then H[F]else Y[F];
                                        end;
                                    end;
                                end;
                            else
                                if W>=14 then
                                    if W>=16 then
                                        if W<17 then
                                            local g,z,i=Y[F],M[F],N[H[F]];
                                            local l,K=P(z,4294967295),P(i,4294967295);
                                            local z,n,u,q=P(l,65535),a(l,16),P(K,65535),a(K,16);
                                            K=P(z*u+o(P(z*q+n*u,65535),16),4294967295);
                                            z=nil;
                                            repeat
                                                i=K%4294967296;
                                                if i~=i then
                                                    z=0;
                                                    break;
                                                end;
                                                z=i-i%1;
                                            until true;
                                            N[g]=z;
                                        else
                                            if W~=18 then
                                                N[Y[F]][N[M[F]]]=N[H[F]];
                                            else
                                                F=if N[Y[F]]<M[F]then F else H[F];
                                            end;
                                        end;
                                    else
                                        if W==15 then
                                            F=if Y[F]<N[M[F]]then F else H[F];
                                        else
                                            local g,z,i=Y[F],N[H[F]];
                                            repeat
                                                local l=z%4294967296;
                                                if l~=l then
                                                    i=0;
                                                    break;
                                                end;
                                                i=l-l%1;
                                            until true;
                                            N[g]=i;
                                        end;
                                    end;
                                else
                                    if W>=11 then
                                        if W>=12 then
                                            if W==13 then
                                                N[M[F]]=N[Y[F]]-H[F];
                                            else
                                                F=M[F];
                                            end;
                                        else
                                            N[M[F]]=R[H[F]];
                                        end;
                                    else
                                        if W==10 then
                                            Z=R[Y[F]];
                                            Z[6][Z[5]]=N[M[F]];
                                        else
                                            N[H[F]]=JK;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if W<29 then
                                if W>=24 then
                                    if W<26 then
                                        if W==25 then
                                            N[H[F]]=P(N[M[F]],X[F]);
                                        else
                                            F=N[M[F]];
                                        end;
                                    else
                                        if W>=27 then
                                            if W==28 then
                                                F=if N[M[F]]~=Y[F]then H[F]else F;
                                            else
                                                Q,Z=(c(Y[F],(P(c(JK,(P(a(JK,29),7))),536870911)))),M[F]+1;
                                                for g=1,H[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    M[Z]=c(M[Z],(P(a(Q,0),127)));
                                                    Y[Z]=c(Y[Z],(P(a(Q,7),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                m[F]=43;
                                            end;
                                        else
                                            for g=H[F],Y[F],1 do
                                                N[g]=nil;
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=21 then
                                        if W>=22 then
                                            if W~=23 then
                                                Z,Q,I,k=c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),H[F],M[F],Y[F];
                                                f=I<2097152 and 7 or 14;
                                                h,A=P(I,o(1,f)-1),a(I,f);
                                                H[F]=c(Q,101,(P(a(Z,14),127)));
                                                m[F]=c(A,15,(P(a(Z,21),127)));
                                                Y[F]=c(k,4,(P(a(Z,7),127)));
                                                M[F]=c(h,121,(P(Z,127)));
                                                F=F-1;
                                            else
                                                Z=R[Y[F]];
                                                Z[6][Z[5]]=x[F];
                                            end;
                                        else
                                            N[M[F]]=c(N[Y[F]],N[H[F]]);
                                        end;
                                    else
                                        if W==20 then
                                            JK=N[Y[F]];
                                        else
                                            if j then
                                                for g in V,j,nil do
                                                    local z=j[g];
                                                    if z then
                                                        z[6]=z;
                                                        z[4]=N[g];
                                                        z[5]=4;
                                                        j[g]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for g,z in V,T,nil do
                                                    local i=z[4];
                                                    if T then
                                                        z=T[g];
                                                        if z then
                                                            local l=U(i);
                                                            r(N,g,g+i-1,1,l);
                                                            z[6]=l;
                                                            z[5]=1;
                                                            T[g]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return N[Y[F]],N[M[F]];
                                        end;
                                    end;
                                end;
                            else
                                if W<34 then
                                    if W>=31 then
                                        if W>=32 then
                                            if W~=33 then
                                                N[M[F]]=b(N[Y[F]],N[H[F]]);
                                            else
                                                N[M[F]]=N[H[F]]%Y[F];
                                            end;
                                        else
                                            if j then
                                                for g in V,j,nil do
                                                    local z=j[g];
                                                    if z then
                                                        z[6]=z;
                                                        z[4]=N[g];
                                                        z[5]=4;
                                                        j[g]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for g,z in V,T,nil do
                                                    local i=z[4];
                                                    if T then
                                                        z=T[g];
                                                        if z then
                                                            local l,K=g+i,U(i);
                                                            r(N,g,l-1,1,K);
                                                            z[6]=K;
                                                            z[5]=1;
                                                            T[g]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return B(N[Y[F]],1,N[Y[F]].n);
                                        end;elseif W==30 then
                                        N[Y[F]]=N[H[F]]+x[F];
                                    else
                                        N[H[F]]=N[Y[F]]<=M[F];
                                    end;
                                else
                                    if W<36 then
                                        if W==35 then
                                            N[Y[F]]=N[M[F]];
                                        else
                                            F=if N[Y[F]]then H[F]else M[F];
                                        end;
                                    else
                                        if W>=37 then
                                            if W==38 then
                                                N[Y[F]]=N[M[F]]+H[F];
                                            else
                                                Q,Z=(c(Y[F],(P(c(d,(P(a(d,29),7))),536870911)))),M[F]+1;
                                                for g=1,H[F],1 do
                                                    Q=P(c(Q,(o(Q,13))),536870911);
                                                    Q=c(Q,(a(Q,13)));
                                                    Q=P(c(Q,(o(Q,14))),536870911);
                                                    M[Z]=c(M[Z],(P(a(Q,0),127)));
                                                    Y[Z]=c(Y[Z],(P(a(Q,7),127)));
                                                    H[Z]=c(H[Z],(P(a(Q,14),127)));
                                                    m[Z]=c(m[Z],(P(a(Q,21),127)));
                                                    Z=Z+1;
                                                end;
                                                m[F]=43;
                                            end;
                                        else
                                            N[M[F]]=N[H[F]](N[Y[F]]);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if W<58 then
                            if W<48 then
                                if W<43 then
                                    if W>=41 then
                                        if W~=42 then
                                            N[H[F]]=N[Y[F]]-x[F];
                                        else
                                            N[H[F]]=N[M[F]]==Y[F];
                                        end;
                                    else
                                        if W~=40 then
                                            if j then
                                                for g in V,j,nil do
                                                    local z=j[g];
                                                    if z then
                                                        z[6]=z;
                                                        z[4]=N[g];
                                                        z[5]=4;
                                                        j[g]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for g,z in V,T,nil do
                                                    local i=z[4];
                                                    if T then
                                                        z=T[g];
                                                        if z then
                                                            local l,K=g+i-1,U(i);
                                                            r(N,g,l,1,K);
                                                            z[6]=K;
                                                            z[5]=1;
                                                            T[g]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        else
                                            Z=Y[F];
                                            Q,I,k=N[Z],N[Z+1],N[Z+2];
                                            N[Z]=Q(I,k);
                                        end;
                                    end;
                                else
                                    if W>=45 then
                                        if W<46 then
                                            Z,Q,I,k=H[F],Y[F],c(JK,P(a(JK,14),262143),(P(a(JK,28),15))),M[F];
                                            f=Z<16384 and 7 or(Z<2097152 and 14 or 21);
                                            h,A=P(Z,o(1,f)-1),a(Z,f);
                                            H[F]=c(h,125,(P(a(I,14),127)));
                                            M[F]=c(k,112,(P(I,127)));
                                            Y[F]=c(Q,113,(P(a(I,7),127)));
                                            m[F]=c(A,104,(P(a(I,21),127)));
                                            F=F-1;
                                        else
                                            if W==47 then
                                                O[Y[F]]=N[M[F]];
                                            else
                                                Z=M[F];
                                                Q,I,k,f=N[Z],N[Z+1],N[Z+2],N[Z+3];
                                                N[Z]=Q(I,k,f);
                                            end;
                                        end;
                                    else
                                        if not(W~=44)then
                                            local m,g,z=H[F],N[M[F]],Y[F];
                                            local i,l=P(g,4294967295),P(z,4294967295);
                                            local A,K,n,R=P(i,65535),a(i,16),P(l,65535),a(l,16);
                                            g=P(A*n+o(P(A*R+K*n,65535),16),4294967295);
                                            n=nil;
                                            repeat
                                                z=g%4294967296;
                                                if z~=z then
                                                    n=0;
                                                    break;
                                                end;
                                                n=z-z%1;
                                            until true;
                                            N[m]=n;
                                        end;
                                    end;
                                end;
                            else
                                if W<53 then
                                    if W<50 then
                                        if W~=49 then
                                            N[M[F]]=N[Y[F]][N[H[F]]];
                                        else
                                            N[Y[F]]=O[M[F]];
                                        end;
                                    else
                                        if W<51 then
                                            if j then
                                                local m=H[F];
                                                local g=j[m];
                                                if g then
                                                    g[6]=g;
                                                    g[4]=N[m];
                                                    g[5]=4;
                                                    j[m]=nil;
                                                end;
                                            end;
                                        else
                                            if W~=52 then
                                                N[M[F]]=O;
                                            else
                                                Z=H[F];
                                                N[Z],N[Z+1]=N[M[F]],N[Y[F]];
                                            end;
                                        end;
                                    end;
                                else
                                    if W>=55 then
                                        if W<56 then
                                            O[x[F]]=N[Y[F]];elseif W~=57 then
                                            N[M[F]]=d;
                                        else
                                            N[H[F]]=N[M[F]]//Y[F];
                                        end;elseif W==54 then
                                        N[Y[F]]=O[J[F]];
                                    else
                                        N[M[F]]=H[F]*N[Y[F]];
                                    end;
                                end;
                            end;
                        else
                            if W<68 then
                                if W<63 then
                                    if W<60 then
                                        if W~=59 then
                                            N[Y[F]]=N[H[F]]+N[M[F]];
                                        else
                                            d=N[Y[F]];
                                        end;
                                    else
                                        if W<61 then
                                            C+=_;
                                            Z=if _<=0 then C>=e else C<=e;
                                            if Z then
                                                N[H[F]]=C;
                                                F=M[F];
                                            else
                                                F=Y[F];
                                            end;
                                        else
                                            if W==62 then
                                                if j then
                                                    for O in V,j,nil do
                                                        local m=j[O];
                                                        if m then
                                                            m[6]=m;
                                                            m[4]=N[O];
                                                            m[5]=4;
                                                            j[O]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if T then
                                                    for O,m in V,T,nil do
                                                        local g=m[4];
                                                        if T then
                                                            m=T[O];
                                                            if m then
                                                                local z,i=O+g,U(g);
                                                                r(N,O,z-1,1,i);
                                                                m[6]=i;
                                                                m[5]=1;
                                                                T[O]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return N[H[F]](B(N[M[F]],1,N[M[F]].n));
                                            else
                                                N[Y[F]]();
                                            end;
                                        end;
                                    end;
                                else
                                    if W<65 then
                                        if W==64 then
                                            S,Z={[8]=C,[6]=s,[5]=e,[7]=_,[9]=S},M[F];
                                            _,e=N[Z+2]+0,N[Z+1]+0;
                                            C=N[Z]-_;
                                            F=Y[F];
                                        else
                                            N[Y[F]]=N[H[F]]-N[M[F]];
                                        end;
                                    else
                                        if W<66 then
                                            N[M[F]]=c(N[Y[F]],H[F]);elseif W~=67 then
                                            N[M[F]]=not N[H[F]];
                                        else
                                            N[M[F]](J[F],X[F]);
                                        end;
                                    end;
                                end;
                            else
                                if W<73 then
                                    if W<70 then
                                        if W~=69 then
                                            if j then
                                                for O in V,j,nil do
                                                    local J=j[O];
                                                    if J then
                                                        J[6]=J;
                                                        J[4]=N[O];
                                                        J[5]=4;
                                                        j[O]=nil;
                                                    end;
                                                end;
                                            end;
                                            if T then
                                                for O,J in V,T,nil do
                                                    local m=J[4];
                                                    if T then
                                                        J=T[O];
                                                        if J then
                                                            local X=U(m);
                                                            r(N,O,O+m-1,1,X);
                                                            J[6]=X;
                                                            J[5]=1;
                                                            T[O]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return x[F];
                                        else
                                            N[Y[F]]=M[F];
                                        end;elseif W>=71 then
                                        if W~=72 then
                                            N[H[F]]=x[F];
                                        else
                                            N[Y[F]]=N[H[F]]//N[M[F]];
                                        end;
                                    else
                                        N[M[F]]=H[F]+N[Y[F]];
                                    end;
                                else
                                    if W>=75 then
                                        if W>=76 then
                                            if W==77 then
                                                Z,Q,I=H[F],Y[F],M[F];
                                                k,f,h=Z+I-1,Z+Q,D(N[Z](B(N,Z+1,Z+Q)));
                                                r(h,1,I,Z,N);
                                            else
                                                local O,J,m=M[F],N[H[F]],N[Y[F]];
                                                local X,g=P(J,4294967295),P(m,4294967295);
                                                local J,m,z,x=P(X,65535),a(X,16),P(g,65535),a(g,16);
                                                X=P(J*z+o(P(J*x+m*z,65535),16),4294967295);
                                                z=nil;
                                                repeat
                                                    g=X%4294967296;
                                                    if g~=g then
                                                        z=0;
                                                        break;
                                                    end;
                                                    z=g-g%1;
                                                until true;
                                                N[O]=z;
                                            end;
                                        else
                                            C,e=S[8],S[5];
                                            _,s,S=S[7],S[6],S[9];
                                        end;
                                    else
                                        if W==74 then
                                            F=if N[H[F]]<=Y[F]then F else M[F];
                                        else
                                            N[Y[F]]=P(N[M[F]],N[H[F]]);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    F=F+1;
                end;
            end;
        end;
    end;
end,_=function(O,...)
    return(...)[...];
end,u=function(O)
    return true,13,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[64]=buffer.create,[120]=function(O,O,O,O,O)
    return function(O,J,J)
        local J=O[1];
        local Y=O[2];
        local M=O[3];
        return function()
            local O=1;
            while true do
                if O<=0 then
                    return;
                else
                    J[6][J[5]]=true;
                    Y[6][Y[5]]=Y[6][Y[5]]-Y[6][Y[5]]%2+1;
                    M[6][M[5]]=(933525*M[6][M[5]]+239824231)%268435456;
                    M[6][M[5]],O=(334293*M[6][M[5]]+210406833)%268435456,0;
                end;
            end;
        end;
    end;
end,M=function(O,J,Y,M,H,W,m)
    if m<=15 then
        local m,F,X=O[71](W,3),16384*(J-128),(Y-128)*128;
        return 22,W,(M-128)*2097152+(m%128+2097152*(m-m%128))+F+X,4;
    else
        return 101,W+128*(H-128),J,Y+2;
    end;
end,Z7=function(O,J,Y,M,H,W,m,F,X,g)
    if F<=98 then
        local z=O[71](g,2+M);
        return z<128 and 16 or 112,M,X,z,J;elseif F<=99 then
        local F=O[71](m,M+3);
        local g,z,x,i,k=(J-128)*16384,128*(Y-128),2097152*(W-128),F%128,F%128;
        local Y=2097152*(F-k);
        k=x+i+(g+(Y+z));
        return 41,4+M,X,H,k;
    else
        local Y=O[71](m,M+3);
        local O,W,m,F=(X-128)*16384,128*(H-128),(J-128)*2097152,Y%128;
        local X=(Y-Y%128)*2097152+m+(W+(F+O));
        return 163,4+M,X,H,J;
    end;
end,To=function(O,J,Y,M,H,W,m,F)
    if M<=24 then
        local X=O[71](H,3+F);
        local g,z,x,i,k=(J-128)*16384,(m-128)*128,2097152*(W-128),X%128,X%128;
        local W=2097152*(X-k);
        k=z+(x+i+W)+g;
        return 13,F+4,Y,k;elseif M<=25 then
        local M=O[71](H,F+3);
        local W,X,g,z,x=16384*(Y-128),128*(J-128),2097152*(m-128),M%128,M%128;
        local Y=2097152*(M-x);
        M=g+(W+z+X+Y);
        return 31,F+4,M,J;
    else
        local Y=O[71](H,2+F);
        return 128<=Y and 9 or 0,F,Y,J;
    end;
end,[40]=UDim2.new,b7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if m<=68 then
        if m<=67 then
            local x=O[71](X,1+z);
            return x<128 and 94 or 126,g,M,x,J;
        else
            return Y<194 and 78 or 115,g,M,F,J;
        end;elseif m<=69 then
        return 93,g,M,F,J+1;elseif m<=70 then
        local O,Y=H-1,1+0;
        local m=W-Y;
        return 148,{O+0,m,Y,nil,g},M,F,J;
    else
        local O,Y=F-128,(X-128)*16384;
        local W,m=M*128+(Y+O),3+H;
        return 170,g,W,F,J;
    end;
end,zo=function(O,J,Y,M,H,W,m,F,X)
    if X<=5 then
        if X<=4 then
            local g=O[71](H,F+1);
            return 1,128>g and 2 or 21,F,m,Y,g;
        else
            local O=Y-128+(16384*(M-128)+J*128);
            return 1,31,F+3,m,O,J;
        end;elseif X<=6 then
        local O=W+128*(m-128);
        return 1,33,F+2,O,Y,J;elseif X<=7 then
        return 1,33,1+F,m,Y,J;
    else
        return 2;
    end;
end,Po=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if m<=178 then
        local k=M-128;
        local h=(X-128)*16384+128*F+k;
        return 53,W,3+i,h,g,z;elseif m<=179 then
        local m,F=O[95](z*3),1+0;
        return 145,{F,nil,1-F,z+0,W},i,M,g,m;
    else
        O[80](x,Y,(O[57](H,O[92](J,i+Y),O.Uo[g])));
        return 9,W,i,M,O.go[g],z;
    end;
end,K7=function(O,J,Y,M,H,W,m,F,X,g)
    if H<=125 then
        if H<=123 then
            return 88,F[1],M,W,Y,g,m;elseif H<=124 then
            return m>146 and 33 or 161,F,M,W,Y,g,m;
        else
            return 26,F[3],M,W,Y,g,m;
        end;elseif H<=126 then
        local z=O[71](g,M+2);
        return z>=128 and 13 or 104,F,M,W,Y,g,z;elseif H<=127 then
        local Y,H=0,M[5];
        local z,x=O[71](H,J),1+J;
        if z<=68 then
            return 102,F,Y,H,z,g,m;
        else
            return 139,F,M,W,Y,H,z;
        end;
    else
        local Y=O[71](X,J);
        return 128>Y and 171 or 22,F,M,W,Y,g,m;
    end;
end,[18]=buffer.writeu16,uo=function(O,J,Y,M,H,W,m,F,X,g,...)
    if F then
        if m<=18 then
            local F,z,x=M[3],M[2],M[5];
            local i,k=F+z,z<=0;
            F,z=i>=x,i<=x;
            x=k and F or not k and z;
            M[3]=i;
            if x then
                return 29,M,H,W,J,g,i,Y;
            else
                return 12,M,H,W,J,g,X,Y;
            end;
        else
            local F=1+0;
            local z=0-F;
            return 17,{255+0,nil,M,F,z},229,171,J,g,X,Y;
        end;elseif m<=20 then
        local m=M[3];
        O.H=...;
        local F,z,x=O.H,O[94],{};
        local i,k=O[71](F,z),z+1;
        x[4]=0~=i;
        i=O[71](F,k);
        return i>=128 and 11 or 7,m,F,x,k,i,X,Y;
    else
        local Y=O[71](H,2+J);
        return 128<=Y and 24 or 32,M,H,W,J,g,X,Y;
    end;
end,[27]=function(O,O,O,O)
    return function(O,O,O,O,J)
        local J=O[1];
        local Y=O[2];
        return function()
            local O=1;
            while true do
                if O<=0 then
                    return;
                else
                    J[6][J[5]]=J[6][J[5]]-J[6][J[5]]%2+1;
                    Y[6][Y[5]]=(148787*Y[6][Y[5]]+177592691)%268435456;
                    Y[6][Y[5]],O=(921287*Y[6][Y[5]]+118120593)%268435456,0;
                end;
            end;
        end;
    end;
end,R=function(O,J,Y,M,H,W,m,F,X,g,z)
    if M<=123 then
        if M<=122 then
            local x=O[71](g,1+F);
            return 128<=x and 33 or 37,X,x,J,F,Y,W,z;
        else
            local x=O[71](g,F+2);
            return x<128 and 42 or 61,X,m,J,F,Y,W,x;
        end;elseif M<=124 then
        local g=J-128;
        return 86,X,m,(H-128)*16384+(g+128*Y),3+F,Y,W,z;elseif M<=125 then
        local M=Y-13732;
        local H,g,x=O[95](M),O[95](M),1+0;
        local O=1-x;
        return 133,{x,X,M+0,nil,O},m,J,F,H,g,z;
    else
        return 105,X,m,J,F+1,Y,W,z;
    end;
end,[127]=Vector3.new,[8]=buffer.readi8,[16]=string.pack,[66]=coroutine.close,[107]=bit32.bnot,A7=function(O,J,Y,M,H,W,m)
    if m<=50 then
        return M>194 and 25 or 68,Y,H;elseif m<=51 then
        local M=O[71](J,1);
        return 128<=M and 97 or 15,Y,M;
    else
        local J=1+H;
        local Y=O[71](W,J);
        return 128<=Y and 48 or 30,J,Y;
    end;
end,[87]=buffer.writebits,[47]=table.move,Y=function(O,J,Y,M,H,W,m,F,X,g)
    if m<=107 then
        if m<=106 then
            local z=Y+(H-128)*128;
            return 56,F,M,g+2,X,z;
        else
            local Y=O[71](F,M+3);
            local z,x,i,k=(g-128)*16384,128*(W-128),2097152*(J-128),Y%128;
            local J=x+(2097152*(Y-Y%128)+k)+(i+z);
            return 160,F,4+M,J,X,H;
        end;elseif m<=108 then
        local J=O[71](F,g+2);
        return J>=128 and 60 or 89,F,M,g,J,H;elseif m<=109 then
        return 143,128*(W-128)+F,2+M,g,X,H;
    else
        return 160,F,1+M,g,X,H;
    end;
end,s7=function(O,J,Y,M,H,W,m)
    if M<=140 then
        return m~=8 and 63 or 86,Y,W;elseif M<=141 then
        return m~=47 and 152 or 43,Y,W;
    else
        local M=O[71](H,Y+3);
        local O,H,F,X=(W-128)*16384,128*(m-128),(J-128)*2097152,M%128;
        local J=O+((M-M%128)*2097152+H+X+F);
        return 129,4+Y,J;
    end;
end,[110]=buffer.readf64,C7=function(O,J,Y,M,H,W,m,F)
    if H<=81 then
        local X=O[71](F,1+W);
        return 128<=X and 144 or 60,J,Y,W,X;elseif H<=82 then
        local O=m[W];
        if O then
            return 88,J,Y,O,M;
        else
            return 35,J,Y,W,M;
        end;
    else
        local O,H=J-128,16384*(Y-128);
        return 24,H+(128*W+O),3,W,M;
    end;
end,r=function(O,J,Y,M,H,W,m,F,X,g,z)
    if g<=97 then
        if g<=96 then
            M[H]=J;
            return 98,X,H,W,Y;
        else
            local J=O[71](F,z+1);
            return J<128 and 25 or 108,X,H,J,Y;
        end;elseif g<=98 then
        local J,M,x=m[3],m[1],m[5];
        local i,k=J+M,M<=0;
        J,M=i>=x,i<=x;
        x=k and J or not k and M;
        m[3]=i;
        if x then
            return 144,X,i,W,Y;
        else
            return 12,X,H,W,Y;
        end;elseif g<=99 then
        local J=O[71](F,z);
        return 128<=J and 81 or 54,X,H,W,J;
    else
        local J=O[71](F,z+2);
        return J<128 and 124 or 68,J,H,W,Y;
    end;
end,[61]=function(O,O,O,O)
    return function(O)
        local J=O[1];
        local Y=O[2];
        local M=O[3];
        local H=O[4];
        local W=O[5];
        return function()
            local O=0;
            while true do
                if O<=0 then
                    J[6][J[5]]=true;
                    local J=Y[6][Y[5]][nil];
                    M[6][M[5]](155649034,4);
                    H[6][H[5]]=361130987;
                    W[6][W[5]]();
                    O=1;
                else
                    return;
                end;
            end;
        end;
    end;
end,[26]=select,m={},N=function(O,O,J,Y,M,H,W,m,F,X,g,z)
    if z<=6 then
        if z<=5 then
            return 114,H,F,1+J,m,g,Y;
        else
            local x=128*(g-128)+M;
            return 21,H,2+F,J,m,x,Y;
        end;elseif z<=7 then
        local M=(m-128)*128+X;
        return 128,H,F+2,J,M,g,Y;elseif z<=8 then
        local M=128*(Y-128)+O;
        return 116,H,F+2,J,m,g,M;
    else
        return 86,128*(H-128)+W,2+F,J,m,g,Y;
    end;
end,O=function(O,J,Y,M,H,W,m,F,X,g)
    if W then
        if H<=132 then
            local W=O[71](g,2+F);
            return 128<=W and 18 or 137,Y,F,M,J,W;
        else
            local W,z,x=X[5],X[1],X[3];
            local i,k=W+z,z<=0;
            z,W=i>=x,i<=x;
            x=k and z or not k and W;
            X[5]=i;
            if x then
                return 45,Y,F,i,J,m;
            else
                return 77,Y,F,M,J,m;
            end;
        end;elseif H<=134 then
        local W=O[71](g,F);
        return 128>W and 0 or 122,W,F,M,J,m;elseif H<=135 then
        local H=J+(M-128)*128;
        return 102,Y,F+2,H,J,m;
    else
        local H,W=O[92](g,F),F+4;
        local O=H/2;
        if H%2~=0 then
            return 90,Y,W,O,J,m;
        else
            return 34,Y,W,M,O,m;
        end;
    end;
end,[3]=string.gmatch,[29]=buffer.fill,[89]=bit32.lrotate,[91]=buffer.fromstring,H7=function(O,J,Y,M,H,W,m,F,X,g,z)
    if F<=9 then
        if F<=8 then
            local x,i=O[80],O[92](g,H+M);
            x(X,H,(O[57](O.Uo[Y],J,i)));
            return 18,m,O.go[Y],M,W;
        else
            return 16,m,Y,1+M,W;
        end;elseif F<=10 then
        return 17,m[2],Y,M,W;
    else
        local O=128*(W-128)+z;
        return 16,m,Y,2+M,O;
    end;
end,[37]=buffer.readi32,_7=function(O,J,Y,M,H,W,m,F,X)
    if W<=25 then
        if W<=24 then
            local g,z=O[71](X,m),1+m;
            O[29](H,M+Y,g,J);
            return 29,Y,M;
        else
            return F<128 and 31 or 1,Y,M;
        end;elseif W<=26 then
        return 128<=F and 27 or 22,Y,M;
    else
        local W=O[71](H,3+Y);
        local O,H,m,X,g=(M-128)*16384,(J-128)*128,(F-128)*2097152,W%128,W%128;
        local J=(W-g)*2097152;
        W=H+X+(m+(J+O));
        return 16,4+Y,W;
    end;
end,Ho=function(O,J,Y,M,H,W,m,F,X,g)
    if W<=171 then
        if W<=169 then
            return 65,H,1+Y,M,F,J,g;elseif W<=170 then
            local z,x=O[95](F),1+0;
            return 168,{nil,H,1-x,F+0,x},Y,z,F,J,g;
        else
            return 163,H,Y,1+M,F,J,g;
        end;elseif W<=172 then
        local z,x,i=H[5],g(m),M+Y;
        local m=O[71](X,i);
        return m>=128 and 81 or 173,z,x,M,i,m,g;elseif W<=173 then
        local W=F+1;
        return 6,H,Y,M,F,J,g;
    else
        local W=O[71](X,Y+2);
        return W<128 and 154 or 17,H,Y,M,F,J,W;
    end;
end,[126]=buffer.readstring,D=function(O,J,Y,M,H,W,m,F,X,g)
    if H<=112 then
        if H<=111 then
            return 5,J[1],F,g,F,Y,m;
        else
            return 76,J,g,X,F,Y,(O[71](M,1+g));
        end;elseif H<=113 then
        local O=Y-128;
        local M=(W-128)*16384+(128*m+O);
        return 116,J,3+g,X,F,M,m;elseif H<=114 then
        local O,M,H=J[5],J[2],J[4];
        local W,z=O+M,M<=0;
        M,O=W>=H,W<=H;
        H=z and M or not z and O;
        J[5]=W;
        if H then
            return 136,J,g,X,W,Y,m;
        else
            return 151,J,g,X,F,Y,m;
        end;
    else
        return 96,J,g+1,X,F,Y,m;
    end;
end,[78]=bit32.band,o=function(O,J,Y,M,H,W,m,F,X,g,z)
    if X<=67 then
        local x=O[71](z,J+3);
        local i,k,h,T=(W-128)*16384,128*(H-128),2097152*(Y-128),x%128;
        local Y=2097152*(x-x%128)+(i+T+(k+h));
        return 128,z,m,4+J,Y,F;elseif X<=68 then
        local Y=O[71](z,3+J);
        local H,X,x,i,k=(m-128)*16384,(M-128)*128,(g-128)*2097152,Y%128,(Y-Y%128)*2097152;
        return 86,z,i+(H+X+x+k),J+4,W,F;
    else
        local Y=O[71](z,2+J);
        if 128>Y then
            return 94,Y,m,J,W,F;
        else
            return 129,z,m,J,W,Y;
        end;
    end;
end,[2]=buffer.writef64,Z=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h,T,C,S)
    if k<=101 then
        local k={};
        g[-2]=x;
        W[-2]=J;
        T[-2]=Y;
        M[-2]=X;
        g[-1]=k;
        W[-1]=k;
        T[-1]=k;
        M[-1]=k;
        O[75](g,S);
        O[75](W,S);
        O[75](T,S);
        O[75](M,S);
        return 41,F,O[m](O,nil,W,x,Y,J,C,nil,X,i,g,z,nil,M,h,T,H),X,M;
    else
        local J=X-13732;
        local Y,M,H=O[95](J),O[95](J),1+0;
        return 98,{H,nil,1-H,F,J+0},h,Y,M;
    end;
end,a=function(O,J,Y,M,H,W,m,F,X,g,z)
    if g<=71 then
        if g<=70 then
            local x=O[71](m,F+1);
            return 128<=x and 27 or 7,m,F,J,x,Y,X,W;
        else
            local x=O[71](m,z+1);
            if 128>x then
                return 109,x,F,J,M,Y,X,W;
            else
                return 19,m,F,x,M,Y,X,W;
            end;
        end;elseif g<=72 then
        local z=O[71](m,F+1);
        return z<128 and 119 or 74,m,F,J,M,Y,z,W;elseif g<=73 then
        local g=128*(Y-128)+H;
        return 96,m,2+F,J,M,g,X,W;
    else
        local H=O[71](m,F+2);
        return 128<=H and 140 or 32,m,F,J,M,Y,X,H;
    end;
end,[54]=buffer.len,[105]=tostring,[100]=bit32.countlz,[121]=buffer.readbits,[103]=UDim.new,[79]=bit32.rrotate,[80]=buffer.writeu32,j7=function(O,J,Y,M,H,W,m,F,X,g)
    if m<=159 then
        if m<=158 then
            return 69,Y+1,J,g;
        else
            local z=O[71](M,3+Y);
            local M,x,i,k,h=(g-128)*16384,128*(X-128),2097152*(W-128),z%128,z%128;
            local W=(z-h)*2097152;
            h=M+(x+k+W+i);
            return 69,4+Y,J,h;
        end;elseif m<=160 then
        return 73,Y-4294967296,J,g;elseif m<=161 then
        return 88,Y,O:bo(F,J,197),g;
    else
        local J=O[71](H,F+1);
        return J>=128 and 175 or 138,Y,J,g;
    end;
end,L7=function(O,J,Y,M,H,W,m,F)
    if m<=163 then
        local X=O.m;
        if 0<Y then
            return 179,Y,J,H;
        else
            return 156,X,J,H;
        end;elseif m<=164 then
        local m,X,g=F[3],F[4],F[5];
        local z,x=m+X,X<=0;
        X,m=z>=g,z<=g;
        g=x and X or not x and m;
        F[3]=z;
        if g then
            return 59,Y,z,H;
        else
            return 44,Y,J,H;
        end;
    else
        local H=O[71](M,2+W);
        return 128>H and 103 or 100,Y,J,H;
    end;
end,m7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h,T)
    if m then
        if J<=0 then
            local m=X-128;
            local C=(M-128)*16384+128*Y+m;
            return 129,h,H+3,C,k,F,M,Y,z,W,T,x;
        else
            local m=(T+M*W)%256;
            O[96](x,X,(O[57](Y,m,(O[71](g,H+X)))));
            return 133,h,H,X,k,F,m,Y,z,W,T,x;
        end;elseif J<=2 then
        local m=O[71](W,2+X);
        return m<128 and 90 or 99,h,H,X,k,F,M,Y,z,W,m,x;elseif J<=3 then
        local J,m,g,C=O[108],(k+27)%256,O[64](X),X-X%4;
        local O,S=C-1,4+0;
        return 9,{0-S,O+0,h,S,nil},H,X,m,27,J,229,171,g,454761243,C;
    else
        local O=T-128;
        local J=(x-128)*16384+(i*128+O);
        return 69,h,H,X+3,k,F,M,Y,z,W,J,x;
    end;
end,[60]=bit32.bor,[73]=buffer.writei32,b=function(O,J,Y,M,H,W,m,F,X,g)
    if J<=62 then
        local z=O[71](W,3+X);
        local x,i,k,h,T=16384*(H-128),(F-128)*128,(m-128)*2097152,z%128,z%128;
        local m=2097152*(z-T);
        z=h+i+(x+k)+m;
        return 21,X+4,z,Y;elseif J<=63 then
        return 104,X,O[71](W,X+2),Y;
    else
        local O,J=Y-128,16384*(M-128);
        local Y=O+128*g+J;
        return 56,3+X,H,Y;
    end;
end,io=getfenv(),g=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if z<=41 then
        if z<=40 then
            return 1,56,x,M,H,1+g,W,m,X;
        else
            return 2;
        end;elseif z<=42 then
        local i=W-128+(16384*(F-128)+m*128);
        return 1,125,x,M,H,3+g,i,m,X;elseif z<=43 then
        local F,z,i=M-128,16384*(H-128),128*Y;
        return 1,117,x,z+F+i,g+3,g,W,m,X;
    else
        local Y,m,F=O[92](J,g),4+g,1+0;
        local O=1-F;
        return 1,114,{x,F,nil,Y+0,O},M,H,m,W,1,{};
    end;
end,h7=function(O,J,Y,M,H,W,m,F,X,g)
    if M<=91 then
        if M<=90 then
            local z=H-128;
            local x=16384*(m-128)+(J*128+z);
            return 41,X,3+g,W,x;
        else
            local z=O[71](W,2+g);
            if 128>z then
                return 71,X,g,z,H;
            else
                return 74,X,g,W,z;
            end;
        end;elseif M<=92 then
        return F<22 and 137 or 135,X,g,W,H;elseif M<=93 then
        F[Y+2]=J;
        F[Y+1]=H;
        F[Y+3]=m;
        return 145,X,g,W,H;
    else
        local O=F+128*(g-128);
        return 96,X+2,O,W,H;
    end;
end,So=function(O,J,Y,M)
    local H,W,m=0,Y,M;
    while true do
        if H<=0 then
            Y=W[-2][m];
            M=O:Ao(J[1][Y],J[2],Y,W[-1]);
            W[m]=M;
            H,W=1,M;
        else
            return 1,W;
        end;
    end;
    return 0;
end,[71]=buffer.readu8,a7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h)
    if m<=78 then
        local T,C,S=X+1,229,171;
        local Q,j=0,(S+(230+J)%256*C)%256;
        return 80,H,T,230,C,S,Q,j,O[96],O.Qo,O[71](F,T+Q),O[57];elseif m<=79 then
        return 156,H[5],i,X,J,h,W,g,M,Y,z,x;
    else
        M(Y,W,(x(g,z,X)));
        local m,T=1,(h+g*J)%256;
        O[96](O.Qo,m,(O[57](O[71](F,i+m),T,X)));
        return 88,H,i,X,O[69](O.Qo,k),h,W,g,M,Y,z,x;
    end;
end,[52]=next,[1]=assert,co=function(O)
    return true,19,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil;
end,[83]=string.byte,[12]=coroutine.yield,[48]=bit32.rshift,[117]=buffer.writei8,[41]=type,[94]=(0),e=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if Y<=21 then
        if Y<=20 then
            local i=O[71](M,m+2);
            return i<128 and 120 or 35,W,z,F,m,H,x,X,i;
        else
            local i=O[71](M,m);
            return i<128 and 155 or 97,W,z,F,m,H,i,X,g;
        end;elseif Y<=22 then
        local O;
        local M=W[7];
        if F==2 then
            return 82,W,M,F,m,H,x,X,g;
        else
            return 83,O,z,F,m,M,x,X,g;
        end;elseif Y<=23 then
        local O=(X-128)*128+J;
        return 30,W,z,F,2+m,H,x,O,g;
    else
        return 22,W,z,m+(F-128)*128,2,H,x,X,g;
    end;
end,P7=function(O,J,Y,M,H,W,m,F,X,g,z,x)
    if H<=17 then
        if H<=16 then
            local i,k,h,T=(g+M)%256,O[64](m),M*16843009,m-m%4;
            local C,S=T-1,4+0;
            return 18,{nil,Y,0-S,C+0,S},i,229,171,k,h,T,X;
        else
            local i,k=m-1,1+0;
            return 2,{W-k,k,Y,i+0,nil},g,x,F,z,J,W,X;
        end;elseif H<=18 then
        local H,m,i=Y[3],Y[5],Y[4];
        local k,h=H+m,m<=0;
        m,H=k>=i,k<=i;
        i=h and m or not h and H;
        Y[3]=k;
        if i then
            return 8,Y,g,x,F,z,J,W,k;
        else
            return 10,Y,g,x,F,z,J,W,X;
        end;
    else
        local H=O[71](z,M);
        return 128<=H and 28 or 13,Y,g,H,F,z,J,W,X;
    end;
end,[5]=function(O,J,J,Y,M,H,W,m,m,F,X,g,z,z,x,i,k,h,h)
    local h,T,C,S,Q,j,I,f,s,l,Z,e,A,_,K,N,d,n,R,u=O[95],O[116],O[48],O[78],O[57],O[85],O[52],O[47],O[101],O[46],O[71],O[80],O[92],O[96],O.io,O[20],O.eo,O[26],O[60],O.xo;
    local function q(U,U,U,a,P,c,c)
        local c,o,D,B,r,w,L,t,E,b,G,V,v,y,p,OK,JK,YK,MK,HK=h,T,C,S,Q,j,I,f,s,l,Z,e,A,_,K,N,d,n,R,u;
        local function h(...)
            local T,C,S=U,a,c;
            local Q,j,I,f,s,l,Z,e,A,_=S(F),W,k;
            local W,F,k,K,N,d,n,R,u,U,a,c,WK,mK,FK,XK,gK=b,L,t,D,B,r,w,E,G,V,v,y,p,OK,JK,YK,MK;
            local D,B,r,w,L=o(function(...)
                local o,t,E,b,G,V,v,y,p;
                if I==144 then
                    while true do
                        local OK=Y[j];
                        if OK>=44 then
                            if OK>=66 then
                                if OK>=77 then
                                    if OK>=82 then
                                        if OK>=85 then
                                            if OK<86 then
                                                y,o=M[j]+1,d(H[j],(N(d(T,(N(K(T,29),7))),536870911)));
                                                local JK=j;
                                                for YK=1,m[JK],1 do
                                                    o=N(d(o,(n(o,13))),536870911);
                                                    o=d(o,(K(o,13)));
                                                    o=N(d(o,(n(o,14))),536870911);
                                                    M[y]=d(M[y],(N(K(o,0),127)));
                                                    H[y]=d(H[y],(N(K(o,7),127)));
                                                    m[y]=d(m[y],(N(K(o,14),127)));
                                                    Y[y]=d(Y[y],(N(K(o,21),127)));
                                                    y=y+1;
                                                end;
                                                Y[j]=78;
                                            else
                                                if OK==87 then
                                                    local JK,YK=A,_;
                                                    if JK then
                                                        for MK in F,JK,nil do
                                                            local zK=JK[MK];
                                                            if zK then
                                                                zK[6]=zK;
                                                                zK[4]=Q[MK];
                                                                zK[5]=4;
                                                                JK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if YK then
                                                        for MK,zK in F,YK,nil do
                                                            JK=zK[4];
                                                            if YK then
                                                                zK=YK[MK];
                                                                if zK then
                                                                    local xK=S(JK);
                                                                    k(Q,MK,MK+JK-1,1,xK);
                                                                    zK[6]=xK;
                                                                    zK[5]=1;
                                                                    YK[MK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    JK,YK=J[j],i[j];
                                                    return false,true,R(JK,YK);
                                                else
                                                    Q[M[j]]=m[j];
                                                end;
                                            end;
                                        else
                                            if OK<83 then
                                                local JK,YK,MK=m[j],Q[M[j]];
                                                repeat
                                                    local zK=YK%4294967296;
                                                    if zK~=zK then
                                                        MK=0;
                                                        break;
                                                    end;
                                                    MK=zK-zK%1;
                                                until true;
                                                Q[JK]=MK;
                                            else
                                                if OK==84 then
                                                    Q[m[j]]=Q[M[j]](W(Q[H[j]],1,Q[H[j]].n));
                                                else
                                                    y,o={...},H[j];
                                                    k(y,1,M[j],o,Q);
                                                end;
                                            end;
                                        end;
                                    else
                                        if OK>=79 then
                                            if OK<80 then
                                                if Q[m[j]]~=J[j]then
                                                    j=M[j];
                                                end;elseif OK==81 then
                                                local JK,YK=A,_;
                                                if JK then
                                                    for MK in F,JK,nil do
                                                        local zK=JK[MK];
                                                        if zK then
                                                            zK[6]=zK;
                                                            zK[4]=Q[MK];
                                                            zK[5]=4;
                                                            JK[MK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if YK then
                                                    for MK,zK in F,YK,nil do
                                                        JK=zK[4];
                                                        if YK then
                                                            zK=YK[MK];
                                                            if zK then
                                                                local xK=S(JK);
                                                                k(Q,MK,MK+JK-1,1,xK);
                                                                zK[6]=xK;
                                                                zK[5]=1;
                                                                YK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                YK,JK=H[j],m[j];
                                                return true,true,YK,Q[JK];
                                            else
                                                Q[M[j]][J[j]]=Q[m[j]];
                                            end;elseif not(OK==78)then
                                            Q[H[j]]=Q[m[j]]//i[j];
                                        end;
                                    end;
                                else
                                    if OK<71 then
                                        if OK<68 then
                                            if OK==67 then
                                                y=M[j];
                                                Q[y],Q[y+1]=m[j],H[j];
                                            else
                                                y=m[j];
                                                o,t,v=Q[y],Q[y+1],Q[y+2];
                                                Q[y]=o(t,v);
                                            end;
                                        else
                                            if OK>=69 then
                                                if OK==70 then
                                                    Q[m[j]]=Q[M[j]]*H[j];
                                                else
                                                    local JK,YK,MK=M[j],d(H[j],(N(d(T,(N(K(T,29),7))),536870911))),x[6];
                                                    local zK=d(MK[JK],193813133);
                                                    MK[JK]=zK;
                                                    MK,JK=x[5],zK+1;
                                                    zK=u(MK,JK);
                                                    local xK,iK;
                                                    if zK<128 then
                                                        xK,iK=zK,JK+1;
                                                    else
                                                        local kK=u(MK,JK+1);
                                                        if kK<128 then
                                                            xK,iK=(zK-128)*128+kK,JK+2;
                                                        else
                                                            local hK=u(MK,JK+2);
                                                            if hK<128 then
                                                                xK,iK=zK-128+(kK-128)*16384+hK*128,JK+3;
                                                            else
                                                                local TK=u(MK,JK+3);
                                                                xK,iK=(zK-128)*16384+(kK-128)*128+(hK-128)*2097152+TK%128+(TK-TK%128)*2097152,JK+4;
                                                            end;
                                                        end;
                                                    end;
                                                    JK,zK=YK*16843009,iK+xK;
                                                    local kK=zK-xK%4;
                                                    for xK=iK,kK-1,4 do
                                                        U(MK,xK,(d(a(MK,xK),JK)));
                                                    end;
                                                    for xK=kK,zK-1,1 do
                                                        c(MK,xK,(d(u(MK,xK),YK)));
                                                    end;
                                                    YK,JK,kK=j,j,j;
                                                    M[j]=138;
                                                    H[YK]=80;
                                                    m[JK]=109;
                                                    Y[kK]=78;
                                                end;
                                            else
                                                Q[m[j]]=Q[H[j]]+Q[M[j]];
                                            end;
                                        end;
                                    else
                                        if OK>=74 then
                                            if OK>=75 then
                                                if OK==76 then
                                                    y=M[j];
                                                    Q[y],Q[y+1]=z[j],J[j];
                                                else
                                                    y=P[M[j]];
                                                    Q[H[j]]=y[6][y[5]];
                                                end;
                                            else
                                                Q[M[j]]=P[m[j]];
                                            end;
                                        else
                                            if OK<72 then
                                                Q[m[j]]=N(Q[H[j]],M[j]);elseif OK==73 then
                                                Q[H[j]]=Q[M[j]]..z[j];elseif Q[H[j]]~=m[j]then
                                                j=M[j];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if OK<55 then
                                    if OK>=49 then
                                        if OK<52 then
                                            if OK<50 then
                                                Q[H[j]]=Q[m[j]]+M[j];
                                            else
                                                if OK~=51 then
                                                    y,o,t,v=H[j],m[j],d(C,N(K(C,14),262143),(N(K(C,28),15))),M[j];
                                                    V=y<16384 and 7 or(y<2097152 and 14 or 21);
                                                    p,b=K(y,V),N(y,n(1,V)-1);
                                                    local JK=j;
                                                    m[JK]=d(o,8,(N(K(t,14),127)));
                                                    JK=j;
                                                    H[JK]=d(b,39,(N(K(t,7),127)));
                                                    JK=j;
                                                    Y[JK]=d(p,116,(N(K(t,21),127)));
                                                    JK=j;
                                                    M[JK]=d(v,1,(N(t,127)));
                                                    j-=1;
                                                else
                                                    Q[m[j]]=Q[H[j]];
                                                end;
                                            end;
                                        else
                                            if OK>=53 then
                                                if OK~=54 then
                                                    local JK,YK=A,_;
                                                    if JK then
                                                        for MK in F,JK,nil do
                                                            local zK=JK[MK];
                                                            if zK then
                                                                zK[6]=zK;
                                                                zK[4]=Q[MK];
                                                                zK[5]=4;
                                                                JK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if YK then
                                                        for MK,zK in F,YK,nil do
                                                            JK=zK[4];
                                                            if YK then
                                                                zK=YK[MK];
                                                                if zK then
                                                                    local xK,iK=MK+JK-1,S(JK);
                                                                    k(Q,MK,xK,1,iK);
                                                                    zK[6]=iK;
                                                                    zK[5]=1;
                                                                    YK[MK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    local JK,YK,MK,zK=H[j],i[j],Q[m[j]],Q[m[j]];
                                                    return true,true,JK,R(YK,W(MK,1,zK.n));
                                                else
                                                    Q[m[j]]=Q[M[j]]//H[j];
                                                end;
                                            else
                                                Q[M[j]]=Q[H[j]](Q[m[j]]);
                                            end;
                                        end;
                                    else
                                        if OK>=46 then
                                            if OK>=47 then
                                                if OK~=48 then
                                                    Q[M[j]]=P[m[j]];
                                                    Q[M[j+1]]=m[j+1];
                                                    y=m[j+2];
                                                    Q[y],Q[y+1]=Q[H[j+2]],Q[M[j+2]];
                                                    y=m[j+3];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                    j+=3;
                                                else
                                                    Q[m[j]]=Q[H[j]]-M[j];
                                                end;
                                            else
                                                local JK;
                                                local YK,MK,zK,xK,iK=m[j],J[j],i[j],A,_;
                                                local kK,hK,TK=zK[-1];
                                                if kK then
                                                    local CK=#kK/3;
                                                    if CK>0 then
                                                        JK,hK,TK={},xK,iK;
                                                        for SK=1,CK,1 do
                                                            local CK=(SK-1)*3;
                                                            local QK,jK=kK[CK+1],kK[CK+3];
                                                            if QK==0 then
                                                                hK=hK or{};
                                                                local IK=hK[jK];
                                                                if IK then
                                                                 else
                                                                    IK={[6]=Q,[5]=jK};
                                                                    hK[jK]=IK;
                                                                end;
                                                                JK[SK]=IK;
                                                            else
                                                                if QK==1 then
                                                                    JK[SK]=Q[jK];
                                                                else
                                                                    if QK==3 then
                                                                        JK[SK]=P[jK];
                                                                    else
                                                                        if QK==2 then
                                                                            TK=TK or{};
                                                                            local QK=TK[jK];
                                                                            if QK then
                                                                             else
                                                                                QK={[5]=jK,[4]=kK[CK+2],[6]=Q};
                                                                                TK[jK]=QK;
                                                                            end;
                                                                            JK[SK]=QK;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        hK,TK=xK,iK;
                                                    end;
                                                else
                                                    hK,TK=xK,iK;
                                                end;
                                                kK=zK[0];
                                                zK[kK]=JK;
                                                xK=MK(W(zK,1,zK[-2]));
                                                zK[kK]=nil;
                                                Q[YK]=xK;
                                                A,_=hK,TK;
                                            end;
                                        else
                                            if OK==45 then
                                                Q[H[j]]=Q[M[j]]%m[j];
                                            else
                                                Q[m[j]]=WK[J[j]][i[j]];
                                            end;
                                        end;
                                    end;
                                else
                                    if OK>=60 then
                                        if OK>=63 then
                                            if OK<64 then
                                                Q[M[j]]=Q[H[j]]~=m[j];
                                            else
                                                if OK==65 then
                                                    y=m[j];
                                                    Q[y],Q[y+1]=Q[H[j]],Q[M[j]];
                                                else
                                                    j=if Q[H[j]]then m[j]else M[j];
                                                end;
                                            end;
                                        else
                                            if OK<61 then
                                                y,o,t=M[j],m[j],H[j];
                                                v=y+o;
                                                Q[y]=R(Q[y](W(Q,y+1,v)));
                                            else
                                                if OK~=62 then
                                                    Q[H[j]][Q[M[j]]]=Q[m[j]];
                                                else
                                                    j=H[j];
                                                end;
                                            end;
                                        end;
                                    else
                                        if OK>=57 then
                                            if OK<58 then
                                                Q[M[j]]=Q[H[j]]+z[j];
                                            else
                                                if OK==59 then
                                                    y,o,t,v=d(C,N(K(C,14),262143),(N(K(C,28),15))),M[j],m[j],H[j];
                                                    V=v<2097152 and 7 or 14;
                                                    p,b=K(v,V),N(v,n(1,V)-1);
                                                    local JK=j;
                                                    M[JK]=d(o,82,(N(y,127)));
                                                    JK=j;
                                                    Y[JK]=d(p,13,(N(K(y,21),127)));
                                                    JK=j;
                                                    m[JK]=d(t,42,(N(K(y,14),127)));
                                                    JK=j;
                                                    H[JK]=d(b,4,(N(K(y,7),127)));
                                                    j-=1;
                                                else
                                                    f={[8]=s,[7]=Z,[6]=e,[5]=l,[9]=f};
                                                    y=H[j];
                                                    Z=Q[y+2]+0;
                                                    l=Q[y+1]+0;
                                                    s=Q[y]-Z;
                                                    j=M[j];
                                                end;
                                            end;
                                        else
                                            if OK~=56 then
                                                j=Q[m[j]];
                                            else
                                                Q[H[j]]=d(Q[M[j]],m[j]);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if OK>=22 then
                                if OK>=33 then
                                    if OK<38 then
                                        if OK<35 then
                                            if OK==34 then
                                                T=Q[H[j]];
                                            else
                                                Q[H[j]]=C;
                                            end;
                                        else
                                            if OK>=36 then
                                                if OK==37 then
                                                    y,o,t=H[j],m[j],M[j];
                                                    v,V,p=y+t-1,y+o,R(Q[y](W(Q,y+1,y+o)));
                                                    k(p,1,t,y,Q);
                                                else
                                                    s+=Z;
                                                    y=if Z<=0 then s>=l else s<=l;
                                                    if y then
                                                        Q[m[j]]=s;
                                                        j=M[j];
                                                    else
                                                        j=H[j];
                                                    end;
                                                end;
                                            else
                                                y,o=H[j]+1,m[j];
                                                local JK=j;
                                                for YK=1,M[JK],1 do
                                                    o=N(d(o,(n(o,13))),536870911);
                                                    o=d(o,(K(o,13)));
                                                    o=N(d(o,(n(o,14))),536870911);
                                                    M[y]=d(M[y],(N(K(o,0),127)));
                                                    H[y]=d(H[y],(N(K(o,7),127)));
                                                    m[y]=d(m[y],(N(K(o,14),127)));
                                                    Y[y]=d(Y[y],(N(K(o,21),127)));
                                                    y=y+1;
                                                end;
                                                Y[j]=78;
                                            end;
                                        end;
                                    else
                                        if OK<41 then
                                            if OK<39 then
                                                Q[m[j]]=WK[i[j]];
                                            else
                                                if OK==40 then
                                                    f={[8]=s,[7]=Z,[6]=e,[5]=l,[9]=f};
                                                    y,o=m[j],mK(FK);
                                                    o(O,Q[y],Q[y+1],Q[y+2]);
                                                    s=o;
                                                    e=M[j];
                                                    j=H[j];
                                                else
                                                    Q[M[j]]=Q[H[j]]%z[j];
                                                end;
                                            end;
                                        else
                                            if OK<42 then
                                                y,o,t=M[j],{...},m[j];
                                                k(o,1,y-1,t,Q);
                                                Q[t+y-1]=R(XK(y,...));
                                            else
                                                if OK==43 then
                                                    Q[H[j]]=P[m[j]][i[j]];
                                                else
                                                    local JK,YK,MK=M[j],d(H[j],(N(d(C,(N(K(C,29),7))),536870911))),x[6];
                                                    local mK=d(MK[JK],193813133);
                                                    MK[JK]=mK;
                                                    JK,MK=x[5],mK+1;
                                                    mK=u(JK,MK);
                                                    local FK,XK;
                                                    if mK<128 then
                                                        FK,XK=mK,MK+1;
                                                    else
                                                        local zK=u(JK,MK+1);
                                                        if zK<128 then
                                                            FK,XK=(mK-128)*128+zK,MK+2;
                                                        else
                                                            local xK=u(JK,MK+2);
                                                            if xK<128 then
                                                                FK,XK=mK-128+(zK-128)*16384+xK*128,MK+3;
                                                            else
                                                                local iK=u(JK,MK+3);
                                                                FK,XK=(mK-128)*16384+(zK-128)*128+(xK-128)*2097152+iK%128+(iK-iK%128)*2097152,MK+4;
                                                            end;
                                                        end;
                                                    end;
                                                    MK,mK=YK*16843009,XK+FK;
                                                    local zK=mK-FK%4;
                                                    for FK=XK,zK-1,4 do
                                                        U(JK,FK,(d(a(JK,FK),MK)));
                                                    end;
                                                    for FK=zK,mK-1,1 do
                                                        c(JK,FK,(d(u(JK,FK),YK)));
                                                    end;
                                                    JK,MK,YK=j,j,j;
                                                    M[j]=72;
                                                    H[JK]=232;
                                                    m[MK]=29;
                                                    Y[YK]=78;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if OK<27 then
                                        if OK<24 then
                                            if OK==23 then
                                                Q[H[j]]=Q[M[j]]%Q[m[j]];
                                            else
                                                Q[H[j]]=Q[M[j]]==m[j];
                                            end;
                                        else
                                            if OK<25 then
                                                y,o=M[j]+1,d(H[j],(N(d(C,(N(K(C,29),7))),536870911)));
                                                local JK=j;
                                                for YK=1,m[JK],1 do
                                                    o=N(d(o,(n(o,13))),536870911);
                                                    o=d(o,(K(o,13)));
                                                    o=N(d(o,(n(o,14))),536870911);
                                                    M[y]=d(M[y],(N(K(o,0),127)));
                                                    H[y]=d(H[y],(N(K(o,7),127)));
                                                    m[y]=d(m[y],(N(K(o,14),127)));
                                                    Y[y]=d(Y[y],(N(K(o,21),127)));
                                                    y=y+1;
                                                end;
                                                Y[j]=78;
                                            else
                                                if OK==26 then
                                                    Q[m[j]]={};
                                                else
                                                    Q[m[j]]=d(Q[H[j]],i[j]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if OK<30 then
                                            if OK>=28 then
                                                if OK~=29 then
                                                    if not(m[j]<Q[H[j]])then
                                                        j=M[j];
                                                    end;
                                                else
                                                    Q[M[j]]=J[j];
                                                end;
                                            else
                                                I=m[j];
                                                j=H[j]+1;
                                                break;
                                            end;
                                        else
                                            if OK>=31 then
                                                if OK~=32 then
                                                    Q[H[j]](Q[M[j]]);
                                                else
                                                    Q[M[j]]=Q[m[j]][J[j]];
                                                end;
                                            else
                                                y=m[j];
                                                o,t,v,V=Q[y],Q[y+1],Q[y+2],Q[y+3];
                                                Q[y]=o(t,v,V);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if OK<11 then
                                    if OK<5 then
                                        if OK<2 then
                                            if OK~=1 then
                                                Q[M[j]]=T;
                                            else
                                                local JK,YK=A,_;
                                                if JK then
                                                    for MK in F,JK,nil do
                                                        local mK=JK[MK];
                                                        if mK then
                                                            mK[6]=mK;
                                                            mK[4]=Q[MK];
                                                            mK[5]=4;
                                                            JK[MK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if YK then
                                                    for MK,mK in F,YK,nil do
                                                        JK=mK[4];
                                                        if YK then
                                                            mK=YK[MK];
                                                            if mK then
                                                                local FK=S(JK);
                                                                k(Q,MK,MK+JK-1,1,FK);
                                                                mK[6]=FK;
                                                                mK[5]=1;
                                                                YK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                JK=J[j];
                                                return false,true,R(JK);
                                            end;
                                        else
                                            if OK>=3 then
                                                if OK==4 then
                                                    y=P[H[j]];
                                                    y[6][y[5]]=Q[M[j]];
                                                else
                                                    Q[M[j]][J[j]]=z[j];
                                                end;
                                            else
                                                j=if Q[M[j]]then H[j]else m[j];
                                            end;
                                        end;
                                    else
                                        if OK>=8 then
                                            if OK<9 then
                                                Q[H[j]]=#Q[m[j]];elseif OK~=10 then
                                                local JK,YK=A,_;
                                                if JK then
                                                    for MK in F,JK,nil do
                                                        local mK=JK[MK];
                                                        if mK then
                                                            mK[6]=mK;
                                                            mK[4]=Q[MK];
                                                            mK[5]=4;
                                                            JK[MK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if YK then
                                                    for MK,mK in F,YK,nil do
                                                        JK=mK[4];
                                                        if YK then
                                                            mK=YK[MK];
                                                            if mK then
                                                                local FK,XK=MK+JK,S(JK);
                                                                k(Q,MK,FK-1,1,XK);
                                                                mK[6]=XK;
                                                                mK[5]=1;
                                                                YK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                YK,JK=Q[m[j]],i[j];
                                                return false,true,R(YK,JK);
                                            else
                                                Q[H[j]]();
                                            end;
                                        else
                                            if OK>=6 then
                                                if OK==7 then
                                                    Q[M[j]]=Q[m[j]]==J[j];
                                                else
                                                    Q[m[j]](Q[H[j]],i[j]);
                                                end;
                                            else
                                                y,o,t=m[j],H[j],M[j];
                                                v,V=Q[y],y+o;
                                                p=Q[V];
                                                k(Q,y+1,V-1,t+1,v);
                                                k(p,1,p.n,t+o,v);
                                            end;
                                        end;
                                    end;
                                else
                                    if OK<16 then
                                        if OK<13 then
                                            if OK==12 then
                                                local JK,YK=A,_;
                                                if JK then
                                                    for MK in F,JK,nil do
                                                        local mK=JK[MK];
                                                        if mK then
                                                            mK[6]=mK;
                                                            mK[4]=Q[MK];
                                                            mK[5]=4;
                                                            JK[MK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if YK then
                                                    for MK,mK in F,YK,nil do
                                                        JK=mK[4];
                                                        if YK then
                                                            mK=YK[MK];
                                                            if mK then
                                                                local FK=S(JK);
                                                                k(Q,MK,MK+JK-1,1,FK);
                                                                mK[6]=FK;
                                                                mK[5]=1;
                                                                YK[MK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,false;
                                            else
                                                Q[H[j]]=Q[m[j]][Q[M[j]]];
                                            end;
                                        else
                                            if OK>=14 then
                                                if OK==15 then
                                                    Q[M[j]]=Q[H[j]]();
                                                else
                                                    Q[m[j]]=Q[M[j]]/J[j];
                                                end;
                                            else
                                                y=M[j];
                                                Q[y],Q[y+1]=z[j],H[j];
                                            end;
                                        end;
                                    else
                                        if OK<19 then
                                            if OK>=17 then
                                                if OK==18 then
                                                    Q[M[j]]=R(Q[H[j]]());
                                                else
                                                    Q[M[j]]=R(Q[H[j]](Q[m[j]]));
                                                end;
                                            else
                                                local JK,YK,MK=H[j],m[j],x[6];
                                                local mK=d(MK[JK],193813133);
                                                MK[JK]=mK;
                                                MK,JK=x[5],mK+1;
                                                mK=u(MK,JK);
                                                local FK,XK;
                                                if mK<128 then
                                                    FK,XK=mK,JK+1;
                                                else
                                                    local zK=u(MK,JK+1);
                                                    if zK<128 then
                                                        FK,XK=(mK-128)*128+zK,JK+2;
                                                    else
                                                        local xK=u(MK,JK+2);
                                                        if xK<128 then
                                                            FK,XK=mK-128+(zK-128)*16384+xK*128,JK+3;
                                                        else
                                                            local iK=u(MK,JK+3);
                                                            FK,XK=(mK-128)*16384+(zK-128)*128+(xK-128)*2097152+iK%128+(iK-iK%128)*2097152,JK+4;
                                                        end;
                                                    end;
                                                end;
                                                JK,mK=YK*16843009,XK+FK;
                                                local zK=mK-FK%4;
                                                for xK=XK,zK-1,4 do
                                                    U(MK,xK,(d(a(MK,xK),JK)));
                                                end;
                                                for JK=zK,mK-1,1 do
                                                    c(MK,JK,(d(u(MK,JK),YK)));
                                                end;
                                                FK,mK,XK=j,j,j;
                                                H[j]=106;
                                                m[FK]=114;
                                                M[mK]=16;
                                                Y[XK]=78;
                                            end;
                                        else
                                            if OK>=20 then
                                                if OK~=21 then
                                                    Q[m[j]](Q[H[j]],Q[M[j]]);
                                                else
                                                    y,o=H[j],Q[M[j]];
                                                    Q[y+1]=o;
                                                    Q[y]=o[z[j]];
                                                end;
                                            else
                                                Q[H[j]]=d(Q[M[j]],Q[m[j]]);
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
                if I==127 then
                    while true do
                        local z=m[j];
                        if z<43 then
                            if z>=21 then
                                if z<32 then
                                    if z<26 then
                                        if z<23 then
                                            if z~=22 then
                                                Q[Y[j]]=Q[M[j]]~=H[j];
                                            else
                                                y,o,t,v=M[j],d(C,N(K(C,14),262143),(N(K(C,28),15))),H[j],Y[j];
                                                V=y<2097152 and 7 or 14;
                                                p,b=K(y,V),N(y,n(1,V)-1);
                                                local OK=j;
                                                Y[OK]=d(v,83,(N(o,127)));
                                                OK=j;
                                                M[OK]=d(b,120,(N(K(o,7),127)));
                                                OK=j;
                                                m[OK]=d(p,9,(N(K(o,21),127)));
                                                OK=j;
                                                H[OK]=d(t,38,(N(K(o,14),127)));
                                                j-=1;
                                            end;
                                        else
                                            if z>=24 then
                                                if z==25 then
                                                    local OK,JK=A,_;
                                                    if OK then
                                                        for YK in F,OK,nil do
                                                            local MK=OK[YK];
                                                            if MK then
                                                                MK[6]=MK;
                                                                MK[4]=Q[YK];
                                                                MK[5]=4;
                                                                OK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if JK then
                                                        for YK,MK in F,JK,nil do
                                                            OK=MK[4];
                                                            if JK then
                                                                MK=JK[YK];
                                                                if MK then
                                                                    local mK,FK=YK+OK-1,S(OK);
                                                                    k(Q,YK,mK,1,FK);
                                                                    MK[6]=FK;
                                                                    MK[5]=1;
                                                                    JK[YK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    OK=Q[H[j]];
                                                    return false,true,R(OK);
                                                else
                                                    Q[M[j]]=WK[X[j]];
                                                end;
                                            else
                                                j=Q[Y[j]];
                                            end;
                                        end;
                                    else
                                        if z<29 then
                                            if z<27 then
                                                Q[H[j]]=Q[M[j]](Q[Y[j]]);
                                            else
                                                if z~=28 then
                                                    y=H[j];
                                                    Q[y],Q[y+1]=M[j],Y[j];
                                                else
                                                    Q[H[j]]=Q[Y[j]]+M[j];
                                                end;
                                            end;
                                        else
                                            if z>=30 then
                                                if z~=31 then
                                                    local OK;
                                                    local JK,YK,MK,mK,FK=Y[j],J[j],i[j],A,_;
                                                    local XK,zK,xK=MK[-1];
                                                    if XK then
                                                        local iK=#XK/3;
                                                        if iK>0 then
                                                            OK,zK,xK={},mK,FK;
                                                            for kK=1,iK,1 do
                                                                local iK=(kK-1)*3;
                                                                local hK,TK=XK[iK+1],XK[iK+3];
                                                                if hK==0 then
                                                                    zK=zK or{};
                                                                    local CK=zK[TK];
                                                                    if CK then
                                                                     else
                                                                        CK={[6]=Q,[5]=TK};
                                                                        zK[TK]=CK;
                                                                    end;
                                                                    OK[kK]=CK;
                                                                else
                                                                    if hK==1 then
                                                                        OK[kK]=Q[TK];
                                                                    else
                                                                        if hK==3 then
                                                                            OK[kK]=P[TK];
                                                                        else
                                                                            if hK==2 then
                                                                                xK=xK or{};
                                                                                local hK=xK[TK];
                                                                                if hK then
                                                                                 else
                                                                                    hK={[5]=TK,[4]=XK[iK+2],[6]=Q};
                                                                                    xK[TK]=hK;
                                                                                end;
                                                                                OK[kK]=hK;
                                                                            else
                                                                            end;
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        else
                                                            zK,xK=mK,FK;
                                                        end;
                                                    else
                                                        zK,xK=mK,FK;
                                                    end;
                                                    FK=MK[0];
                                                    MK[FK]=OK;
                                                    mK=YK(W(MK,1,MK[-2]));
                                                    MK[FK]=nil;
                                                    Q[JK]=mK;
                                                    A,_=zK,xK;
                                                else
                                                    Q[M[j]]=Q[Y[j]]+Q[H[j]];
                                                end;
                                            else
                                                Q[M[j]](X[j]);
                                            end;
                                        end;
                                    end;
                                else
                                    if z<37 then
                                        if z>=34 then
                                            if z<35 then
                                                Q[M[j]]=Q[Y[j]][J[j]];
                                            else
                                                if z==36 then
                                                    Q[H[j]]=Q[M[j]](W(Q[Y[j]],1,Q[Y[j]].n));
                                                else
                                                    s+=Z;
                                                    y=if Z<=0 then s>=l else s<=l;
                                                    if y then
                                                        Q[Y[j]]=s;
                                                        j=M[j];
                                                    else
                                                        j=H[j];
                                                    end;
                                                end;
                                            end;
                                        else
                                            if z~=33 then
                                                Q[M[j]]=d(Q[Y[j]],H[j]);
                                            else
                                                y=P[M[j]];
                                                y[6][y[5]]=Q[Y[j]];
                                            end;
                                        end;
                                    else
                                        if z<40 then
                                            if z>=38 then
                                                if z==39 then
                                                    if not(Q[M[j]]<Q[Y[j]])then
                                                        j=H[j];
                                                    end;
                                                else
                                                    y,o,t=H[j],Y[j],M[j];
                                                    v=y+o;
                                                    Q[y]=R(Q[y](W(Q,y+1,v)));
                                                end;
                                            else
                                                j=if Q[M[j]]then Y[j]else H[j];
                                            end;
                                        else
                                            if z>=41 then
                                                if z==42 then
                                                    Q[H[j]]=Q[M[j]]==Y[j];
                                                else
                                                    y,o,t=H[j],M[j],Y[j];
                                                    v,V,p=y+t-1,y+o,R(Q[y](W(Q,y+1,y+o)));
                                                    k(p,1,t,y,Q);
                                                end;
                                            else
                                                Q[Y[j]]=d(Q[M[j]],Q[H[j]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<10 then
                                    if z>=5 then
                                        if z<7 then
                                            if z==6 then
                                                local OK,JK,YK=Y[j],M[j],x[6];
                                                local MK=d(YK[OK],193813133);
                                                YK[OK]=MK;
                                                YK,OK=x[5],MK+1;
                                                MK=u(YK,OK);
                                                local mK,FK;
                                                if MK<128 then
                                                    mK,FK=MK,OK+1;
                                                else
                                                    local XK=u(YK,OK+1);
                                                    if XK<128 then
                                                        mK,FK=(MK-128)*128+XK,OK+2;
                                                    else
                                                        local zK=u(YK,OK+2);
                                                        if zK<128 then
                                                            mK,FK=MK-128+(XK-128)*16384+zK*128,OK+3;
                                                        else
                                                            local xK=u(YK,OK+3);
                                                            mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,OK+4;
                                                        end;
                                                    end;
                                                end;
                                                OK,MK=JK*16843009,FK+mK;
                                                local XK=MK-mK%4;
                                                for zK=FK,XK-1,4 do
                                                    U(YK,zK,(d(a(YK,zK),OK)));
                                                end;
                                                for OK=XK,MK-1,1 do
                                                    c(YK,OK,(d(u(YK,OK),JK)));
                                                end;
                                                MK,FK,mK=j,j,j;
                                                Y[j]=116;
                                                M[MK]=61;
                                                H[FK]=103;
                                                m[mK]=61;
                                            else
                                                Q[M[j]]=WK[J[j]][X[j]];
                                            end;elseif z>=8 then
                                            if z==9 then
                                                if Q[M[j]]~=X[j]then
                                                    j=H[j];
                                                end;
                                            else
                                                Q[M[j]]=N(Q[H[j]],Y[j]);
                                            end;
                                        else
                                            Q[H[j]]=P[M[j]][X[j]];
                                        end;
                                    else
                                        if z>=2 then
                                            if z<3 then
                                                j=M[j];
                                            else
                                                if z==4 then
                                                    Q[Y[j]]=#Q[M[j]];
                                                else
                                                    y,o=H[j]+1,M[j];
                                                    local OK=j;
                                                    for JK=1,Y[OK],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        Y[y]=d(Y[y],(N(K(o,0),127)));
                                                        M[y]=d(M[y],(N(K(o,7),127)));
                                                        H[y]=d(H[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=61;
                                                end;
                                            end;
                                        else
                                            if z==1 then
                                                if not(Q[M[j]]<=Q[H[j]])then
                                                    j=Y[j];
                                                end;
                                            else
                                                local OK,JK=A,_;
                                                if OK then
                                                    for YK in F,OK,nil do
                                                        local MK=OK[YK];
                                                        if MK then
                                                            MK[6]=MK;
                                                            MK[4]=Q[YK];
                                                            MK[5]=4;
                                                            OK[YK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if JK then
                                                    for YK,MK in F,JK,nil do
                                                        OK=MK[4];
                                                        if JK then
                                                            MK=JK[YK];
                                                            if MK then
                                                                local mK=S(OK);
                                                                k(Q,YK,YK+OK-1,1,mK);
                                                                MK[6]=mK;
                                                                MK[5]=1;
                                                                JK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                JK=J[j];
                                                return false,true,R(JK);
                                            end;
                                        end;
                                    end;
                                else
                                    if z<15 then
                                        if z>=12 then
                                            if z>=13 then
                                                if z~=14 then
                                                    f={[8]=s,[7]=Z,[6]=e,[5]=l,[9]=f};
                                                    y=Y[j];
                                                    Z=Q[y+2]+0;
                                                    l=Q[y+1]+0;
                                                    s=Q[y]-Z;
                                                    j=M[j];
                                                else
                                                    Q[Y[j]]=Q[H[j]]*M[j];
                                                end;
                                            else
                                                y,o,t=Y[j],H[j],M[j];
                                                v,V=Q[y],y+o;
                                                p=Q[V];
                                                k(Q,y+1,V-1,t+1,v);
                                                k(p,1,p.n,t+o,v);
                                            end;
                                        else
                                            if z~=11 then
                                                Q[H[j]]();
                                            else
                                                Q[Y[j]](Q[M[j]],J[j]);
                                            end;
                                        end;
                                    else
                                        if z>=18 then
                                            if z<19 then
                                                local OK,JK,YK=Y[j],d(M[j],(N(d(C,(N(K(C,29),7))),536870911))),x[6];
                                                local MK=d(YK[OK],193813133);
                                                YK[OK]=MK;
                                                OK,YK=x[5],MK+1;
                                                MK=u(OK,YK);
                                                local mK,FK;
                                                if MK<128 then
                                                    mK,FK=MK,YK+1;
                                                else
                                                    local XK=u(OK,YK+1);
                                                    if XK<128 then
                                                        mK,FK=(MK-128)*128+XK,YK+2;
                                                    else
                                                        local zK=u(OK,YK+2);
                                                        if zK<128 then
                                                            mK,FK=MK-128+(XK-128)*16384+zK*128,YK+3;
                                                        else
                                                            local xK=u(OK,YK+3);
                                                            mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,YK+4;
                                                        end;
                                                    end;
                                                end;
                                                MK,YK=JK*16843009,FK+mK;
                                                local XK=YK-mK%4;
                                                for zK=FK,XK-1,4 do
                                                    U(OK,zK,(d(a(OK,zK),MK)));
                                                end;
                                                for MK=XK,YK-1,1 do
                                                    c(OK,MK,(d(u(OK,MK),JK)));
                                                end;
                                                FK,XK,mK=j,j,j;
                                                Y[j]=87;
                                                M[FK]=141;
                                                H[XK]=192;
                                                m[mK]=61;
                                            else
                                                if z~=20 then
                                                    y=Y[j];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                else
                                                    Q[H[j]]=Q[M[j]]==Q[Y[j]];
                                                end;
                                            end;
                                        else
                                            if z>=16 then
                                                if z==17 then
                                                    Q[Y[j]]=T;
                                                else
                                                    Q[Y[j]]=R(Q[M[j]]());
                                                end;
                                            else
                                                Q[Y[j]]=H[j];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=65 then
                                if z>=76 then
                                    if z>=81 then
                                        if z<84 then
                                            if z>=82 then
                                                if z~=83 then
                                                    Q[M[j]]=C;
                                                else
                                                    T=Q[M[j]];
                                                end;
                                            else
                                                y,o=H[j],Q[Y[j]];
                                                Q[y+1]=o;
                                                Q[y]=o[i[j]];
                                            end;
                                        else
                                            if z<85 then
                                                if not(Y[j]<=Q[H[j]])then
                                                    j=M[j];
                                                end;
                                            else
                                                if z==86 then
                                                    Q[Y[j]]=Q[H[j]][Q[M[j]]];
                                                else
                                                    y=H[j];
                                                    Q[y],Q[y+1]=X[j],M[j];
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=78 then
                                            if z>=79 then
                                                if z==80 then
                                                    Q[M[j]]=Q[Y[j]](J[j]);
                                                else
                                                    local OK,JK=A,_;
                                                    if OK then
                                                        for YK in F,OK,nil do
                                                            local MK=OK[YK];
                                                            if MK then
                                                                MK[6]=MK;
                                                                MK[4]=Q[YK];
                                                                MK[5]=4;
                                                                OK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if JK then
                                                        for YK,MK in F,JK,nil do
                                                            OK=MK[4];
                                                            if JK then
                                                                MK=JK[YK];
                                                                if MK then
                                                                    local mK,FK=YK+OK-1,S(OK);
                                                                    k(Q,YK,mK,1,FK);
                                                                    MK[6]=FK;
                                                                    MK[5]=1;
                                                                    JK[YK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    JK,OK=J[j],X[j];
                                                    return false,true,R(JK,OK);
                                                end;
                                            else
                                                j=Q[M[j]];
                                            end;elseif z~=77 then
                                            Q[H[j]][X[j]]=Q[M[j]];
                                        else
                                            Q[M[j]]=Q[Y[j]]%Q[H[j]];
                                        end;
                                    end;
                                else
                                    if z>=70 then
                                        if z<73 then
                                            if z>=71 then
                                                if z~=72 then
                                                    Q[Y[j]]=Q[M[j]]==J[j];
                                                else
                                                    y=H[j];
                                                    Q[y],Q[y+1]=Y[j],i[j];
                                                end;
                                            else
                                                y=H[j];
                                                Q[y],Q[y+1]=i[j],X[j];
                                            end;
                                        else
                                            if z>=74 then
                                                if z==75 then
                                                    y=P[H[j]];
                                                    Q[Y[j]]=y[6][y[5]];
                                                else
                                                    s=f[8];
                                                    l=f[5];
                                                    Z=f[7];
                                                    e=f[6];
                                                    f=f[9];
                                                end;
                                            else
                                                Q[Y[j]]=Q[H[j]]..Q[M[j]];
                                            end;
                                        end;
                                    else
                                        if z<67 then
                                            if z==66 then
                                                Q[H[j]]=Q[Y[j]];
                                            else
                                                Q[M[j]]={};
                                            end;
                                        else
                                            if z<68 then
                                                local OK,JK,YK=Y[j],d(M[j],(N(d(T,(N(K(T,29),7))),536870911))),x[6];
                                                local MK=d(YK[OK],193813133);
                                                YK[OK]=MK;
                                                OK,YK=x[5],MK+1;
                                                MK=u(OK,YK);
                                                local mK,FK;
                                                if MK<128 then
                                                    mK,FK=MK,YK+1;
                                                else
                                                    local XK=u(OK,YK+1);
                                                    if XK<128 then
                                                        mK,FK=(MK-128)*128+XK,YK+2;
                                                    else
                                                        local zK=u(OK,YK+2);
                                                        if zK<128 then
                                                            mK,FK=MK-128+(XK-128)*16384+zK*128,YK+3;
                                                        else
                                                            local xK=u(OK,YK+3);
                                                            mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,YK+4;
                                                        end;
                                                    end;
                                                end;
                                                YK,MK=JK*16843009,FK+mK;
                                                local XK=MK-mK%4;
                                                for zK=FK,XK-1,4 do
                                                    U(OK,zK,(d(a(OK,zK),YK)));
                                                end;
                                                for YK=XK,MK-1,1 do
                                                    c(OK,YK,(d(u(OK,YK),JK)));
                                                end;
                                                MK,mK,OK=j,j,j;
                                                Y[j]=70;
                                                M[MK]=171;
                                                H[mK]=168;
                                                m[OK]=61;
                                            else
                                                if z~=69 then
                                                    Q[H[j]]=Q[Y[j]]//M[j];
                                                else
                                                    y=M[j];
                                                    local OK,JK,YK=s();
                                                    if OK then
                                                        Q[y]=JK;
                                                        Q[y+1]=YK;
                                                        j=Y[j];
                                                    else
                                                        j=H[j];
                                                    end;
                                                    o,t,v=OK,JK,YK;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<54 then
                                    if z>=48 then
                                        if z<51 then
                                            if z<49 then
                                                local OK,JK,YK=H[j],Q[M[j]];
                                                repeat
                                                    local MK=JK%4294967296;
                                                    if MK~=MK then
                                                        YK=0;
                                                        break;
                                                    end;
                                                    YK=MK-MK%1;
                                                until true;
                                                Q[OK]=YK;elseif z~=50 then
                                                Q[Y[j]]=P[M[j]];elseif Q[M[j]]~=Y[j]then
                                                j=H[j];
                                            end;elseif z>=52 then
                                            if z~=53 then
                                                local OK,JK=A,_;
                                                if OK then
                                                    for YK in F,OK,nil do
                                                        local MK=OK[YK];
                                                        if MK then
                                                            MK[6]=MK;
                                                            MK[4]=Q[YK];
                                                            MK[5]=4;
                                                            OK[YK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if JK then
                                                    for YK,MK in F,JK,nil do
                                                        OK=MK[4];
                                                        if JK then
                                                            MK=JK[YK];
                                                            if MK then
                                                                local mK,FK=YK+OK,S(OK);
                                                                k(Q,YK,mK-1,1,FK);
                                                                MK[6]=FK;
                                                                MK[5]=1;
                                                                JK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,false;
                                            else
                                                Q[H[j]]=Q[M[j]]%X[j];
                                            end;
                                        else
                                            Q[M[j]]=J[j];
                                        end;
                                    else
                                        if z<45 then
                                            if z~=44 then
                                                I=H[j];
                                                j=Y[j]+1;
                                                break;elseif Q[M[j]]~=Q[Y[j]]then
                                                j=H[j];
                                            end;
                                        else
                                            if z>=46 then
                                                if z==47 then
                                                    y,o=Y[j]+1,d(M[j],(N(d(C,(N(K(C,29),7))),536870911)));
                                                    local OK=j;
                                                    for JK=1,H[OK],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        Y[y]=d(Y[y],(N(K(o,0),127)));
                                                        M[y]=d(M[y],(N(K(o,7),127)));
                                                        H[y]=d(H[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=61;
                                                else
                                                    y,o=Y[j]+1,d(M[j],(N(d(T,(N(K(T,29),7))),536870911)));
                                                    local OK=j;
                                                    for JK=1,H[OK],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        Y[y]=d(Y[y],(N(K(o,0),127)));
                                                        M[y]=d(M[y],(N(K(o,7),127)));
                                                        H[y]=d(H[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=61;
                                                end;
                                            else
                                                Q[M[j]]=Q[Y[j]]();
                                            end;
                                        end;
                                    end;
                                else
                                    if z<59 then
                                        if z<56 then
                                            if z~=55 then
                                                Q[Y[j]](Q[M[j]],Q[H[j]]);
                                            else
                                                Q[H[j]](Q[M[j]]);
                                            end;
                                        else
                                            if z>=57 then
                                                if z==58 then
                                                    Q[M[j]]=d(Q[H[j]],X[j]);
                                                else
                                                    y=H[j];
                                                    Q[y],Q[y+1]=Q[M[j]],Q[Y[j]];
                                                end;
                                            else
                                                Q[M[j]][Q[Y[j]]]=Q[H[j]];
                                            end;
                                        end;
                                    else
                                        if z>=62 then
                                            if z<63 then
                                                Q[H[j]]=M[j]-Q[Y[j]];elseif z~=64 then
                                                if not(Q[Y[j]]<M[j])then
                                                    j=H[j];
                                                end;
                                            else
                                                j=if Q[Y[j]]then H[j]else M[j];
                                            end;
                                        else
                                            if z<60 then
                                                y,o,t,v=H[j],M[j],Y[j],d(C,N(K(C,14),262143),(N(K(C,28),15)));
                                                V=o<16384 and 7 or(o<2097152 and 14 or 21);
                                                p,b=K(o,V),N(o,n(1,V)-1);
                                                local OK=j;
                                                Y[OK]=d(t,24,(N(v,127)));
                                                OK=j;
                                                m[OK]=d(p,121,(N(K(v,21),127)));
                                                OK=j;
                                                H[OK]=d(y,115,(N(K(v,14),127)));
                                                OK=j;
                                                M[OK]=d(b,119,(N(K(v,7),127)));
                                                j-=1;
                                            else
                                                if not(z==61)then
                                                    Q[Y[j]]=not Q[H[j]];
                                                end;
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
                if I==255 then
                    while true do
                        local z=m[j];
                        if z<49 then
                            if z>=24 then
                                if z<36 then
                                    if z<30 then
                                        if z<27 then
                                            if z<25 then
                                                Q[H[j]]=Q[Y[j]];elseif z==26 then
                                                Q[M[j]]=Q[Y[j]]();
                                            else
                                                s=f[8];
                                                l=f[5];
                                                Z=f[7];
                                                e=f[6];
                                                f=f[9];
                                            end;
                                        else
                                            if z<28 then
                                                y,o,t,v=Y[j],H[j],d(T,N(K(T,14),262143),(N(K(T,28),15))),M[j];
                                                V=v<16384 and 7 or(v<2097152 and 14 or 21);
                                                p,b=N(v,n(1,V)-1),K(v,V);
                                                local OK=j;
                                                M[OK]=d(p,99,(N(K(t,7),127)));
                                                OK=j;
                                                m[OK]=d(b,14,(N(K(t,21),127)));
                                                OK=j;
                                                H[OK]=d(o,96,(N(K(t,14),127)));
                                                OK=j;
                                                Y[OK]=d(y,3,(N(t,127)));
                                                j-=1;
                                            else
                                                if z==29 then
                                                    y=Y[j];
                                                    Q[y],Q[y+1]=Q[M[j]],Q[H[j]];
                                                    y=M[j+1];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                    j+=1;
                                                else
                                                    Q[M[j]]=Q[Y[j]]*H[j];
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=33 then
                                            if z<34 then
                                                y,o=Y[j]+1,d(M[j],(N(d(C,(N(K(C,29),7))),536870911)));
                                                local OK=j;
                                                for JK=1,H[OK],1 do
                                                    o=N(d(o,(n(o,13))),536870911);
                                                    o=d(o,(K(o,13)));
                                                    o=N(d(o,(n(o,14))),536870911);
                                                    Y[y]=d(Y[y],(N(K(o,0),127)));
                                                    M[y]=d(M[y],(N(K(o,7),127)));
                                                    H[y]=d(H[y],(N(K(o,14),127)));
                                                    m[y]=d(m[y],(N(K(o,21),127)));
                                                    y=y+1;
                                                end;
                                                m[j]=97;
                                            else
                                                if z==35 then
                                                    j=Q[M[j]];
                                                else
                                                    Q[M[j]]=P[H[j]][Q[Y[j]]];
                                                end;
                                            end;
                                        else
                                            if z>=31 then
                                                if z~=32 then
                                                    local OK,JK,YK=Y[j],d(M[j],(N(d(T,(N(K(T,29),7))),536870911))),x[6];
                                                    local MK=d(YK[OK],193813133);
                                                    YK[OK]=MK;
                                                    YK,OK=x[5],MK+1;
                                                    MK=u(YK,OK);
                                                    local mK,FK;
                                                    if MK<128 then
                                                        mK,FK=MK,OK+1;
                                                    else
                                                        local XK=u(YK,OK+1);
                                                        if XK<128 then
                                                            mK,FK=(MK-128)*128+XK,OK+2;
                                                        else
                                                            local zK=u(YK,OK+2);
                                                            if zK<128 then
                                                                mK,FK=MK-128+(XK-128)*16384+zK*128,OK+3;
                                                            else
                                                                local xK=u(YK,OK+3);
                                                                mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,OK+4;
                                                            end;
                                                        end;
                                                    end;
                                                    MK,OK=JK*16843009,FK+mK;
                                                    local XK=OK-mK%4;
                                                    for zK=FK,XK-1,4 do
                                                        U(YK,zK,(d(a(YK,zK),MK)));
                                                    end;
                                                    for FK=XK,OK-1,1 do
                                                        c(YK,FK,(d(u(YK,FK),JK)));
                                                    end;
                                                    XK,mK,MK=j,j,j;
                                                    Y[j]=135;
                                                    M[XK]=136;
                                                    H[mK]=35;
                                                    m[MK]=97;
                                                else
                                                    local OK,JK=A,_;
                                                    if OK then
                                                        for YK in F,OK,nil do
                                                            local MK=OK[YK];
                                                            if MK then
                                                                MK[6]=MK;
                                                                MK[4]=Q[YK];
                                                                MK[5]=4;
                                                                OK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if JK then
                                                        for YK,MK in F,JK,nil do
                                                            OK=MK[4];
                                                            if JK then
                                                                MK=JK[YK];
                                                                if MK then
                                                                    local mK,FK=YK+OK-1,S(OK);
                                                                    k(Q,YK,mK,1,FK);
                                                                    MK[6]=FK;
                                                                    MK[5]=1;
                                                                    JK[YK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    OK=i[j];
                                                    return false,true,R(OK);
                                                end;
                                            else
                                                C=Q[H[j]];
                                            end;
                                        end;
                                    end;
                                else
                                    if z<42 then
                                        if z>=39 then
                                            if z>=40 then
                                                if z~=41 then
                                                    y=M[j];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                    Q[H[j+1]]=P[M[j+1]];
                                                    j+=1;
                                                else
                                                    Q[H[j]]={};
                                                end;
                                            else
                                                j=if Q[Y[j]]then H[j]else M[j];
                                            end;
                                        else
                                            if z<37 then
                                                y,o,t,v=H[j],Y[j],M[j],d(T,N(K(T,14),262143),(N(K(T,28),15)));
                                                V=y<2097152 and 7 or 14;
                                                p,b=K(y,V),N(y,n(1,V)-1);
                                                local OK=j;
                                                M[OK]=d(t,18,(N(K(v,7),127)));
                                                OK=j;
                                                Y[OK]=d(o,82,(N(v,127)));
                                                OK=j;
                                                m[OK]=d(p,100,(N(K(v,21),127)));
                                                OK=j;
                                                H[OK]=d(b,109,(N(K(v,14),127)));
                                                j-=1;
                                            else
                                                if z==38 then
                                                    y=M[j];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                else
                                                    s+=Z;
                                                    y=if Z<=0 then s>=l else s<=l;
                                                    if y then
                                                        Q[M[j]]=s;
                                                        j=Y[j];
                                                    else
                                                        j=H[j];
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        if z<45 then
                                            if z<43 then
                                                Q[Y[j]]=Q[M[j]]+H[j];elseif z~=44 then
                                                Q[H[j]]=d(Q[M[j]],X[j]);
                                            else
                                                Q[H[j]]=Q[M[j]]~=Y[j];
                                            end;
                                        else
                                            if z<47 then
                                                if z~=46 then
                                                    Q[M[j]]=Q[H[j]][X[j]];
                                                else
                                                    Q[M[j]]=Q[H[j]]==Y[j];
                                                end;
                                            else
                                                if z~=48 then
                                                    Q[Y[j]]=Q[H[j]]-M[j];
                                                else
                                                    Q[H[j]]=P[M[j]];
                                                    Q[H[j+1]]=M[j+1];
                                                    y=Y[j+2];
                                                    Q[y],Q[y+1]=Q[M[j+2]],Q[H[j+2]];
                                                    y=M[j+3];
                                                    o,t,v=Q[y],Q[y+1],Q[y+2];
                                                    Q[y]=o(t,v);
                                                    j+=3;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z<12 then
                                    if z<6 then
                                        if z<3 then
                                            if z>=1 then
                                                if z==2 then
                                                    y,o=Y[j],Q[H[j]];
                                                    Q[y+1]=o;
                                                    Q[y]=o[i[j]];
                                                else
                                                    Q[M[j]]=Q[H[j]]/Y[j];
                                                end;
                                            else
                                                y=P[Y[j]];
                                                y[6][y[5]]=Q[H[j]];
                                            end;
                                        else
                                            if z<4 then
                                                Q[H[j]]=M[j];
                                                y=Y[j+1];
                                                Q[y],Q[y+1]=Q[M[j+1]],Q[H[j+1]];
                                                y=M[j+2];
                                                o,t,v=Q[y],Q[y+1],Q[y+2];
                                                Q[y]=o(t,v);
                                                j+=2;
                                            else
                                                if z~=5 then
                                                    local OK,JK=A,_;
                                                    if OK then
                                                        for YK in F,OK,nil do
                                                            local MK=OK[YK];
                                                            if MK then
                                                                MK[6]=MK;
                                                                MK[4]=Q[YK];
                                                                MK[5]=4;
                                                                OK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if JK then
                                                        for YK,MK in F,JK,nil do
                                                            OK=MK[4];
                                                            if JK then
                                                                MK=JK[YK];
                                                                if MK then
                                                                    local mK=S(OK);
                                                                    k(Q,YK,YK+OK-1,1,mK);
                                                                    MK[6]=mK;
                                                                    MK[5]=1;
                                                                    JK[YK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    return false,false;
                                                else
                                                    Q[M[j]]=d(Q[Y[j]],Q[H[j]]);
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=9 then
                                            if z>=10 then
                                                if z~=11 then
                                                    Q[M[j]]=C;
                                                else
                                                    Q[H[j]]=#Q[M[j]];
                                                end;
                                            else
                                                Q[H[j]]=P[M[j]][X[j]];
                                            end;
                                        else
                                            if z>=7 then
                                                if z==8 then
                                                    Q[H[j]]=P[M[j]];
                                                    Q[H[j+1]]=M[j+1];
                                                    j+=1;
                                                else
                                                    Q[Y[j]]=J[j]..Q[M[j]];
                                                end;
                                            else
                                                y,o,t=Y[j],M[j],H[j];
                                                v,V,p=y+t-1,y+o,R(Q[y](W(Q,y+1,y+o)));
                                                k(p,1,t,y,Q);
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=18 then
                                        if z>=21 then
                                            if z>=22 then
                                                if z~=23 then
                                                    y=Y[j];
                                                    local OK,JK,YK=s();
                                                    if OK then
                                                        Q[y]=JK;
                                                        Q[y+1]=YK;
                                                        j=M[j];
                                                    else
                                                        j=H[j];
                                                    end;
                                                    o,t,v=OK,JK,YK;
                                                else
                                                    y=M[j];
                                                    Q[y],Q[y+1]=J[j],X[j];
                                                end;
                                            else
                                                if Q[Y[j]]~=Q[M[j]]then
                                                    j=H[j];
                                                end;
                                            end;
                                        else
                                            if z>=19 then
                                                if z~=20 then
                                                    Q[M[j]](X[j]);
                                                else
                                                    local OK,JK=A,_;
                                                    if OK then
                                                        for YK in F,OK,nil do
                                                            local MK=OK[YK];
                                                            if MK then
                                                                MK[6]=MK;
                                                                MK[4]=Q[YK];
                                                                MK[5]=4;
                                                                OK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if JK then
                                                        for YK,MK in F,JK,nil do
                                                            OK=MK[4];
                                                            if JK then
                                                                MK=JK[YK];
                                                                if MK then
                                                                    local mK=S(OK);
                                                                    k(Q,YK,YK+OK-1,1,mK);
                                                                    MK[6]=mK;
                                                                    MK[5]=1;
                                                                    JK[YK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    OK,JK=M[j],H[j];
                                                    return true,true,OK,Q[JK];
                                                end;
                                            else
                                                Q[Y[j]]=Q[M[j]](Q[H[j]]);
                                            end;
                                        end;
                                    else
                                        if z<15 then
                                            if z<13 then
                                                if Q[Y[j]]~=M[j]then
                                                    j=H[j];
                                                end;elseif z==14 then
                                                Q[Y[j]]=i[j];
                                            else
                                                Q[Y[j]][Q[H[j]]]=Q[M[j]];
                                            end;elseif z<16 then
                                            local OK,JK,YK=H[j],M[j],x[6];
                                            local MK=d(YK[OK],193813133);
                                            YK[OK]=MK;
                                            OK,YK=x[5],MK+1;
                                            MK=u(OK,YK);
                                            local mK,FK;
                                            if MK<128 then
                                                mK,FK=MK,YK+1;
                                            else
                                                local XK=u(OK,YK+1);
                                                if XK<128 then
                                                    mK,FK=(MK-128)*128+XK,YK+2;
                                                else
                                                    local zK=u(OK,YK+2);
                                                    if zK<128 then
                                                        mK,FK=MK-128+(XK-128)*16384+zK*128,YK+3;
                                                    else
                                                        local xK=u(OK,YK+3);
                                                        mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,YK+4;
                                                    end;
                                                end;
                                            end;
                                            MK,YK=JK*16843009,FK+mK;
                                            local XK=YK-mK%4;
                                            for zK=FK,XK-1,4 do
                                                U(OK,zK,(d(a(OK,zK),MK)));
                                            end;
                                            for MK=XK,YK-1,1 do
                                                c(OK,MK,(d(u(OK,MK),JK)));
                                            end;
                                            YK,mK,FK=j,j,j;
                                            H[j]=230;
                                            M[YK]=74;
                                            Y[mK]=70;
                                            m[FK]=97;elseif z==17 then
                                            Q[H[j]]=R(Q[M[j]](Q[Y[j]]));
                                        else
                                            Q[Y[j]]=Q[M[j]]==J[j];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z<73 then
                                if z<61 then
                                    if z>=55 then
                                        if z>=58 then
                                            if z>=59 then
                                                if z==60 then
                                                    Q[Y[j]]=T;
                                                else
                                                    Q[M[j]]=Q[Y[j]](W(Q[H[j]],1,Q[H[j]].n));
                                                end;
                                            else
                                                Q[Y[j]][i[j]]=Q[H[j]];
                                            end;elseif z>=56 then
                                            if z==57 then
                                                Q[H[j]]=WK[X[j]][i[j]];
                                            else
                                                I=M[j];
                                                j=H[j]+1;
                                                break;
                                            end;
                                        else
                                            Q[H[j]]=P[M[j]];
                                        end;
                                    else
                                        if z>=52 then
                                            if z<53 then
                                                Q[M[j]]=Q[Y[j]]%Q[H[j]];elseif z~=54 then
                                                Q[H[j]]=M[j];
                                            else
                                                j=M[j];
                                            end;
                                        else
                                            if z>=50 then
                                                if z==51 then
                                                    Q[Y[j]]=Q[H[j]]-i[j];
                                                else
                                                    y=P[Y[j]];
                                                    Q[M[j]]=y[6][y[5]];
                                                end;
                                            else
                                                y,o,t=H[j],Y[j],M[j];
                                                v=y+o;
                                                Q[y]=R(Q[y](W(Q,y+1,v)));
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=67 then
                                        if z>=70 then
                                            if z<71 then
                                                y,o=H[j]+1,Y[j];
                                                local OK=j;
                                                for JK=1,M[OK],1 do
                                                    o=N(d(o,(n(o,13))),536870911);
                                                    o=d(o,(K(o,13)));
                                                    o=N(d(o,(n(o,14))),536870911);
                                                    Y[y]=d(Y[y],(N(K(o,0),127)));
                                                    M[y]=d(M[y],(N(K(o,7),127)));
                                                    H[y]=d(H[y],(N(K(o,14),127)));
                                                    m[y]=d(m[y],(N(K(o,21),127)));
                                                    y=y+1;
                                                end;
                                                m[j]=97;
                                            else
                                                if z~=72 then
                                                    if not(Q[Y[j]]<=Q[H[j]])then
                                                        j=M[j];
                                                    end;
                                                else
                                                    y,o,t=M[j],Y[j],H[j];
                                                    v=y+o;
                                                    V=Q[v];
                                                    p=V.n;
                                                    b=o+p-1;
                                                    V.n=b;
                                                    k(V,1,p,o,V);
                                                    k(Q,y+1,v-1,1,V);
                                                    Q[y]=R(Q[y](W(V,1,V.n)));
                                                end;
                                            end;
                                        else
                                            if z<68 then
                                                Q[M[j]]=Q[Y[j]]<=Q[H[j]];
                                            else
                                                if z==69 then
                                                    j=if Q[H[j]]then Y[j]else M[j];
                                                else
                                                    Q[H[j]]=P[M[j]];
                                                    y=Y[j+1];
                                                    Q[y],Q[y+1]=Q[M[j+1]],Q[H[j+1]];
                                                    j+=1;
                                                end;
                                            end;
                                        end;
                                    else
                                        if z>=64 then
                                            if z>=65 then
                                                if z~=66 then
                                                    y=Y[j];
                                                    Q[y],Q[y+1]=i[j],H[j];
                                                else
                                                    Q[H[j]]=P[M[j]];
                                                    Q[H[j+1]]=M[j+1];
                                                    y=Y[j+2];
                                                    Q[y],Q[y+1]=Q[M[j+2]],Q[H[j+2]];
                                                    j+=2;
                                                end;
                                            else
                                                y=M[j];
                                                o,t,v,V=Q[y],Q[y+1],Q[y+2],Q[y+3];
                                                Q[y]=o(t,v,V);
                                            end;
                                        else
                                            if z>=62 then
                                                if z~=63 then
                                                    y,o=Y[j]+1,d(M[j],(N(d(T,(N(K(T,29),7))),536870911)));
                                                    local OK=j;
                                                    for JK=1,H[OK],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        Y[y]=d(Y[y],(N(K(o,0),127)));
                                                        M[y]=d(M[y],(N(K(o,7),127)));
                                                        H[y]=d(H[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=97;
                                                else
                                                    y=P[Y[j]];
                                                    y[6][y[5]]=i[j];
                                                end;
                                            else
                                                Q[M[j]]=Q[Y[j]]+Q[H[j]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=85 then
                                    if z>=91 then
                                        if z>=94 then
                                            if z>=96 then
                                                if z~=97 then
                                                    f={[8]=s,[7]=Z,[6]=e,[5]=l,[9]=f};
                                                    y=H[j];
                                                    Z=Q[y+2]+0;
                                                    l=Q[y+1]+0;
                                                    s=Q[y]-Z;
                                                    j=Y[j];
                                                else
                                                end;
                                            else
                                                if z==95 then
                                                    Q[M[j]]=Q[H[j]]..Q[Y[j]];
                                                else
                                                    local OK,JK,YK=Y[j],d(M[j],(N(d(C,(N(K(C,29),7))),536870911))),x[6];
                                                    local MK=d(YK[OK],193813133);
                                                    YK[OK]=MK;
                                                    OK,YK=x[5],MK+1;
                                                    MK=u(OK,YK);
                                                    local mK,FK;
                                                    if MK<128 then
                                                        mK,FK=MK,YK+1;
                                                    else
                                                        local XK=u(OK,YK+1);
                                                        if XK<128 then
                                                            mK,FK=(MK-128)*128+XK,YK+2;
                                                        else
                                                            local zK=u(OK,YK+2);
                                                            if zK<128 then
                                                                mK,FK=MK-128+(XK-128)*16384+zK*128,YK+3;
                                                            else
                                                                local xK=u(OK,YK+3);
                                                                mK,FK=(MK-128)*16384+(XK-128)*128+(zK-128)*2097152+xK%128+(xK-xK%128)*2097152,YK+4;
                                                            end;
                                                        end;
                                                    end;
                                                    MK,YK=JK*16843009,FK+mK;
                                                    local XK=YK-mK%4;
                                                    for zK=FK,XK-1,4 do
                                                        U(OK,zK,(d(a(OK,zK),MK)));
                                                    end;
                                                    for MK=XK,YK-1,1 do
                                                        c(OK,MK,(d(u(OK,MK),JK)));
                                                    end;
                                                    XK,JK,mK=j,j,j;
                                                    Y[j]=54;
                                                    M[XK]=16;
                                                    H[JK]=76;
                                                    m[mK]=97;
                                                end;
                                            end;
                                        else
                                            if z>=92 then
                                                if z~=93 then
                                                    if not(Q[Y[j]]<Q[H[j]])then
                                                        j=M[j];
                                                    end;
                                                else
                                                    y=M[j];
                                                    Q[y],Q[y+1]=Y[j],H[j];
                                                end;
                                            else
                                                Q[M[j]]=not Q[Y[j]];
                                            end;
                                        end;
                                    else
                                        if z>=88 then
                                            if z>=89 then
                                                if z==90 then
                                                    y,o,t=H[j],Y[j],M[j];
                                                    v=Q[y];
                                                    k(Q,y+1,y+o,t+1,v);
                                                else
                                                    Q[H[j]]=N(Q[Y[j]],M[j]);
                                                end;
                                            else
                                                Q[M[j]]=Q[Y[j]]==Q[H[j]];
                                            end;
                                        else
                                            if z>=86 then
                                                if z==87 then
                                                    Q[Y[j]]=Q[M[j]]//H[j];
                                                else
                                                    Q[M[j]]=Q[H[j]][Q[Y[j]]];
                                                end;
                                            else
                                                local OK,JK=A,_;
                                                if OK then
                                                    for YK in F,OK,nil do
                                                        local MK=OK[YK];
                                                        if MK then
                                                            MK[6]=MK;
                                                            MK[4]=Q[YK];
                                                            MK[5]=4;
                                                            OK[YK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if JK then
                                                    for YK,MK in F,JK,nil do
                                                        OK=MK[4];
                                                        if JK then
                                                            MK=JK[YK];
                                                            if MK then
                                                                local mK,FK=YK+OK-1,S(OK);
                                                                k(Q,YK,mK,1,FK);
                                                                MK[6]=FK;
                                                                MK[5]=1;
                                                                JK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                JK=Q[H[j]];
                                                return false,true,R(JK);
                                            end;
                                        end;
                                    end;
                                else
                                    if z<79 then
                                        if z>=76 then
                                            if z<77 then
                                                Q[M[j]]=WK[X[j]];elseif z==78 then
                                                j=Q[Y[j]];elseif not(M[j]<=Q[H[j]])then
                                                j=Y[j];
                                            end;
                                        else
                                            if z<74 then
                                                y,o,t=H[j],M[j],Y[j];
                                                v,V=y+t-1,y+o;
                                                p=Q[V];
                                                b=p.n;
                                                G=o+b-1;
                                                p.n=G;
                                                k(p,1,b,o,p);
                                                k(Q,y+1,V-1,1,p);
                                                E=R(Q[y](W(p,1,p.n)));
                                                k(E,1,t,y,Q);elseif z~=75 then
                                                local OK,JK=A,_;
                                                if OK then
                                                    for YK in F,OK,nil do
                                                        local MK=OK[YK];
                                                        if MK then
                                                            MK[6]=MK;
                                                            MK[4]=Q[YK];
                                                            MK[5]=4;
                                                            OK[YK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if JK then
                                                    for YK,MK in F,JK,nil do
                                                        OK=MK[4];
                                                        if JK then
                                                            MK=JK[YK];
                                                            if MK then
                                                                local mK=S(OK);
                                                                k(Q,YK,YK+OK-1,1,mK);
                                                                MK[6]=mK;
                                                                MK[5]=1;
                                                                JK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                OK,JK=H[j],Q[Y[j]];
                                                return true,true,OK,R(JK);
                                            else
                                                local OK,JK=A,_;
                                                if OK then
                                                    for YK in F,OK,nil do
                                                        local MK=OK[YK];
                                                        if MK then
                                                            MK[6]=MK;
                                                            MK[4]=Q[YK];
                                                            MK[5]=4;
                                                            OK[YK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if JK then
                                                    for YK,MK in F,JK,nil do
                                                        OK=MK[4];
                                                        if JK then
                                                            MK=JK[YK];
                                                            if MK then
                                                                local mK,FK=YK+OK-1,S(OK);
                                                                k(Q,YK,mK,1,FK);
                                                                MK[6]=FK;
                                                                MK[5]=1;
                                                                JK[YK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                OK=Y[j];
                                                return false,true,Q[OK];
                                            end;
                                        end;
                                    else
                                        if z>=82 then
                                            if z<83 then
                                                local OK;
                                                local JK,YK,MK,mK,FK=Y[j],J[j],i[j],A,_;
                                                local XK,zK,xK=MK[-1];
                                                if XK then
                                                    local iK=#XK/3;
                                                    if iK>0 then
                                                        OK,zK,xK={},mK,FK;
                                                        for kK=1,iK,1 do
                                                            local iK=(kK-1)*3;
                                                            local hK,TK=XK[iK+1],XK[iK+3];
                                                            if hK==0 then
                                                                zK=zK or{};
                                                                local CK=zK[TK];
                                                                if CK then
                                                                 else
                                                                    CK={[6]=Q,[5]=TK};
                                                                    zK[TK]=CK;
                                                                end;
                                                                OK[kK]=CK;
                                                            else
                                                                if hK==1 then
                                                                    OK[kK]=Q[TK];
                                                                else
                                                                    if hK==3 then
                                                                        OK[kK]=P[TK];
                                                                    else
                                                                        if hK==2 then
                                                                            xK=xK or{};
                                                                            local hK=xK[TK];
                                                                            if hK then
                                                                             else
                                                                                hK={[5]=TK,[4]=XK[iK+2],[6]=Q};
                                                                                xK[TK]=hK;
                                                                            end;
                                                                            OK[kK]=hK;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        zK,xK=mK,FK;
                                                    end;
                                                else
                                                    zK,xK=mK,FK;
                                                end;
                                                mK=MK[0];
                                                MK[mK]=OK;
                                                FK=YK(W(MK,1,MK[-2]));
                                                MK[mK]=nil;
                                                Q[JK]=FK;
                                                A,_=zK,xK;
                                            else
                                                if z~=84 then
                                                    Q[M[j]]=gK(Q[Y[j]],Q[H[j]]);
                                                else
                                                    y=Y[j];
                                                    Q[y],Q[y+1]=Q[M[j]],Q[H[j]];
                                                end;
                                            end;
                                        else
                                            if z>=80 then
                                                if z==81 then
                                                    if Q[Y[j]]~=i[j]then
                                                        j=H[j];
                                                    end;
                                                else
                                                    local z,OK=A,_;
                                                    if z then
                                                        for JK in F,z,nil do
                                                            local YK=z[JK];
                                                            if YK then
                                                                YK[6]=YK;
                                                                YK[4]=Q[JK];
                                                                YK[5]=4;
                                                                z[JK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if OK then
                                                        for JK,YK in F,OK,nil do
                                                            z=YK[4];
                                                            if OK then
                                                                YK=OK[JK];
                                                                if YK then
                                                                    local MK=S(z);
                                                                    k(Q,JK,JK+z-1,1,MK);
                                                                    YK[6]=MK;
                                                                    YK[5]=1;
                                                                    OK[JK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    z,OK=J[j],X[j];
                                                    return false,true,R(z,OK);
                                                end;
                                            else
                                                Q[M[j]]();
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
                if I==241 then
                    while true do
                        local z=m[j];
                        if z<41 then
                            if z>=20 then
                                if z<30 then
                                    if z<25 then
                                        if z>=22 then
                                            if z<23 then
                                                if Q[H[j]]~=Q[Y[j]]then
                                                    j=M[j];
                                                end;elseif z==24 then
                                                Q[H[j]]={};
                                            else
                                                local I,OK,JK=M[j],d(H[j],(N(d(T,(N(K(T,29),7))),536870911))),x[6];
                                                local YK=d(JK[I],193813133);
                                                JK[I]=YK;
                                                JK,I=x[5],YK+1;
                                                YK=u(JK,I);
                                                local MK,mK;
                                                if YK<128 then
                                                    MK,mK=YK,I+1;
                                                else
                                                    local FK=u(JK,I+1);
                                                    if FK<128 then
                                                        MK,mK=(YK-128)*128+FK,I+2;
                                                    else
                                                        local XK=u(JK,I+2);
                                                        if XK<128 then
                                                            MK,mK=YK-128+(FK-128)*16384+XK*128,I+3;
                                                        else
                                                            local gK=u(JK,I+3);
                                                            MK,mK=(YK-128)*16384+(FK-128)*128+(XK-128)*2097152+gK%128+(gK-gK%128)*2097152,I+4;
                                                        end;
                                                    end;
                                                end;
                                                I,YK=OK*16843009,mK+MK;
                                                local FK=YK-MK%4;
                                                for MK=mK,FK-1,4 do
                                                    U(JK,MK,(d(a(JK,MK),I)));
                                                end;
                                                for MK=FK,YK-1,1 do
                                                    c(JK,MK,(d(u(JK,MK),OK)));
                                                end;
                                                I,YK,FK=j,j,j;
                                                M[j]=136;
                                                H[I]=183;
                                                Y[YK]=70;
                                                m[FK]=35;
                                            end;
                                        else
                                            if z==21 then
                                                y=H[j];
                                                o,t,v=Q[y],Q[y+1],Q[y+2];
                                                Q[y]=o(t,v);
                                            else
                                                local I,OK,JK=M[j],d(H[j],(N(d(C,(N(K(C,29),7))),536870911))),x[6];
                                                local YK=d(JK[I],193813133);
                                                JK[I]=YK;
                                                I,JK=x[5],YK+1;
                                                YK=u(I,JK);
                                                local x,MK;
                                                if YK<128 then
                                                    x,MK=YK,JK+1;
                                                else
                                                    local mK=u(I,JK+1);
                                                    if mK<128 then
                                                        x,MK=(YK-128)*128+mK,JK+2;
                                                    else
                                                        local FK=u(I,JK+2);
                                                        if FK<128 then
                                                            x,MK=YK-128+(mK-128)*16384+FK*128,JK+3;
                                                        else
                                                            local XK=u(I,JK+3);
                                                            x,MK=(YK-128)*16384+(mK-128)*128+(FK-128)*2097152+XK%128+(XK-XK%128)*2097152,JK+4;
                                                        end;
                                                    end;
                                                end;
                                                YK,JK=OK*16843009,MK+x;
                                                local mK=JK-x%4;
                                                for x=MK,mK-1,4 do
                                                    U(I,x,(d(a(I,x),YK)));
                                                end;
                                                for x=mK,JK-1,1 do
                                                    c(I,x,(d(u(I,x),OK)));
                                                end;
                                                OK,JK,MK=j,j,j;
                                                M[j]=92;
                                                H[OK]=134;
                                                Y[JK]=37;
                                                m[MK]=35;
                                            end;
                                        end;
                                    else
                                        if z<27 then
                                            if z==26 then
                                                local x,I=A,_;
                                                if x then
                                                    for u in F,x,nil do
                                                        local U=x[u];
                                                        if U then
                                                            U[6]=U;
                                                            U[4]=Q[u];
                                                            U[5]=4;
                                                            x[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if I then
                                                    for u,U in F,I,nil do
                                                        x=U[4];
                                                        if I then
                                                            U=I[u];
                                                            if U then
                                                                local a,c=u+x-1,S(x);
                                                                k(Q,u,a,1,c);
                                                                U[6]=c;
                                                                U[5]=1;
                                                                I[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                x,I=i[j],X[j];
                                                return false,true,R(x,I);
                                            else
                                                Q[M[j]]=n(Q[Y[j]],H[j]);
                                            end;
                                        else
                                            if z<28 then
                                                j=Q[H[j]];
                                            else
                                                if z==29 then
                                                    j=Y[j];
                                                else
                                                    y=P[Y[j]];
                                                    y[6][y[5]]=Q[H[j]];
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    if z<35 then
                                        if z>=32 then
                                            if z>=33 then
                                                if z~=34 then
                                                    if not(Q[M[j]]<Y[j])then
                                                        j=H[j];
                                                    end;
                                                else
                                                    local x,I=A,_;
                                                    if x then
                                                        for u in F,x,nil do
                                                            local U=x[u];
                                                            if U then
                                                                U[6]=U;
                                                                U[4]=Q[u];
                                                                U[5]=4;
                                                                x[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if I then
                                                        for u,U in F,I,nil do
                                                            x=U[4];
                                                            if I then
                                                                U=I[u];
                                                                if U then
                                                                    local a=S(x);
                                                                    k(Q,u,u+x-1,1,a);
                                                                    U[6]=a;
                                                                    U[5]=1;
                                                                    I[u]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    I=M[j];
                                                    return false,true,Q[I];
                                                end;
                                            else
                                                local x,I=A,_;
                                                if x then
                                                    for u in F,x,nil do
                                                        local U=x[u];
                                                        if U then
                                                            U[6]=U;
                                                            U[4]=Q[u];
                                                            U[5]=4;
                                                            x[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if I then
                                                    for u,U in F,I,nil do
                                                        x=U[4];
                                                        if I then
                                                            U=I[u];
                                                            if U then
                                                                local a,c=u+x,S(x);
                                                                k(Q,u,a-1,1,c);
                                                                U[6]=c;
                                                                U[5]=1;
                                                                I[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                I,x=M[j],Q[H[j]];
                                                return true,true,I,R(x);
                                            end;elseif z~=31 then
                                            j=if Q[H[j]]then M[j]else Y[j];elseif Q[M[j]]~=J[j]then
                                            j=Y[j];
                                        end;
                                    else
                                        if z<38 then
                                            if z>=36 then
                                                if z~=37 then
                                                    if not(Q[Y[j]]<Q[H[j]])then
                                                        j=M[j];
                                                    end;
                                                else
                                                    Q[M[j]]=X[j];
                                                end;
                                            end;
                                        else
                                            if z<39 then
                                                Q[M[j]]=Q[H[j]][X[j]];
                                            else
                                                if z~=40 then
                                                    if A then
                                                        local x,I=A,Y[j];
                                                        local u=x[I];
                                                        if u then
                                                            u[6]=u;
                                                            u[4]=Q[I];
                                                            u[5]=4;
                                                            x[I]=nil;
                                                        end;
                                                        x,I=A,M[j];
                                                        u=x[I];
                                                        if u then
                                                            u[6]=u;
                                                            u[4]=Q[I];
                                                            u[5]=4;
                                                            x[I]=nil;
                                                        end;
                                                        u,I=A,H[j];
                                                        x=u[I];
                                                        if x then
                                                            x[6]=x;
                                                            x[4]=Q[I];
                                                            x[5]=4;
                                                            u[I]=nil;
                                                        end;
                                                    end;
                                                else
                                                    y=Y[j];
                                                    Q[y],Q[y+1]=Q[H[j]],Q[M[j]];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if z>=10 then
                                    if z>=15 then
                                        if z<17 then
                                            if z~=16 then
                                                y=M[j];
                                                o,t,v,V=Q[y],Q[y+1],Q[y+2],Q[y+3];
                                                Q[y]=o(t,v,V);
                                            else
                                                y=Y[j];
                                                t=y+H[j];
                                                local x,I=A,_;
                                                if x then
                                                    for u in F,x,nil do
                                                        local U=x[u];
                                                        if U then
                                                            U[6]=U;
                                                            U[4]=Q[u];
                                                            U[5]=4;
                                                            x[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if I then
                                                    for u,U in F,I,nil do
                                                        x=U[4];
                                                        if I then
                                                            U=I[u];
                                                            if U then
                                                                local a,c=u+x-1,S(x);
                                                                k(Q,u,a,1,c);
                                                                U[6]=c;
                                                                U[5]=1;
                                                                I[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return true,false,y,t;
                                            end;
                                        else
                                            if z>=18 then
                                                if z==19 then
                                                    local x,I=A,_;
                                                    if x then
                                                        for u in F,x,nil do
                                                            local U=x[u];
                                                            if U then
                                                                U[6]=U;
                                                                U[4]=Q[u];
                                                                U[5]=4;
                                                                x[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if I then
                                                        for u,U in F,I,nil do
                                                            x=U[4];
                                                            if I then
                                                                U=I[u];
                                                                if U then
                                                                    local a=S(x);
                                                                    k(Q,u,u+x-1,1,a);
                                                                    U[6]=a;
                                                                    U[5]=1;
                                                                    I[u]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    I=Q[M[j]];
                                                    return false,true,R(I);
                                                else
                                                    y=M[j];
                                                    Q[y],Q[y+1]=Q[H[j]],Y[j];
                                                end;
                                            else
                                                Q[M[j]]=T;
                                            end;
                                        end;
                                    else
                                        if z<12 then
                                            if z~=11 then
                                                y=Y[j];
                                                Q[y],Q[y+1]=M[j],H[j];
                                            else
                                                Q[H[j]]=Q[Y[j]]==i[j];
                                            end;
                                        else
                                            if z<13 then
                                                Q[H[j]]=Q[M[j]]();elseif z==14 then
                                                C=Q[Y[j]];
                                            else
                                                Q[Y[j]]=Q[M[j]]~=J[j];
                                            end;
                                        end;
                                    end;
                                else
                                    if z>=5 then
                                        if z>=7 then
                                            if z>=8 then
                                                if z~=9 then
                                                    j=if Q[Y[j]]then H[j]else M[j];
                                                else
                                                    Q[H[j]][X[j]]=Q[M[j]];
                                                end;
                                            else
                                                Q[Y[j]]=Q[H[j]]~=M[j];
                                            end;elseif z==6 then
                                            Q[H[j]]=#Q[Y[j]];
                                        else
                                            Q[H[j]](Q[M[j]]);
                                        end;
                                    else
                                        if z<2 then
                                            if z==1 then
                                                s+=Z;
                                                y=if Z<=0 then s>=l else s<=l;
                                                if y then
                                                    Q[Y[j]]=s;
                                                    j=H[j];
                                                else
                                                    j=M[j];
                                                end;
                                            else
                                                Q[H[j]]=Q[Y[j]][Q[M[j]]];
                                            end;
                                        else
                                            if z<3 then
                                                y,o,t=M[j],Y[j],H[j];
                                                v,V=y+t-1,y+o;
                                                p=Q[V];
                                                b=p.n;
                                                G=o+b-1;
                                                p.n=G;
                                                k(p,1,b,o,p);
                                                k(Q,y+1,V-1,1,p);
                                                E=R(Q[y](W(p,1,p.n)));
                                                k(E,1,t,y,Q);
                                            else
                                                if z==4 then
                                                    local x,I=A,_;
                                                    if x then
                                                        for u in F,x,nil do
                                                            local U=x[u];
                                                            if U then
                                                                U[6]=U;
                                                                U[4]=Q[u];
                                                                U[5]=4;
                                                                x[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if I then
                                                        for u,U in F,I,nil do
                                                            x=U[4];
                                                            if I then
                                                                U=I[u];
                                                                if U then
                                                                    local a,c=u+x,S(x);
                                                                    k(Q,u,a-1,1,c);
                                                                    U[6]=c;
                                                                    U[5]=1;
                                                                    I[u]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    x=i[j];
                                                    return false,true,R(x);
                                                else
                                                    f={[8]=s,[7]=Z,[6]=e,[5]=l,[9]=f};
                                                    y=Y[j];
                                                    Z=Q[y+2]+0;
                                                    l=Q[y+1]+0;
                                                    s=Q[y]-Z;
                                                    j=H[j];
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if z>=61 then
                                if z<71 then
                                    if z<66 then
                                        if z>=63 then
                                            if z<64 then
                                                Q[M[j]]();elseif z==65 then
                                                Q[H[j]]=Q[M[j]]+Y[j];
                                            else
                                                Q[Y[j]]=Q[H[j]]..i[j];
                                            end;elseif z==62 then
                                            Q[M[j]](X[j]);
                                        else
                                            Q[M[j]]=Q[H[j]](X[j]);
                                        end;
                                    else
                                        if z<68 then
                                            if z~=67 then
                                                y,o,t=H[j],M[j],Y[j];
                                                v=y+o;
                                                Q[y]=R(Q[y](W(Q,y+1,v)));
                                            else
                                                local x,I=A,_;
                                                if x then
                                                    for u in F,x,nil do
                                                        local U=x[u];
                                                        if U then
                                                            U[6]=U;
                                                            U[4]=Q[u];
                                                            U[5]=4;
                                                            x[u]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if I then
                                                    for u,U in F,I,nil do
                                                        x=U[4];
                                                        if I then
                                                            U=I[u];
                                                            if U then
                                                                local a,c=u+x-1,S(x);
                                                                k(Q,u,a,1,c);
                                                                U[6]=c;
                                                                U[5]=1;
                                                                I[u]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                x,I=J[j],Q[M[j]];
                                                return false,true,R(x,I);
                                            end;
                                        else
                                            if z>=69 then
                                                if z~=70 then
                                                    if not(Q[M[j]]<=Q[H[j]])then
                                                        j=Y[j];
                                                    end;
                                                else
                                                    Q[H[j]]=not Q[Y[j]];
                                                end;
                                            else
                                                y,o,t,v=Y[j],H[j],d(T,N(K(T,14),262143),(N(K(T,28),15))),M[j];
                                                V=y<16384 and 7 or(y<2097152 and 14 or 21);
                                                p,b=K(y,V),N(y,n(1,V)-1);
                                                local x=j;
                                                Y[x]=d(b,13,(N(K(t,14),127)));
                                                x=j;
                                                m[x]=d(p,112,(N(K(t,21),127)));
                                                x=j;
                                                H[x]=d(o,58,(N(K(t,7),127)));
                                                x=j;
                                                M[x]=d(v,40,(N(t,127)));
                                                j-=1;
                                            end;
                                        end;
                                    end;
                                else
                                    local x,I,u,U=t,v,V,p;
                                    if z>=76 then
                                        if z>=79 then
                                            if z>=80 then
                                                if z==81 then
                                                    Q[Y[j]]=Q[H[j]](W(Q[M[j]],1,Q[M[j]].n));
                                                else
                                                    y,o=M[j]+1,d(H[j],(N(d(C,(N(K(C,29),7))),536870911)));
                                                    local a=j;
                                                    for c=1,Y[a],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        M[y]=d(M[y],(N(K(o,0),127)));
                                                        H[y]=d(H[y],(N(K(o,7),127)));
                                                        Y[y]=d(Y[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=35;
                                                end;
                                            else
                                                local a,c=A,_;
                                                if a then
                                                    for E in F,a,nil do
                                                        local G=a[E];
                                                        if G then
                                                            G[6]=G;
                                                            G[4]=Q[E];
                                                            G[5]=4;
                                                            a[E]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if c then
                                                    for E,G in F,c,nil do
                                                        a=G[4];
                                                        if c then
                                                            G=c[E];
                                                            if G then
                                                                local OK=S(a);
                                                                k(Q,E,E+a-1,1,OK);
                                                                G[6]=OK;
                                                                G[5]=1;
                                                                c[E]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return false,false;
                                            end;
                                        else
                                            if z>=77 then
                                                if z==78 then
                                                    Q[M[j]]=WK[J[j]];
                                                else
                                                    Q[Y[j]]=Q[H[j]](Q[M[j]]);
                                                end;
                                            else
                                                Q[Y[j]][Q[M[j]]]=Q[H[j]];
                                            end;
                                        end;
                                    else
                                        local a,c=y,o;
                                        if z>=73 then
                                            if z>=74 then
                                                if z==75 then
                                                    Q[M[j]]=Q[Y[j]]%J[j];
                                                else
                                                    y,o=H[j],M[j];
                                                    t=y+o;
                                                    v=Q[t];
                                                    V=v.n;
                                                    local E,G=A,_;
                                                    if E then
                                                        for OK in F,E,nil do
                                                            local JK=E[OK];
                                                            if JK then
                                                                JK[6]=JK;
                                                                JK[4]=Q[OK];
                                                                JK[5]=4;
                                                                E[OK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                    if G then
                                                        for OK,JK in F,G,nil do
                                                            E=JK[4];
                                                            if G then
                                                                JK=G[OK];
                                                                if JK then
                                                                    local YK,MK=OK+E-1,S(E);
                                                                    k(Q,OK,YK,1,MK);
                                                                    JK[6]=MK;
                                                                    JK[5]=1;
                                                                    G[OK]=nil;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    v.n=o+V-1;
                                                    k(v,1,V,o,v);
                                                    k(Q,y+1,t-1,1,v);
                                                    return true,true,y,v;
                                                end;
                                            else
                                                local E,G=A,_;
                                                if E then
                                                    for OK in F,E,nil do
                                                        local JK=E[OK];
                                                        if JK then
                                                            JK[6]=JK;
                                                            JK[4]=Q[OK];
                                                            JK[5]=4;
                                                            E[OK]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if G then
                                                    for OK,JK in F,G,nil do
                                                        E=JK[4];
                                                        if G then
                                                            JK=G[OK];
                                                            if JK then
                                                                local YK,MK=OK+E-1,S(E);
                                                                k(Q,OK,YK,1,MK);
                                                                JK[6]=MK;
                                                                JK[5]=1;
                                                                G[OK]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                E=M[j];
                                                return true,true,E,R();
                                            end;elseif z==72 then
                                            Q[Y[j]]=Q[M[j]]..Q[H[j]];
                                        else
                                            s=f[8];
                                            l=f[5];
                                            Z=f[7];
                                            e=f[6];
                                            f=f[9];
                                        end;
                                        y,o=a,c;
                                    end;
                                    t,v,V,p=x,I,u,U;
                                end;
                            else
                                if z>=51 then
                                    if z<56 then
                                        if z>=53 then
                                            if z>=54 then
                                                if z==55 then
                                                    y,o,t,v=d(T,N(K(T,14),262143),(N(K(T,28),15))),M[j],Y[j],H[j];
                                                    V=t<2097152 and 7 or 14;
                                                    p,b=N(t,n(1,V)-1),K(t,V);
                                                    local x=j;
                                                    M[x]=d(o,125,(N(y,127)));
                                                    x=j;
                                                    Y[x]=d(p,0,(N(K(y,14),127)));
                                                    x=j;
                                                    m[x]=d(b,24,(N(K(y,21),127)));
                                                    x=j;
                                                    H[x]=d(v,61,(N(K(y,7),127)));
                                                    j-=1;
                                                else
                                                    y,o=M[j]+1,d(H[j],(N(d(T,(N(K(T,29),7))),536870911)));
                                                    local x=j;
                                                    for T=1,Y[x],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        M[y]=d(M[y],(N(K(o,0),127)));
                                                        H[y]=d(H[y],(N(K(o,7),127)));
                                                        Y[y]=d(Y[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=35;
                                                end;
                                            else
                                                Q[H[j]]=d(Q[M[j]],Y[j]);
                                            end;
                                        else
                                            if z~=52 then
                                                y=P[Y[j]];
                                                Q[H[j]]=y[6][y[5]];
                                            else
                                                Q[M[j]]=P[Y[j]][J[j]];
                                            end;
                                        end;
                                    else
                                        if z<58 then
                                            if z~=57 then
                                                local x,T=A,_;
                                                if x then
                                                    for I in F,x,nil do
                                                        local f=x[I];
                                                        if f then
                                                            f[6]=f;
                                                            f[4]=Q[I];
                                                            f[5]=4;
                                                            x[I]=nil;
                                                        end;
                                                    end;
                                                end;
                                                if T then
                                                    for I,f in F,T,nil do
                                                        x=f[4];
                                                        if T then
                                                            f=T[I];
                                                            if f then
                                                                local s=S(x);
                                                                k(Q,I,I+x-1,1,s);
                                                                f[6]=s;
                                                                f[5]=1;
                                                                T[I]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                local x,T,I=Q[M[j]],Q[H[j]],Q[H[j]];
                                                return false,true,R(x,W(T,1,I.n));
                                            else
                                                Q[H[j]]=R(Q[Y[j]](Q[M[j]]));
                                            end;elseif z>=59 then
                                            if z==60 then
                                                Q[Y[j]]=WK[i[j]][J[j]];
                                            else
                                                Q[H[j]]=M[j];
                                            end;
                                        else
                                            Q[H[j]]=Q[M[j]]==Y[j];
                                        end;
                                    end;
                                else
                                    if z<46 then
                                        if z<43 then
                                            if z~=42 then
                                                Q[H[j]]=C;
                                            else
                                                local x;
                                                local T,C,I,f,s=Y[j],i[j],J[j],A,_;
                                                local i,l,Z=I[-1];
                                                if i then
                                                    local e=#i/3;
                                                    if e>0 then
                                                        x,l,Z={},f,s;
                                                        for u=1,e,1 do
                                                            local e=(u-1)*3;
                                                            local U,a=i[e+1],i[e+3];
                                                            if U==0 then
                                                                l=l or{};
                                                                local c=l[a];
                                                                if c then
                                                                 else
                                                                    c={[6]=Q,[5]=a};
                                                                    l[a]=c;
                                                                end;
                                                                x[u]=c;
                                                            else
                                                                if U==1 then
                                                                    x[u]=Q[a];
                                                                else
                                                                    if U==3 then
                                                                        x[u]=P[a];
                                                                    else
                                                                        if U==2 then
                                                                            Z=Z or{};
                                                                            local U=Z[a];
                                                                            if U then
                                                                             else
                                                                                U={[5]=a,[4]=i[e+2],[6]=Q};
                                                                                Z[a]=U;
                                                                            end;
                                                                            x[u]=U;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    else
                                                        l,Z=f,s;
                                                    end;
                                                else
                                                    l,Z=f,s;
                                                end;
                                                s=I[0];
                                                I[s]=x;
                                                i=C(W(I,1,I[-2]));
                                                I[s]=nil;
                                                Q[T]=i;
                                                A,_=l,Z;
                                            end;
                                        else
                                            if z>=44 then
                                                if z==45 then
                                                    y,o=H[j]+1,M[j];
                                                    local x=j;
                                                    for i=1,Y[x],1 do
                                                        o=N(d(o,(n(o,13))),536870911);
                                                        o=d(o,(K(o,13)));
                                                        o=N(d(o,(n(o,14))),536870911);
                                                        M[y]=d(M[y],(N(K(o,0),127)));
                                                        H[y]=d(H[y],(N(K(o,7),127)));
                                                        Y[y]=d(Y[y],(N(K(o,14),127)));
                                                        m[y]=d(m[y],(N(K(o,21),127)));
                                                        y=y+1;
                                                    end;
                                                    m[j]=35;
                                                else
                                                    if A then
                                                        local m,x=A,M[j];
                                                        local i=m[x];
                                                        if i then
                                                            i[6]=i;
                                                            i[4]=Q[x];
                                                            i[5]=4;
                                                            m[x]=nil;
                                                        end;
                                                        x,m=A,H[j];
                                                        i=x[m];
                                                        if i then
                                                            i[6]=i;
                                                            i[4]=Q[m];
                                                            i[5]=4;
                                                            x[m]=nil;
                                                        end;
                                                    end;
                                                end;
                                            else
                                                y,o,t=M[j],Y[j],H[j];
                                                v,V,p=y+t-1,y+o,R(Q[y](W(Q,y+1,y+o)));
                                                k(p,1,t,y,Q);
                                            end;
                                        end;
                                    else
                                        if z>=48 then
                                            if z>=49 then
                                                if z~=50 then
                                                    Q[H[j]]=Q[Y[j]];
                                                else
                                                    Q[H[j]]=R(Q[M[j]](X[j]));
                                                end;
                                            else
                                                Q[Y[j]]=P[H[j]];
                                            end;
                                        else
                                            if z~=47 then
                                                y,o,t=Y[j],H[j],M[j];
                                                v=y+o;
                                                V=Q[v];
                                                p=V.n;
                                                b=o+p-1;
                                                V.n=b;
                                                k(V,1,p,o,V);
                                                k(Q,y+1,v-1,1,V);
                                                Q[y]=R(Q[y](W(V,1,V.n)));
                                            else
                                                Q[M[j]]=d(Q[Y[j]],J[j]);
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
                if B then
                    if r then
                        return Q[w](W(L,1,L.n));
                    else
                        return Q[w](W(Q,w+1,L));
                    end;elseif w then
                    if r then
                        return W(w,1,w.n);
                    else
                        return W(Q,w,L);
                    end;
                end;
            else
                local J,Y=A,_;
                if J then
                    for M in F,J,nil do
                        local H=J[M];
                        if H then
                            H[6]=H;
                            H[4]=Q[M];
                            H[5]=4;
                            J[M]=nil;
                        end;
                    end;
                end;
                if Y then
                    for M,H in F,Y,nil do
                        J=H[4];
                        if Y then
                            H=Y[M];
                            if H then
                                local W=S(J);
                                k(Q,M,M+J-1,1,W);
                                H[6]=W;
                                H[5]=1;
                                Y[M]=nil;
                            end;
                        end;
                    end;
                end;
                HK(O,B,j,g);
            end;
        end;
        return h;
    end;
    return q;
end,[92]=buffer.readu32,u7=function(O,O,J,Y,M,H,W,m)
    if Y<=5 then
        local F=1+J;
        return 170,O,J,H,m;elseif Y<=6 then
        local Y=1+0;
        local F=1-Y;
        return 56,{O,W+0,F,Y,nil},J,0,m;
    else
        local Y=M+(m-128)*128;
        return 41,O,J+2,H,Y;
    end;
end,[28]=rawget,[13]=buffer.writestring,[46]=unpack,mo=function(O,J)
    return O[46](J,1,J.n);
end,d7=function(O,J,Y,M,H,W,m,F,X)
    if F<=57 then
        if F<=56 then
            local g,z,x=H[3],H[4],H[2];
            local i,k=g+z,z<=0;
            g,z=i>=x,i<=x;
            x=k and g or not k and z;
            H[3]=i;
            if x then
                return 76,Y,m,i;
            else
                return 123,Y,m,W;
            end;
        else
            local H=128*(W-128)+J;
            return 163,2+Y,m,H;
        end;elseif F<=58 then
        local H=O[71](m,Y);
        if H<128 then
            return 5,Y,H,W;
        else
            return 176,Y,m,H;
        end;elseif F<=59 then
        return O[125](M,1+J%Y,2+J%Y)==W and 62 or 164,Y,m,W;
    else
        local O,J=128*(m-128)+W,2+X;
        return 6,Y,O,W;
    end;
end,_o=function(O,J,Y,M,H,W,m,F,X)
    if m<=1 then
        if m<=0 then
            local g=J-128;
            local z=(Y-128)*16384+(F*128+g);
            return 33,W+3,z,Y,X;
        else
            local g=O[71](M,W+1);
            return 128<=g and 14 or 28,W,J,Y,g;
        end;elseif m<=2 then
        local O=128*(X-128)+H;
        return 13,W+2,J,Y,O;
    else
        local O,M,H=Y-128,(F-128)*16384,X*128;
        local Y=M+O+H;
        return 16,3+W,J,Y,X;
    end;
end,w=function(O,J,Y,M,H,W)
    if W<=148 then
        if W<=147 then
            local m=O[71](J,H);
            return 128<=m and 72 or 126,Y,H,m;
        else
            return 116,Y,1+H,M;
        end;elseif W<=149 then
        return 87,Y[3],H,M;elseif W<=150 then
        local O,J,W=Y[3],Y[2],Y[4];
        local m,F=O+J,J<=0;
        J,O=m>=W,m<=W;
        W=F and J or not F and O;
        Y[3]=m;
        if W then
            return 145,Y,m,M;
        else
            return 46,Y,H,M;
        end;
    else
        return 52,Y[1],H,M;
    end;
end,[22]=string.gsub,[125]=string.sub,[74]=coroutine.isyieldable,[17]=xpcall,[0]=table.clear,n7=function(O,J,Y,M,H,W,m,F,X)
    if Y<=136 then
        if Y<=135 then
            local g,z,x,i=1+m,(140+M)%256,2358021260,0;
            local k,h,T=O[80],O.Qo,O[92](X,i+g);
            k(h,i,(O[57](O.Uo[z],x,T)));
            return 55,H,g,x,O.go[z],4;
        else
            F[J]=O[57](H,M*J);
            return 38,H,m,M,F,J;
        end;elseif Y<=137 then
        local g,z,x,x,i=1+m,(25+M)%256,0,O[80],O.Qo;
        local k=O[92](X,0+g);
        x(i,0,(O[57](O.Uo[z],421075225,k)));
        g=O.go[z];
        return 88,H,m,O[37](O.Qo,H),F,J;elseif Y<=138 then
        local O=(m-128)*128+M;
        return 65,2+H,O,M,F,J;
    else
        return W<=167 and 85 or 50,H,m,M,F,J;
    end;
end,[86]=function(O,J,J,J)
    return function(J,Y,Y)
        local Y=J[1];
        local M=J[2];
        return function(J,H,W)
            local m,F=13;
            local X,g,z,x,i,k,h,T,C,S,Q,j=J,H,W;
            while true do
                H=nil;
                if m<=14 then
                    if m<=6 then
                        if m<=2 then
                            if m<=0 then
                                J=O[71](x,i+1);
                                m,h=J<128 and 22 or 4,J;elseif m<=1 then
                                return X,g;
                            else
                                local J,I=O[71](C,z),z+1;
                                O[29](x,i+k,J,h);
                                m=1;
                            end;elseif m<=4 then
                            if m<=3 then
                                m,i=30,i+1;
                            else
                                W=O[71](x,i+2);
                                m,T=W<128 and 27 or 21,W;
                            end;elseif m<=5 then
                            local J=O[71](C,z+1);
                            m,T=J<128 and 26 or 17,J;
                        else
                            H=(h*g+T)%256;
                            O[96](C,k,(O[57](O[71](x,i+k),z,H)));
                            m,g=29,H;
                        end;elseif m<=10 then
                        if m<=8 then
                            if m<=7 then
                                m,k,z=12,k-128+(h-128)*16384+T*128,z+3;
                            else
                                local J=O[71](C,z+3);
                                m,k,z=12,(k-128)*16384+(h-128)*128+(T-128)*2097152+J%128+(J-J%128)*2097152,z+4;
                            end;elseif m<=9 then
                            m,z=2,z+1;
                        else
                            local J=O[71](C,z+1);
                            m,h=J<128 and 24 or 16,J;
                        end;elseif m<=12 then
                        if m<=11 then
                            m,i=30,i+4;
                        else
                            local J=O[71](C,z);
                            m,h=J<128 and 9 or 5,J;
                        end;elseif m<=13 then
                        local J,W=X[6][g],X[5];
                        local I=J+1;
                        J=O[71](W,I);
                        m,x,i,k=J<128 and 3 or 0,W,I,J;
                    else
                        local J=F[1];
                        m,F=15,J;
                    end;elseif m<=22 then
                    if m<=18 then
                        if m<=16 then
                            if m<=15 then
                                local J,W=k-1,1+0;
                                local I={W,Q-W,nil,J+0,F};
                                m,F=29,I;
                            else
                                local J=O[71](C,z+2);
                                m,T=J<128 and 7 or 8,J;
                            end;elseif m<=17 then
                            local J=O[71](C,z+2);
                            m,S=J<128 and 25 or 19,J;
                        else
                            local J,W,I=F[5],F[4],F[3];
                            local f,s=J+W,W<=0;
                            W,J=f>=I,f<=I;
                            I=s and W or not s and J;
                            F[5]=f;
                            if I then
                                m,j=23,f;
                            else
                                m=14;
                            end;
                        end;elseif m<=20 then
                        if m<=19 then
                            local J=O[71](C,z+3);
                            m,h,z=2,(h-128)*16384+(T-128)*128+(S-128)*2097152+J%128+(J-J%128)*2097152,z+4;
                        else
                            m,z=12,z+1;
                        end;elseif m<=21 then
                        local J=O[71](x,i+3);
                        m,k=11,(k-128)*16384+(h-128)*128+(T-128)*2097152+J%128+(J-J%128)*2097152;
                    else
                        m,k,i=30,(k-128)*128+h,i+2;
                    end;elseif m<=26 then
                    if m<=24 then
                        if m<=23 then
                            local J,W,I=O[80],O[92](x,i+j),Y[6][Y[5]][g];
                            J(C,j,(O[57](W,I,S)));
                            H=M[6][M[5]][g];
                            m,g=18,H;
                        else
                            m,k,z=12,(k-128)*128+h,z+2;
                        end;elseif m<=25 then
                        m,h,z=2,h-128+(T-128)*16384+S*128,z+3;
                    else
                        m,h,z=2,(h-128)*128+T,z+2;
                    end;elseif m<=28 then
                    if m<=27 then
                        m,k,i=30,k-128+(h-128)*16384+T*128,i+3;
                    else
                        local J=F[5];
                        X[7]=O[45](X);
                        local Y,M,W=O:Mo(X,C);
                        local x=O[71](C,W);
                        m,F,X,g,z,k=x<128 and 20 or 10,J,Y,M,W,x;
                    end;elseif m<=29 then
                    local J,Y,M=F[2],F[1],F[4];
                    local W,X=J+Y,Y<=0;
                    J,Y=W>=M,W<=M;
                    M=X and J or not X and Y;
                    F[2]=W;
                    if M then
                        m,k=6,W;
                    else
                        m=28;
                    end;
                else
                    local J,Y=109,113;
                    H=(z+g)%256;
                    local M,W,X=O[64](k),z*16843009,k-k%4;
                    local O,z=X-1,4+0;
                    local x=0-z;
                    local i={F,nil,O+0,z,x};
                    m,F,g,h,T,C,S,Q=18,i,H,J,Y,M,W,X;
                end;
            end;
        end;
    end;
end,[69]=buffer.readu16,[70]=coroutine.resume,f=function(O,J,Y,M,H,W,m,F,X,g,z,x,i)
    if Y<=31 then
        if Y<=30 then
            J[X]=g;
            return 17,x,F,z,J;
        else
            local g=(z-128)*128+M;
            return 38,x,2+F,g,J;
        end;elseif Y<=32 then
        local g=J-128+(16384*(i-128)+X*128);
        return 105,x,F+3,z,g;elseif Y<=33 then
        local Y=O[71](W,F+2);
        return 128<=Y and 153 or 43,Y,F,z,J;
    else
        H[M]=m-m%1;
        return 5,x,F,z,J;
    end;
end,[42]=rawset,[122]=buffer.readi16,Mo=function(O,J,Y)
    local M,H,W,m,F,X,g,z,x,i,k,h,T,C,S,Q,j,I,f,s,l=O:u();
    local Z,e,A,_,K,N,d,n,R,u,q,U,a,P,c,o,D,B,r,w,L,t=H,W,Y,J,m,F,X,g,z,x,i,k,h,T,C,S,Q,j,I,f,s,l;
    while M do
        if Z<=80 then
            if Z<=39 then
                if Z<=19 then
                    if Z<=9 then
                        if Z<=4 then
                            if Z<=1 then
                                Z,K,R=O:t(K,d,Z,R,e);
                            else
                                Z,d,u,a=O:T(d,K,Z,A,U,q,a,u);
                            end;
                        else
                            Z,N,d,q,U,P,B=O:N(r,q,B,c,N,n,U,d,a,P,Z);
                        end;elseif Z<=14 then
                        Z,e,A,K,N,d,n,r=O:W(A,N,L,u,R,K,w,e,d,r,n,Z);elseif Z<=16 then
                        Z,A,N,d=O:M(N,d,n,w,A,Z);
                    else
                        Z,A,d,q,c,B=O:i(D,q,A,e,o,Z,d,K,c,B);
                    end;elseif Z<=29 then
                    if Z<=24 then
                        Z,_,K,N,d,n,c,r,L=O:e(w,Z,A,n,_,d,N,r,L,K,c);
                    else
                        Z,A,K,d,R,P,c,L=O:x(R,Z,o,d,L,K,P,A,c,u);
                    end;elseif Z<=34 then
                    Z,N,d,u,o=O:f(o,Z,q,U,A,a,d,B,r,u,N,D);
                else
                    Z,_,K,d,u,P,r=O:U(r,Z,L,_,A,u,o,P,N,w,c,d,R,K);
                end;elseif Z<=59 then
                if Z<=49 then
                    if Z<=44 then
                        k,I,X,m,H,g,x,F,i=O:g(A,N,_,K,R,q,u,U,d,Z,e);
                        if k==1 then
                            Z,e,_,K,d,R,q,U=I,X,m,H,g,x,F,i;elseif k==2 then
                            return _,A,d;
                        end;
                    else
                        Z,e,K,d,u,U=O:A(d,e,Z,A,U,q,K,u);
                    end;elseif Z<=54 then
                    Z,d,n,q,L=O:S(L,A,d,n,q,Z);
                else
                    Z,A,K,d,U,P,o,w=O:d(K,U,w,o,P,d,A,R,Z);
                end;elseif Z<=69 then
                if Z<=64 then
                    if Z<=61 then
                        Z,d,R,c=O:Q(u,A,q,D,c,o,d,R,Z);
                    else
                        Z,d,P,r=O:b(Z,r,w,P,A,o,c,d,L);
                    end;elseif Z<=66 then
                    Z,d,U,o=O:E(U,A,a,Z,d,o,P);
                else
                    Z,A,N,d,U,t=O:o(d,P,n,a,U,N,t,Z,R,A);
                end;elseif Z<=74 then
                Z,A,d,u,a,c,D,B=O:a(u,c,a,o,B,A,d,D,Z,K);
            else
                Z,e,K,d,R,w=O:C(Z,A,R,u,q,d,K,w,e);
            end;elseif Z<=121 then
            if Z<=100 then
                if Z<=90 then
                    if Z<=85 then
                        Z,A,N,P,w=O:v(e,R,K,d,N,P,w,_,Z,A);
                    else
                        Z,e,N,d,n,q,a,c,B=O:G(e,Z,N,A,q,B,d,c,a,n,D,o);
                    end;elseif Z<=95 then
                    Z,A,K,d,u=O:h(L,A,Z,R,d,u,w,K);
                else
                    Z,R,P,o,r=O:r(c,r,q,P,o,e,A,R,Z,d);
                end;elseif Z<=110 then
                if Z<=105 then
                    if Z<=102 then
                        Z,e,_,q,a=O:Z(N,R,a,P,n,c,e,q,D,U,o,r,Z,_,u,B,K);
                    else
                        Z,e,R,o,D=O:F(P,d,A,R,e,D,o,Z);
                    end;
                else
                    Z,A,K,d,D,r=O:Y(u,w,K,r,R,Z,A,D,d);
                end;elseif Z<=115 then
                Z,e,d,q,a,B,w=O:D(e,B,A,Z,r,w,a,q,d);elseif Z<=118 then
                Z,e,_,N,d,B,r=O:X(r,e,Z,_,B,d,w,N,A);
            else
                Z,d,q,o,r=O:I(Z,o,d,P,D,r,q,L,w,a);
            end;elseif Z<=141 then
            if Z<=131 then
                if Z<=126 then
                    Z,e,K,N,d,R,u,q=O:R(N,R,Z,n,u,K,d,e,A,q);elseif Z<=128 then
                    Z,A,K=O:K(K,R,U,u,Z,A,q);
                else
                    Z,A,K,d,r=O:l(Z,t,r,A,d,L,K,w);
                end;elseif Z<=136 then
                l=Z<=133;
                C,f,W,h,S,s=O:O(a,_,q,Z,l,D,d,e,A);
                Z,_,d,q,a,D=C,f,W,h,S,s;elseif Z<=138 then
                Z,K,d,R,c=O:n(u,K,R,d,o,c,D,Z,q);
            else
                Z,d,q,o=O:s(B,A,D,q,Z,d,o,K);
            end;elseif Z<=151 then
            if Z<=146 then
                Z,_,d,R,u,c=O:J(R,n,N,u,_,d,c,K,Z,A);
            else
                Z,e,d,o=O:w(A,e,o,d,Z);
            end;elseif Z<=156 then
            Z,e,_,K,d=O:q(K,N,e,_,A,Z,d);
        else
            Z,A,N,d,R,q=O:k(A,P,Z,n,a,N,u,K,q,U,d,R);
        end;
    end;
end,[96]=buffer.writeu8,A=function(O,J,Y,M,H,W,m,F,X)
    if M<=46 then
        if M<=45 then
            local g=O[71](H,J);
            return g>=128 and 70 or 162,Y,F,J,X,g;
        else
            return 2,Y[5],F,J,X,W;
        end;elseif M<=47 then
        local g,z=X-128,16384*(m-128);
        local m=g+(W*128+z);
        return 38,Y,F,3+J,m,W;elseif M<=48 then
        return 85,Y,F+1,J,X,W;
    else
        local M=O[71](H,F+1);
        return 128>M and 28 or 141,Y,F,J,M,W;
    end;
end,C=function(O,J,Y,M,H,W,m,F,X,g)
    if J<=77 then
        if J<=75 then
            local z=O[71](Y,2+m);
            return 128>z and 113 or 118,g,F,m,M,z;elseif J<=76 then
            return 128<=X and 53 or 106,g,F,m,M,X;
        else
            return 44,g[2],F,m,M,X;
        end;elseif J<=78 then
        return 86,g,F,m+1,M,X;elseif J<=79 then
        return 38,g,F,m+1,M,X;
    else
        local J=O[71](Y,F+3);
        local O,Y,z,x=16384*(M-128),128*(H-128),2097152*(W-128),J%128;
        local M=Y+2097152*(J-J%128)+(x+O+z);
        return 85,g,F+4,m,M,X;
    end;
end,h=function(O,J,Y,M,H,W,m,F,X)
    if M<=92 then
        if M<=91 then
            return 22,Y,X,1,m;
        else
            return 102,Y,X,1+W,m;
        end;elseif M<=93 then
        local g=W-128;
        local z=16384*(H-128)+m*128+g;
        return 160,Y,X+3,z,m;elseif M<=94 then
        return 101,F-128+(16384*(J-128)+128*Y),X,3+W,m;
    else
        local J=O[71](Y,X+2);
        return 128>J and 93 or 107,Y,X,W,J;
    end;
end,O7=function(O,O,J,Y,M,H)
    if M<=132 then
        local W=H[3];
        Y[O]=J;
        return 168,W,Y;elseif M<=133 then
        local O,J,M=H[3],H[1],H[2];
        local W,m=O+J,J<=0;
        O,J=W>=M,W<=M;
        M=m and O or not m and J;
        H[3]=W;
        if M then
            return 1,H,W;
        else
            return 147,H,Y;
        end;
    else
        return 24,H,1;
    end;
end,o7=function(O,J,Y,M,H,W,m,F,X)
    if Y<=75 then
        return 129,W,1+H,M,X;elseif Y<=76 then
        local Y,g,z=O[125](H,X%J+1,X%J+2),1+X,1+0;
        return 164,{W,nil,g-z,z,M+0},H,M,Y;
    else
        local O,J=M-128,(X-128)*16384;
        local Y,M=128*F+(J+O),m+3;
        return 6,W,H,Y,X;
    end;
end,[85]=bit32.lshift,v7=function(O,J,Y,M,H,W,m,F)
    if F<=84 then
        local X,g,z=m[2],m[4],m[5];
        local x,i=X+g,g<=0;
        g,X=x>=z,x<=z;
        z=i and g or not i and X;
        m[2]=x;
        if z then
            return 109,W,x,M;
        else
            return 46,W,J,M;
        end;elseif F<=85 then
        return Y>125 and 124 or 116,W,J,M;
    else
        local Y=1+J;
        local M,W,W=O[71](H,Y),Y+1,J+2;
        Y=O[71](H,W);
        return Y<128 and 32 or 111,M,W,Y;
    end;
end,go={},Q=function(O,J,Y,M,H,W,m,F,X,g)
    if g<=60 then
        local g,z,x,i=O[71](Y,3+F),(W-128)*16384,(m-128)*128,(H-128)*2097152;
        local H=g%128+2097152*(g-g%128)+(i+x+z);
        return 147,F+4,X,H;
    else
        local H=O[71](Y,3+F);
        local O,Y,m,g,z=(X-128)*16384,128*(J-128),2097152*(M-128),H%128,H%128;
        local J=(H-z)*2097152;
        H=g+O+(J+Y+m);
        return 125,4+F,H,W;
    end;
end,L=function(O,J,Y,M,H,W,m,F)
    if Y<=1 then
        if Y<=0 then
            local X=128*(H-128)+F;
            return 19,2+W,X,M;
        else
            local F=O[71](m,W+2);
            return F>=128 and 15 or 4,W,H,F;
        end;elseif Y<=2 then
        local O,Y,m=J[1],J[2],J[4];
        local F,X=O+Y,Y<=0;
        O,Y=F>=m,F<=m;
        m=X and O or not X and Y;
        J[1]=F;
        if m then
            return 5,W,F,M;
        else
            return 6,W,H,M;
        end;
    else
        return 19,W+1,H,M;
    end;
end,[39]=vector.create,W7=function(O,J,Y,M,H,W,m,F,X,g,z,x,i,k,h)
    if J<=19 then
        Y(F,H,(h(x,z,X)));
        local Y,H=O.go[W],8;
        local F,z,x=O[80],O.Qo,O[92](m,k+H);
        F(z,H,(O[57](X,O.Uo[Y],x)));
        x,z=O.go[Y],O.Qo;
        H,Y,F=O[11](z,i),O[11](z,4),O[11](z,8);
        return 88,O[127](H,Y,F),i;elseif J<=20 then
        O[80](h,M,(O[57](O[92](m,k+M),O.Uo[i],g)));
        return 87,W,O.go[i];
    else
        return 239~=X and 151 or 47,W,i;
    end;
end,[90]=string.match,I7=function(O,J,Y,M,H,W,m,F,X,g)
    if Y<=114 then
        local z=O[71](F,g+1);
        return 128>z and 7 or 2,X,g,M,J,z;elseif Y<=115 then
        local Y,F,z,x=g+1,(M+193)%256,3250700737,0;
        O[80](O.Qo,x,(O[57](O[92](H,x+Y),z,O.Uo[F])));
        return 49,Y,z,O.go[F],4,m;
    else
        return W<=113 and 23 or 153,X,g,M,J,m;
    end;
end,N7=function(O,J,Y,M,H,W,m,F)
    if M<=16 then
        local X=m-128;
        local g=16384*(F-128)+128*J+X;
        return 58,H,3+W,g;elseif M<=17 then
        local M=O[71](J,3+H);
        local X,g,z,x,i=16384*(W-128),128*(Y-128),2097152*(F-128),M%128,M%128;
        local Y=2097152*(M-i);
        M=z+(g+X)+x+Y;
        return 3,H+4,M,m;
    else
        local Y=1+W;
        local M=O[71](J,Y);
        return 128>M and 75 or 143,Y,M,m;
    end;
end,J7=function(O,J,Y,M,H,W,m,F)
    if m<=143 then
        local X=O[71](W,1+H);
        return X>=128 and 11 or 150,X,W,M;elseif m<=144 then
        local H=O[71](W,2+J);
        if H<128 then
            return 77,F,H,M;
        else
            return 105,F,W,H;
        end;
    else
        local O,J,H=Y[3],Y[1],Y[4];
        local m,X=O+J,J<=0;
        J,O=m>=H,m<=H;
        H=X and J or not X and O;
        Y[3]=m;
        if H then
            return 119,F,m,M;
        else
            return 79,F,W,M;
        end;
    end;
end,n=function(O,O,J,Y,M,H,W,m,F,X)
    if F<=137 then
        local F,g=W-128,(H-128)*16384;
        local H=128*m+F+g;
        return 96,J,3+M,Y,H;
    else
        local H=Y-128+(16384*(O-128)+X*128);
        return 85,3+J,M,H,W;
    end;
end,[104]=getmetatable,bo=function(O,J,Y,M)
    local H,W,m,F,X,g,z,x,i,k,h,T=O:j();
    local C,S,Q,j,I,f,s,l,Z,e,A,_,K,N=W,m,J,Y,M,F,X,g,z,x,i,k,h,T;
    while H do
        if C<=15 then
            if C<=7 then
                if C<=3 then
                    C,I,l,_=O:L(S,C,_,l,I,A,Z);
                else
                    C,S,Q,j,I,l,Z=O:y(I,Z,e,s,f,_,j,S,l,A,Q,C);
                end;elseif C<=11 then
                C,S,j,s,l=O:H7(_,j,s,N,l,S,C,A,f,Z);
            else
                C,I,f,s,l,Z,e=O:V7(C,A,Q,e,Z,_,s,I,f,l,j);
            end;elseif C<=23 then
            if C<=19 then
                C,S,j,Z,e,A,_,K,N=O:P7(_,S,I,C,K,l,e,N,j,A,Z);
            else
                C,I,s,l,Z,e=O:c7(s,e,C,I,A,Z,f,l);
            end;elseif C<=27 then
            C,s,l=O:_7(Z,s,l,f,C,I,e,A);
        else
            m,W,T,x,X=O:z7(C,Z,A,I,e);
            if m==1 then
                C,I,Z,e=W,T,x,X;elseif m==2 then
                return Q,j;
            end;
        end;
    end;
end,F=function(O,J,Y,M,H,W,m,F,X)
    if X<=103 then
        local g=O[71](M,Y);
        return 128<=g and 142 or 156,W,g,F,m;elseif X<=104 then
        return J<128 and 121 or 161,W,H,F,m;
    else
        local J=F-13732;
        local Y,M,m=O[95](J),O[95](J),1+0;
        local O=1-m;
        return 17,{J+0,O,W,nil,m},H,Y,M;
    end;
end,[49]=error,[50]=tonumber,c7=function(O,J,Y,M,H,W,m,F,X)
    if M<=21 then
        if M<=20 then
            local g=O[71](W,H+2);
            return 128<=g and 21 or 7,H,J,X,m,g;
        else
            local g,z,x,i=O[71](W,3+H),16384*(X-128),128*(m-128),(Y-128)*2097152;
            local W=z+(g%128+2097152*(g-g%128))+(x+i);
            return 19,H+4,J,W,m,Y;
        end;elseif M<=22 then
        local M=X-128;
        local W=(m-128)*16384+(M+128*Y);
        return 16,H,3+J,W,m,Y;
    else
        local M=O[71](F,1+J);
        return 128>M and 11 or 12,H,J,X,M,Y;
    end;
end,X=function(O,J,Y,M,H,W,m,F,X,g)
    if M<=116 then
        local z=O[71](g,m);
        return 128<=z and 112 or 40,Y,H,X,m,W,z;elseif M<=117 then
        local M,z,x=O[95](H),O[95](H),1+0;
        return 150,{nil,x,1-x,H+0,Y},M,z,m,W,J;
    else
        local M=O[71](g,m+3);
        local O,g,z,x,i=(W-128)*16384,128*(J-128),(F-128)*2097152,M%128,M%128;
        local W=2097152*(M-i);
        M=x+O+(z+(W+g));
        return 116,Y,H,X,4+m,M,J;
    end;
end},{}):Eo(...);