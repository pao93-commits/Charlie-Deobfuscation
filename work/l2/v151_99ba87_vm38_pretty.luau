local __VM=function(U,c,c,s,h,m,f,f,X,A,G,N,v,v,k,O)
    local y,w,Q,e,i,d,g,B,V,I,q,j,R,Y,C,p,_,b=U[85],U[68],U[113],U[90],U[75],U[39],U[115],U[62],U[44],U[56],U[54],U[117],U[2],U[100],U[122],U[13],U.ES,U[40];
    return function(H,H,H,z,z)
        local z,K,S,F,J,D,o,t,M,Z,E,l,n,x,u,L,r,W=y,w,Q,e,i,d,g,B,V,I,q,j,R,Y,C,p,_,b;
        return function(...)
            local y,w,Q=623362456;
            local e,i,d,g=1214077504;
            local B,V,I,q=1492159306;
            local j,R,Y,C,p,_,b,P=557501614;
            local a,T=z(c),K();
            local c,K;
            if f==49 then
                c,K=s,f;
                while true do
                    local UE=h[c];
                    if UE>=40 then
                        if UE<60 then
                            if UE>=50 then
                                if UE>=55 then
                                    if UE>=57 then
                                        if UE>=58 then
                                            if UE~=59 then
                                                a[X[c]]=j;
                                            else
                                                a[X[c]]=a[N[c]]+O[c];
                                            end;
                                        else
                                            a[X[c]]=a[N[c]][G[c]];
                                        end;elseif UE~=56 then
                                        a[X[c]]=a[G[c]]+a[N[c]];
                                    else
                                        local cE=G[c];
                                        if Y then
                                            local sE=Y[cE];
                                            if sE then
                                                sE[5]=sE;
                                                sE[6]=a[cE];
                                                sE[4]=6;
                                                Y[cE]=nil;
                                            end;
                                        end;
                                    end;
                                else
                                    if UE>=52 then
                                        if UE>=53 then
                                            if UE~=54 then
                                                c=a[N[c]];
                                            else
                                                a[X[c]]=a[N[c]]==a[G[c]];
                                            end;
                                        else
                                            local cE,sE,hE=G[c],A[c],X[c];
                                            local mE,fE=S(sE,4294967295),S(hE,4294967295);
                                            local XE,AE,GE,NE=S(mE,65535),F(mE,16),S(fE,65535),F(fE,16);
                                            hE=S(XE*GE+J(S(XE*NE+AE*GE,65535),16),4294967295);
                                            sE=nil;
                                            repeat
                                                fE=hE%4294967296;
                                                if fE~=fE then
                                                    sE=0;
                                                    break;
                                                end;
                                                sE=fE-fE%1;
                                            until true;
                                            a[cE]=sE;
                                        end;
                                    else
                                        if UE==51 then
                                            a[G[c]]=X[c];
                                        else
                                            g=H[X[c]];
                                            g[5][g[4]][a[G[c]]]=a[N[c]];
                                        end;
                                    end;
                                end;
                            else
                                if UE>=45 then
                                    if UE<47 then
                                        if UE==46 then
                                            a[N[c]](a[X[c]]);
                                        else
                                            local cE,sE,hE=X[c],a[G[c]],a[N[c]];
                                            local mE,fE=S(sE,4294967295),S(hE,4294967295);
                                            local sE,hE,XE,AE=S(mE,65535),F(mE,16),S(fE,65535),F(fE,16);
                                            mE=S(sE*XE+J(S(sE*AE+hE*XE,65535),16),4294967295);
                                            AE=nil;
                                            repeat
                                                sE=mE%4294967296;
                                                if sE~=sE then
                                                    AE=0;
                                                    break;
                                                end;
                                                AE=sE-sE%1;
                                            until true;
                                            a[cE]=AE;
                                        end;
                                    else
                                        if UE>=48 then
                                            if UE==49 then
                                                c=if a[X[c]]<=N[c]then G[c]else c;
                                            else
                                                a[G[c]]=a[N[c]]+X[c];
                                            end;
                                        else
                                            g=N[c];
                                            C,_,I=a[g],a[g+1],a[g+2];
                                            a[g]=C(_,I);
                                        end;
                                    end;
                                else
                                    if UE>=42 then
                                        if UE<43 then
                                            a[G[c]]=a[X[c]]%N[c];
                                        else
                                            if UE==44 then
                                                e=a[N[c]];
                                            else
                                                B=a[G[c]];
                                            end;
                                        end;
                                    else
                                        if UE~=41 then
                                            C,g=(D(X[c],(S(D(B,(S(F(B,29),7))),536870911)))),G[c]+1;
                                            for cE=1,N[c],1 do
                                                C=S(D(C,(J(C,13))),536870911);
                                                C=D(C,(F(C,13)));
                                                C=S(D(C,(J(C,14))),536870911);
                                                G[g]=D(G[g],(S(F(C,0),127)));
                                                X[g]=D(X[g],(S(F(C,7),127)));
                                                N[g]=D(N[g],(S(F(C,14),127)));
                                                h[g]=D(h[g],(S(F(C,21),127)));
                                                g=g+1;
                                            end;
                                            h[c]=39;
                                        else
                                            C,g=(D(X[c],(S(D(y,(S(F(y,29),7))),536870911)))),G[c]+1;
                                            for cE=1,N[c],1 do
                                                C=S(D(C,(J(C,13))),536870911);
                                                C=D(C,(F(C,13)));
                                                C=S(D(C,(J(C,14))),536870911);
                                                G[g]=D(G[g],(S(F(C,0),127)));
                                                X[g]=D(X[g],(S(F(C,7),127)));
                                                N[g]=D(N[g],(S(F(C,14),127)));
                                                h[g]=D(h[g],(S(F(C,21),127)));
                                                g=g+1;
                                            end;
                                            h[c]=39;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if UE<70 then
                                if UE>=65 then
                                    if UE<67 then
                                        if UE==66 then
                                            a[X[c]]=y;
                                        else
                                            a[X[c]]=a[G[c]]();
                                        end;
                                    else
                                        if UE<68 then
                                            local cE,sE,hE=O[c];
                                            if cE then
                                                local mE=#cE/3;
                                                if mE>0 then
                                                    sE={};
                                                    local fE,XE=Y,P;
                                                    for AE=1,mE,1 do
                                                        local mE=(AE-1)*3;
                                                        local GE,NE=cE[mE+3],cE[mE+2];
                                                        if GE==2 then
                                                            fE=if not fE then{}else fE;
                                                            local vE,kE=fE[NE];
                                                            if not vE then
                                                                vE={[5]=a,[4]=NE};
                                                                fE[NE]=vE;
                                                                kE=vE;
                                                            else
                                                                kE=vE;
                                                            end;
                                                            sE[AE]=kE;
                                                        else
                                                            if GE==1 then
                                                                sE[AE]=a[NE];
                                                            else
                                                                if GE==3 then
                                                                    sE[AE]=H[NE];
                                                                else
                                                                    if GE==0 then
                                                                        XE=if not XE then{}else XE;
                                                                        local GE,vE=XE[NE];
                                                                        if not GE then
                                                                            GE={[6]=cE[mE+1],[4]=NE,[5]=a};
                                                                            XE[NE]=GE;
                                                                            vE=GE;
                                                                        else
                                                                            vE=GE;
                                                                        end;
                                                                        sE[AE]=vE;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    Y,P,hE=fE,XE,sE;
                                                else
                                                    hE=sE;
                                                end;
                                            else
                                                hE=sE;
                                            end;
                                            C=v[c](nil,nil,hE);
                                            o(C,T);
                                            a[N[c]]=C;
                                            g=hE;
                                        else
                                            if UE~=69 then
                                                a[G[c]]=a[N[c]];
                                            else
                                                g=H[N[c]];
                                                g[5][g[4]]=a[X[c]];
                                            end;
                                        end;
                                    end;
                                else
                                    if UE<62 then
                                        if UE==61 then
                                            a[N[c]]=a[G[c]]*X[c];
                                        else
                                            g,C,_=N[c],{...},X[c];
                                            t(C,1,g-1,_,a);
                                            a[_+g-1]=M(Z(g,...));
                                        end;
                                    else
                                        if UE<63 then
                                            y=a[G[c]];
                                        else
                                            if UE~=64 then
                                                local Z,cE,sE=N[c],a[X[c]];
                                                repeat
                                                    local hE=cE%4294967296;
                                                    if hE~=hE then
                                                        sE=0;
                                                        break;
                                                    end;
                                                    sE=hE-hE%1;
                                                until true;
                                                a[Z]=sE;
                                            else
                                                a[X[c]]=a[G[c]]-a[N[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if UE<75 then
                                    if UE>=72 then
                                        if UE>=73 then
                                            if UE==74 then
                                                g,C,_,I=D(B,S(F(B,14),262143),(S(F(B,28),15))),N[c],G[c],X[c];
                                                d=_<16384 and 7 or(_<2097152 and 14 or 21);
                                                p,R=S(_,J(1,d)-1),F(_,d);
                                                N[c]=D(C,24,(S(F(g,14),127)));
                                                X[c]=D(I,111,(S(F(g,7),127)));
                                                G[c]=D(p,61,(S(g,127)));
                                                h[c]=D(R,79,(S(F(g,21),127)));
                                                c=c-1;
                                            else
                                                a[N[c]]=a[X[c]]-G[c];
                                            end;
                                        else
                                            a[G[c]]=a[X[c]]>=a[N[c]];
                                        end;
                                    else
                                        if UE==71 then
                                            g,C,_=G[c],N[c],X[c];
                                            I,d,p=g+_-1,g+C,M(a[g](E(a,g+1,g+C)));
                                            t(p,1,_,g,a);
                                        else
                                            a[G[c]]=a[X[c]]~=N[c];
                                        end;
                                    end;
                                else
                                    if UE<78 then
                                        if UE<76 then
                                            g=H[G[c]];
                                            g[5][g[4]][a[N[c]]]=v[c];
                                        else
                                            if UE~=77 then
                                                a[G[c]]=a[X[c]](E(a[N[c]],1,a[N[c]].n));
                                            else
                                                a[X[c]]=U[G[c]];
                                            end;
                                        end;
                                    else
                                        if UE<79 then
                                            local Z,cE,sE=G[c],D(X[c],(S(D(B,(S(F(B,29),7))),536870911))),k[4];
                                            local hE=D(sE[Z],223337262);
                                            sE[Z]=hE;
                                            Z,sE=k[7],hE+1;
                                            hE=l(Z,sE);
                                            local mE,fE;
                                            if hE<128 then
                                                mE,fE=hE,sE+1;
                                            else
                                                local XE=l(Z,sE+1);
                                                if XE<128 then
                                                    mE,fE=hE-128+XE*128,sE+2;
                                                else
                                                    local AE=l(Z,sE+2);
                                                    if AE<128 then
                                                        mE,fE=hE-128+(XE-128)*16384+AE*128,sE+3;
                                                    else
                                                        local GE=l(Z,sE+3);
                                                        mE,fE=hE-128+(XE-128)*128+(AE-128)*2097152+GE%128*16384+(GE-GE%128)*2097152,sE+4;
                                                    end;
                                                end;
                                            end;
                                            sE,hE=cE*16843009,fE+mE;
                                            local XE=hE-mE%4;
                                            for mE=fE,XE-1,4 do
                                                n(Z,mE,(D(x(Z,mE),sE)));
                                            end;
                                            for sE=XE,hE-1,1 do
                                                u(Z,sE,(D(l(Z,sE),cE)));
                                            end;
                                            G[c]=156;
                                            X[c]=119;
                                            N[c]=230;
                                            h[c]=39;elseif UE~=80 then
                                            local Z,cE,sE=X[c],G[c],k[4];
                                            local hE=D(sE[Z],223337262);
                                            sE[Z]=hE;
                                            Z,sE=k[7],hE+1;
                                            hE=l(Z,sE);
                                            local mE,fE;
                                            if hE<128 then
                                                mE,fE=hE,sE+1;
                                            else
                                                local XE=l(Z,sE+1);
                                                if XE<128 then
                                                    mE,fE=hE-128+XE*128,sE+2;
                                                else
                                                    local AE=l(Z,sE+2);
                                                    if AE<128 then
                                                        mE,fE=hE-128+(XE-128)*16384+AE*128,sE+3;
                                                    else
                                                        local GE=l(Z,sE+3);
                                                        mE,fE=hE-128+(XE-128)*128+(AE-128)*2097152+GE%128*16384+(GE-GE%128)*2097152,sE+4;
                                                    end;
                                                end;
                                            end;
                                            hE,sE=cE*16843009,fE+mE;
                                            local XE=sE-mE%4;
                                            for mE=fE,XE-1,4 do
                                                n(Z,mE,(D(x(Z,mE),hE)));
                                            end;
                                            for hE=XE,sE-1,1 do
                                                u(Z,hE,(D(l(Z,hE),cE)));
                                            end;
                                            X[c]=182;
                                            G[c]=143;
                                            N[c]=216;
                                            h[c]=39;
                                        else
                                            a[X[c]]=a[G[c]](A[c]);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if UE<20 then
                            if UE<10 then
                                local Z=c;
                                if UE>=5 then
                                    if UE>=7 then
                                        if UE<8 then
                                            a[X[Z]]=a[G[Z]]==N[Z];elseif UE~=9 then
                                            a[X[Z]]={};
                                        else
                                            a[N[Z]]();
                                        end;
                                    else
                                        if UE~=6 then
                                            g=G[Z];
                                            C,_,I,d=a[g],a[g+1],a[g+2],a[g+3];
                                            a[g]=C(_,I,d);
                                        else
                                            a[X[Z]]=B;
                                        end;
                                    end;
                                else
                                    if UE>=2 then
                                        if UE<3 then
                                            a[X[Z]]=a[G[Z]]<=a[N[Z]];
                                        else
                                            if UE~=4 then
                                                C,g=N[Z],X[Z]+1;
                                                for cE=1,G[Z],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    G[g]=D(G[g],(S(F(C,0),127)));
                                                    X[g]=D(X[g],(S(F(C,7),127)));
                                                    N[g]=D(N[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[Z]=39;
                                            else
                                                a[X[Z]](a[G[Z]],A[Z]);
                                            end;
                                        end;
                                    else
                                        if UE==1 then
                                            local cE,sE,hE=G[Z],A[Z],v[Z];
                                            local mE,fE=S(sE,4294967295),S(hE,4294967295);
                                            local sE,hE,XE,AE=S(mE,65535),F(mE,16),S(fE,65535),F(fE,16);
                                            mE=S(sE*XE+J(S(sE*AE+hE*XE,65535),16),4294967295);
                                            fE=nil;
                                            repeat
                                                AE=mE%4294967296;
                                                if AE~=AE then
                                                    fE=0;
                                                    break;
                                                end;
                                                fE=AE-AE%1;
                                            until true;
                                            a[cE]=fE;
                                        else
                                            K=X[Z];
                                            c=G[Z]+1;
                                            break;
                                        end;
                                    end;
                                end;
                            else
                                if UE<15 then
                                    if UE<12 then
                                        if UE==11 then
                                            a[N[c]]=a[X[c]]<=G[c];
                                        else
                                            a[N[c]](v[c],O[c]);
                                        end;
                                    else
                                        if UE<13 then
                                            a[G[c]]=a[X[c]]-A[c];
                                        else
                                            if UE~=14 then
                                                g,C,_,I=N[c],X[c],G[c],D(B,S(F(B,14),262143),(S(F(B,28),15)));
                                                d=g<2097152 and 7 or 14;
                                                p,R=F(g,d),S(g,J(1,d)-1);
                                                h[c]=D(p,4,(S(F(I,21),127)));
                                                N[c]=D(R,59,(S(F(I,14),127)));
                                                X[c]=D(C,62,(S(F(I,7),127)));
                                                G[c]=D(_,60,(S(I,127)));
                                                c=c-1;
                                            else
                                                g,C=G[c],N[c];
                                                _={n=C-g+1};
                                                t(a,g,C,1,_);
                                                a[X[c]]=_;
                                            end;
                                        end;
                                    end;
                                else
                                    if UE>=17 then
                                        if UE>=18 then
                                            if UE~=19 then
                                                a[X[c]][N[c]]=a[G[c]];
                                            else
                                                a[G[c]]=v[c];
                                            end;
                                        else
                                            g,C={...},N[c];
                                            t(g,1,X[c],C,a);
                                        end;
                                    else
                                        if UE==16 then
                                            a[X[c]]=a[G[c]]//a[N[c]];
                                        else
                                            j=a[X[c]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if UE<30 then
                                if UE<25 then
                                    if UE<22 then
                                        if UE==21 then
                                            a[G[c]]=z(X[c]);
                                        else
                                            a[G[c]][a[N[c]]]=a[X[c]];
                                        end;
                                    else
                                        if UE<23 then
                                            c=G[c];
                                        else
                                            if UE==24 then
                                                local Z,cE,sE=X[c],N[c],a[G[c]];
                                                local hE,mE=S(cE,4294967295),S(sE,4294967295);
                                                local cE,fE,XE,AE=S(hE,65535),F(hE,16),S(mE,65535),F(mE,16);
                                                hE=S(cE*XE+J(S(cE*AE+fE*XE,65535),16),4294967295);
                                                mE=nil;
                                                repeat
                                                    sE=hE%4294967296;
                                                    if sE~=sE then
                                                        mE=0;
                                                        break;
                                                    end;
                                                    mE=sE-sE%1;
                                                until true;
                                                a[Z]=mE;
                                            else
                                                a[X[c]]=e;
                                            end;
                                        end;
                                    end;
                                else
                                    if UE<27 then
                                        if UE~=26 then
                                            g=H[X[c]];
                                            g[5][g[4]]=A[c];
                                        else
                                            a[N[c]]=not a[G[c]];
                                        end;
                                    else
                                        if UE>=28 then
                                            if UE==29 then
                                                a[X[c]]=A[c]<=O[c];
                                            else
                                                a[G[c]]=a[N[c]](a[X[c]]);
                                            end;
                                        else
                                            a[N[c]]=a[G[c]][a[X[c]]];
                                        end;
                                    end;
                                end;
                            else
                                if UE>=35 then
                                    if UE<37 then
                                        if UE==36 then
                                            c=if a[N[c]]~=X[c]then G[c]else c;
                                        else
                                            a[N[c]]=a[G[c]]//X[c];
                                        end;
                                    else
                                        if UE>=38 then
                                            if UE==39 then
                                             else
                                                g,C,_=G[c],N[c],X[c];
                                                I=g+C;
                                                a[g]=M(a[g](E(a,g+1,I)));
                                            end;
                                        else
                                            a[N[c]]=G[c]*a[X[c]];
                                        end;
                                    end;
                                else
                                    if UE<32 then
                                        if UE==31 then
                                            g=H[X[c]];
                                            a[G[c]]=g[5][g[4]];
                                        else
                                            c=if a[X[c]]then N[c]else G[c];
                                        end;
                                    else
                                        if UE>=33 then
                                            if UE==34 then
                                                g=H[G[c]];
                                                a[X[c]]=g[5][g[4]][a[N[c]]];
                                            else
                                                g,C,_=N[c],G[c],X[c];
                                                I=a[g];
                                                t(a,g+1,g+C,_+1,I);
                                            end;
                                        else
                                            a[X[c]]=O[c]+A[c];
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    c=c+1;
                end;
            else
                c,K=s,f;
            end;
            if K==146 then
                while true do
                    local s=h[c];
                    if s<63 then
                        if s<31 then
                            if s<15 then
                                if s>=7 then
                                    if s>=11 then
                                        if s>=13 then
                                            if s==14 then
                                                a[N[c]]=B;
                                            else
                                                a[X[c]]=U[A[c]];
                                            end;elseif s~=12 then
                                            a[G[c]](v[c],A[c]);
                                        else
                                            a[X[c]]=a[G[c]]+A[c];
                                        end;
                                    else
                                        if s>=9 then
                                            if s==10 then
                                                local f,Z,UE=G[c],A[c],X[c];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local UE,hE,mE,fE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                cE=S(UE*mE+J(S(UE*fE+hE*mE,65535),16),4294967295);
                                                hE=nil;
                                                repeat
                                                    Z=cE%4294967296;
                                                    if Z~=Z then
                                                        hE=0;
                                                        break;
                                                    end;
                                                    hE=Z-Z%1;
                                                until true;
                                                a[f]=hE;
                                            else
                                                g=a[N[c]];
                                                a[X[c]]=M(E(g,G[c],g.n));
                                            end;
                                        else
                                            if s~=8 then
                                                a[X[c]][a[G[c]]]=a[N[c]];
                                            else
                                                a[G[c]]=z(X[c]);
                                            end;
                                        end;
                                    end;
                                else
                                    if s<3 then
                                        if s<1 then
                                            a[N[c]]=a[X[c]]%a[G[c]];
                                        else
                                            if s~=2 then
                                                a[N[c]]=a[X[c]]<=a[G[c]];
                                            else
                                                c=G[c];
                                            end;
                                        end;
                                    else
                                        if s>=5 then
                                            if s~=6 then
                                                a[N[c]]=a[G[c]];
                                                a[N[c+1]]=a[G[c+1]];
                                                c=c+1;
                                            else
                                                g,C,_=G[c],X[c],N[c];
                                                I,d=g+_-1,g+C;
                                                p=a[d];
                                                R=p.n;
                                                b=C+R-1;
                                                p.n=b;
                                                t(p,1,R,C,p);
                                                t(a,g+1,d-1,1,p);
                                                Q=M(a[g](E(p,1,p.n)));
                                                t(Q,1,_,g,a);
                                            end;
                                        else
                                            if s==4 then
                                                a[N[c]]=U[X[c]];
                                                a[N[c+1]]=X[c+1];
                                                c+=1;
                                            else
                                                a[N[c]]=a[G[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s>=23 then
                                    if s>=27 then
                                        if s>=29 then
                                            if s~=30 then
                                                a[G[c]]=a[X[c]]*A[c];
                                            else
                                                a[G[c]]=a[X[c]]==A[c];
                                            end;elseif s==28 then
                                            a[N[c]]=v[c]+O[c];
                                        else
                                            a[N[c]]=#a[X[c]];
                                        end;
                                    else
                                        if s>=25 then
                                            if s==26 then
                                                a[N[c]]=X[c];
                                            else
                                                g=H[G[c]];
                                                a[N[c]]=g[5][g[4]][v[c]];
                                            end;
                                        else
                                            if s==24 then
                                                a[N[c]]=a[G[c]];
                                                g=N[c+1];
                                                C,_,I=a[g],a[g+1],a[g+2];
                                                a[g]=C(_,I);
                                                c=c+1;
                                            else
                                                local f,Z,UE=G[c],D(N[c],(S(D(y,(S(F(y,29),7))),536870911))),k[4];
                                                local cE=D(UE[f],223337262);
                                                UE[f]=cE;
                                                f,UE=k[7],cE+1;
                                                cE=l(f,UE);
                                                local sE,hE;
                                                if cE<128 then
                                                    sE,hE=cE,UE+1;
                                                else
                                                    local mE=l(f,UE+1);
                                                    if mE<128 then
                                                        sE,hE=cE-128+mE*128,UE+2;
                                                    else
                                                        local fE=l(f,UE+2);
                                                        if fE<128 then
                                                            sE,hE=cE-128+(mE-128)*16384+fE*128,UE+3;
                                                        else
                                                            local XE=l(f,UE+3);
                                                            sE,hE=cE-128+(mE-128)*128+(fE-128)*2097152+XE%128*16384+(XE-XE%128)*2097152,UE+4;
                                                        end;
                                                    end;
                                                end;
                                                cE,UE=Z*16843009,hE+sE;
                                                local mE=UE-sE%4;
                                                for sE=hE,mE-1,4 do
                                                    n(f,sE,(D(x(f,sE),cE)));
                                                end;
                                                for cE=mE,UE-1,1 do
                                                    u(f,cE,(D(l(f,cE),Z)));
                                                end;
                                                G[c]=183;
                                                N[c]=103;
                                                X[c]=12;
                                                h[c]=57;
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=19 then
                                        if s<21 then
                                            if s~=20 then
                                                g=H[N[c]];
                                                g[5][g[4]][a[G[c]]]=a[X[c]];
                                            else
                                                a[X[c]]=a[N[c]]<G[c];
                                            end;
                                        else
                                            if s~=22 then
                                                a[N[c]]=-a[X[c]];
                                            else
                                                g=H[N[c]];
                                                a[G[c]]=g[5][g[4]];
                                            end;
                                        end;
                                    else
                                        if s>=17 then
                                            if s~=18 then
                                                a[N[c]]=a[G[c]]<=X[c];
                                            else
                                                a[N[c]]={};
                                            end;
                                        else
                                            if s==16 then
                                                local f,Z,UE=G[c],A[c],a[X[c]];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local hE,mE,fE,XE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                UE=S(hE*fE+J(S(hE*XE+mE*fE,65535),16),4294967295);
                                                Z=nil;
                                                repeat
                                                    fE=UE%4294967296;
                                                    if fE~=fE then
                                                        Z=0;
                                                        break;
                                                    end;
                                                    Z=fE-fE%1;
                                                until true;
                                                a[f]=Z;
                                            else
                                                e=a[X[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s>=47 then
                                if s>=55 then
                                    if s<59 then
                                        if s<57 then
                                            if s==56 then
                                                a[G[c]][v[c]]=a[N[c]];
                                            else
                                                a[X[c]][a[G[c]]]=N[c];
                                            end;elseif not(s~=58)then
                                            a[N[c]]=a[G[c]][a[X[c]]];
                                        end;
                                    else
                                        if s>=61 then
                                            if s==62 then
                                                a[G[c]]=X[c]*a[N[c]];
                                            else
                                                local f,Z,UE=N[c],v[c],O[c];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local Z,UE,hE,mE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                sE=S(Z*hE+J(S(Z*mE+UE*hE,65535),16),4294967295);
                                                Z=nil;
                                                repeat
                                                    hE=sE%4294967296;
                                                    if hE~=hE then
                                                        Z=0;
                                                        break;
                                                    end;
                                                    Z=hE-hE%1;
                                                until true;
                                                a[f]=Z;
                                            end;
                                        else
                                            if s==60 then
                                                c=if a[G[c]]then N[c]else X[c];
                                            else
                                                a[G[c]]=a[N[c]]-a[X[c]];
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=51 then
                                        if s>=53 then
                                            if s~=54 then
                                                a[X[c]]=a[G[c]]==a[N[c]];
                                            else
                                                c=if a[X[c]]==N[c]then G[c]else c;
                                            end;
                                        else
                                            if s==52 then
                                                a[N[c]]=a[X[c]]>G[c];
                                            else
                                                a[G[c]](a[X[c]],a[N[c]]);
                                            end;
                                        end;
                                    else
                                        if s>=49 then
                                            if s==50 then
                                                a[X[c]](a[G[c]],E(a[N[c]],1,a[N[c]].n));
                                            else
                                                a[X[c]]=a[N[c]]-G[c];
                                            end;
                                        else
                                            if s==48 then
                                                q,g,C={[6]=q,[9]=i,[8]=V,[5]=w},G[c],L(r);
                                                C(U,a[g],a[g+1],a[g+2]);
                                                c,i=X[c],C;
                                            else
                                                a[N[c]]=N;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s>=39 then
                                    if s<43 then
                                        if s<41 then
                                            if s==40 then
                                                g=H[G[c]];
                                                a[X[c]]=g[5][g[4]][a[N[c]]];
                                            else
                                                i,V,w=q[9],q[8],q[5];
                                                q=q[6];
                                            end;
                                        else
                                            if s==42 then
                                                a[G[c]]=A[c]+a[X[c]];
                                            else
                                                a[X[c]]=a[G[c]]//a[N[c]];
                                            end;
                                        end;
                                    else
                                        if s<45 then
                                            if s~=44 then
                                                local f,Z,UE=N[c],a[G[c]],a[X[c]];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local UE,hE,mE,fE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                cE=S(UE*mE+J(S(UE*fE+hE*mE,65535),16),4294967295);
                                                Z=nil;
                                                repeat
                                                    hE=cE%4294967296;
                                                    if hE~=hE then
                                                        Z=0;
                                                        break;
                                                    end;
                                                    Z=hE-hE%1;
                                                until true;
                                                a[f]=Z;
                                            else
                                                a[X[c]]=a[N[c]][G[c]];
                                            end;elseif s==46 then
                                            a[G[c]](a[X[c]]);
                                        else
                                            a[G[c]]=a[X[c]]>=N[c];
                                        end;
                                    end;
                                else
                                    if s<35 then
                                        if s<33 then
                                            if s==32 then
                                                a[N[c]]();
                                            else
                                                g,C=N[c],a[X[c]];
                                                a[g+1]=C;
                                                a[g]=C[O[c]];
                                            end;
                                        else
                                            if s==34 then
                                                g=N[c];
                                                C,_,I=a[g],a[g+1],a[g+2];
                                                a[g]=C(_,I);
                                            else
                                                a[G[c]]=a[N[c]]*a[X[c]];
                                            end;
                                        end;
                                    else
                                        if s>=37 then
                                            if s==38 then
                                                g=H[N[c]];
                                                g[5][g[4]]=a[X[c]];
                                            else
                                                a[X[c]]=not a[N[c]];
                                            end;
                                        else
                                            if s~=36 then
                                                a[G[c]](a[X[c]],A[c]);
                                            else
                                                local f,Z,UE=X[c],G[c],k[4];
                                                local cE=D(UE[f],223337262);
                                                UE[f]=cE;
                                                f,UE=k[7],cE+1;
                                                cE=l(f,UE);
                                                local sE,hE;
                                                if cE<128 then
                                                    sE,hE=cE,UE+1;
                                                else
                                                    local mE=l(f,UE+1);
                                                    if mE<128 then
                                                        sE,hE=cE-128+mE*128,UE+2;
                                                    else
                                                        local fE=l(f,UE+2);
                                                        if fE<128 then
                                                            sE,hE=cE-128+(mE-128)*16384+fE*128,UE+3;
                                                        else
                                                            local XE=l(f,UE+3);
                                                            sE,hE=cE-128+(mE-128)*128+(fE-128)*2097152+XE%128*16384+(XE-XE%128)*2097152,UE+4;
                                                        end;
                                                    end;
                                                end;
                                                cE,UE=Z*16843009,hE+sE;
                                                local mE=UE-sE%4;
                                                for sE=hE,mE-1,4 do
                                                    n(f,sE,(D(x(f,sE),cE)));
                                                end;
                                                for cE=mE,UE-1,1 do
                                                    u(f,cE,(D(l(f,cE),Z)));
                                                end;
                                                X[c]=88;
                                                G[c]=116;
                                                N[c]=201;
                                                h[c]=57;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if s<95 then
                            if s>=79 then
                                if s<87 then
                                    if s<83 then
                                        if s>=81 then
                                            if s~=82 then
                                                a[X[c]]=O[c]==A[c];
                                            else
                                                local f;
                                                local Z,UE=v[c];
                                                if Z then
                                                    local cE=#Z/3;
                                                    if cE>0 then
                                                        f={};
                                                        local sE,hE=Y,P;
                                                        for mE=1,cE,1 do
                                                            local cE=(mE-1)*3;
                                                            local fE,XE=Z[cE+3],Z[cE+2];
                                                            if fE==2 then
                                                                sE=if not sE then{}else sE;
                                                                local AE,GE=sE[XE];
                                                                if not AE then
                                                                    AE={[5]=a,[4]=XE};
                                                                    sE[XE]=AE;
                                                                    GE=AE;
                                                                else
                                                                    GE=AE;
                                                                end;
                                                                f[mE]=GE;
                                                            else
                                                                if fE==1 then
                                                                    f[mE]=a[XE];
                                                                else
                                                                    if fE==3 then
                                                                        f[mE]=H[XE];
                                                                    else
                                                                        if fE==0 then
                                                                            hE=if not hE then{}else hE;
                                                                            local fE,AE=hE[XE];
                                                                            if not fE then
                                                                                fE={[6]=Z[cE+1],[4]=XE,[5]=a};
                                                                                hE[XE]=fE;
                                                                                AE=fE;
                                                                            else
                                                                                AE=fE;
                                                                            end;
                                                                            f[mE]=AE;
                                                                        else
                                                                        end;
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                        Y,P,UE=sE,hE,f;
                                                    else
                                                        UE=f;
                                                    end;
                                                else
                                                    UE=f;
                                                end;
                                                C=O[c](nil,nil,UE);
                                                o(C,T);
                                                a[N[c]]=C;
                                                g=UE;
                                            end;
                                        else
                                            if s==80 then
                                                a[X[c]]=a[N[c]]%G[c];
                                            else
                                                a[G[c]]=H[X[c]];
                                            end;
                                        end;
                                    else
                                        if s<85 then
                                            if s==84 then
                                                a[X[c]]=G[c]+a[N[c]];
                                            else
                                                a[N[c]]=U[X[c]];
                                            end;
                                        else
                                            if s==86 then
                                                c=if a[G[c]]<N[c]then X[c]else c;
                                            else
                                                a[X[c]]=a[G[c]](E(a[N[c]],1,a[N[c]].n));
                                            end;
                                        end;
                                    end;
                                else
                                    if s<91 then
                                        if s<89 then
                                            if s==88 then
                                                a[N[c]]=a[X[c]]>=a[G[c]];
                                            else
                                                local f,Z,UE=X[c],N[c],a[G[c]];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local Z,hE,mE,fE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                UE=S(Z*mE+J(S(Z*fE+hE*mE,65535),16),4294967295);
                                                mE=nil;
                                                repeat
                                                    fE=UE%4294967296;
                                                    if fE~=fE then
                                                        mE=0;
                                                        break;
                                                    end;
                                                    mE=fE-fE%1;
                                                until true;
                                                a[f]=mE;
                                            end;elseif s~=90 then
                                            a[N[c]]=a[X[c]]//G[c];
                                        else
                                            a[X[c]]=O[c]%a[N[c]];
                                        end;
                                    else
                                        if s<93 then
                                            if s~=92 then
                                                g,C,_=G[c],X[c],N[c];
                                                I,d,p=g+_-1,g+C,M(a[g](E(a,g+1,g+C)));
                                                t(p,1,_,g,a);
                                            else
                                                a[N[c]][X[c]]=a[G[c]];
                                            end;
                                        else
                                            if s==94 then
                                                a[N[c]]=y;
                                            else
                                                a[X[c]]=a[G[c]]();
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s<71 then
                                    if s<67 then
                                        if s>=65 then
                                            if s~=66 then
                                                g,C,_,I=D(y,S(F(y,14),262143),(S(F(y,28),15))),X[c],G[c],N[c];
                                                d=C<2097152 and 7 or 14;
                                                p,R=F(C,d),S(C,J(1,d)-1);
                                                G[c]=D(_,31,(S(g,127)));
                                                N[c]=D(I,32,(S(F(g,7),127)));
                                                X[c]=D(R,88,(S(F(g,14),127)));
                                                h[c]=D(p,17,(S(F(g,21),127)));
                                                c=c-1;
                                            else
                                                a[X[c]]=a[G[c]]>=A[c];
                                            end;
                                        else
                                            if s~=64 then
                                                local f=N[c];
                                                if Y then
                                                    local Z=Y[f];
                                                    if Z then
                                                        Z[5]=Z;
                                                        Z[6]=a[f];
                                                        Z[4]=6;
                                                        Y[f]=nil;
                                                    end;
                                                end;
                                            else
                                                g,C,_=N[c],X[c],G[c];
                                                I=a[g];
                                                t(a,g+1,g+C,_+1,I);
                                            end;
                                        end;
                                    else
                                        if s<69 then
                                            if s==68 then
                                                a[X[c]]=T[A[c]];
                                            else
                                                a[X[c]]=a[G[c]][A[c]];
                                            end;
                                        else
                                            if s==70 then
                                                C,g=(D(N[c],(S(D(y,(S(F(y,29),7))),536870911)))),G[c]+1;
                                                for f=1,X[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    G[g]=D(G[g],(S(F(C,0),127)));
                                                    N[g]=D(N[g],(S(F(C,7),127)));
                                                    X[g]=D(X[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=57;
                                            else
                                                a[N[c]]=e;
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=75 then
                                        local f=c;
                                        if s>=77 then
                                            if s==78 then
                                                K=N[f];
                                                c=G[f]+1;
                                                break;
                                            else
                                                a[X[f]]=O[f];
                                            end;elseif s~=76 then
                                            a[G[f]]=a[X[f]]*N[f];
                                        else
                                            a[X[f]]=a[G[f]]~=N[f];
                                        end;
                                    else
                                        if s<73 then
                                            if s~=72 then
                                                a[N[c]]=a[X[c]]-O[c];
                                            else
                                                B=a[G[c]];
                                            end;
                                        else
                                            if s==74 then
                                                a[N[c]]=X[c];
                                                a[N[c+1]]=a[G[c+1]];
                                                c=c+1;
                                            else
                                                y=a[G[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s>=111 then
                                if s>=119 then
                                    if s<123 then
                                        if s>=121 then
                                            if s==122 then
                                                g=N[c];
                                                local f,Z,UE=i();
                                                if f then
                                                    a[g+1]=Z;
                                                    a[g+2]=UE;
                                                    c=X[c];
                                                else
                                                end;
                                                C,_,I=f,Z,UE;
                                            else
                                                c=if a[X[c]]<=N[c]then G[c]else c;
                                            end;
                                        else
                                            if s==120 then
                                                c=if a[X[c]]<a[G[c]]then N[c]else c;
                                            else
                                                a[X[c]]=a[G[c]]+N[c];
                                            end;
                                        end;
                                    else
                                        if s<125 then
                                            if s==124 then
                                                c=if N[c]<a[G[c]]then X[c]else c;
                                            else
                                                a[X[c]]=N[c]-a[G[c]];
                                            end;
                                        else
                                            if s~=126 then
                                                a[N[c]]=j;
                                            else
                                                g,C,_=G[c],X[c],N[c];
                                                I=g+C;
                                                a[g]=M(a[g](E(a,g+1,I)));
                                            end;
                                        end;
                                    end;
                                else
                                    if s<115 then
                                        if s>=113 then
                                            if s~=114 then
                                                a[N[c]]=a[G[c]]+a[X[c]];
                                            else
                                                a[N[c]]=a[X[c]]/a[G[c]];
                                            end;elseif s~=112 then
                                            a[N[c]]=G;
                                        else
                                            a[G[c]]=a[N[c]]==X[c];
                                        end;
                                    else
                                        if s<117 then
                                            if s~=116 then
                                                a[N[c]]=a[X[c]]%O[c];
                                            else
                                                g,C,_,I=G[c],X[c],D(y,S(F(y,14),262143),(S(F(y,28),15))),N[c];
                                                d=C<16384 and 7 or(C<2097152 and 14 or 21);
                                                p,R=S(C,J(1,d)-1),F(C,d);
                                                G[c]=D(g,127,(S(_,127)));
                                                N[c]=D(I,77,(S(F(_,7),127)));
                                                X[c]=D(p,5,(S(F(_,14),127)));
                                                h[c]=D(R,31,(S(F(_,21),127)));
                                                c=c-1;
                                            end;
                                        else
                                            if s==118 then
                                                local f,Z,UE=N[c],a[G[c]],X[c];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local UE,hE,mE,fE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                Z=S(UE*mE+J(S(UE*fE+hE*mE,65535),16),4294967295);
                                                hE=nil;
                                                repeat
                                                    mE=Z%4294967296;
                                                    if mE~=mE then
                                                        hE=0;
                                                        break;
                                                    end;
                                                    hE=mE-mE%1;
                                                until true;
                                                a[f]=hE;
                                            else
                                                a[N[c]]=a[G[c]](v[c]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s>=103 then
                                    if s>=107 then
                                        if s<109 then
                                            if s~=108 then
                                                C,g=(D(N[c],(S(D(B,(S(F(B,29),7))),536870911)))),G[c]+1;
                                                for f=1,X[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    G[g]=D(G[g],(S(F(C,0),127)));
                                                    N[g]=D(N[g],(S(F(C,7),127)));
                                                    X[g]=D(X[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=57;
                                            else
                                                j=a[N[c]];
                                            end;
                                        else
                                            if s==110 then
                                                a[X[c]]=a[G[c]]/N[c];
                                            else
                                                c=a[N[c]];
                                            end;
                                        end;
                                    else
                                        if s>=105 then
                                            if s~=106 then
                                                a[N[c]]=a[G[c]]~=v[c];
                                            else
                                                C,g=G[c],X[c]+1;
                                                for f=1,N[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    G[g]=D(G[g],(S(F(C,0),127)));
                                                    N[g]=D(N[g],(S(F(C,7),127)));
                                                    X[g]=D(X[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=57;
                                            end;
                                        else
                                            if s~=104 then
                                                U[G[c]]=a[X[c]];
                                            else
                                                a[X[c]](O[c]);
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=99 then
                                        if s>=101 then
                                            if s==102 then
                                                a[N[c]]=a[X[c]](a[G[c]]);
                                            else
                                                a[G[c]]=k;
                                            end;
                                        else
                                            if s==100 then
                                                g=H[G[c]];
                                                g[5][g[4]]=v[c];
                                            else
                                                local f,Z,UE=G[c],a[X[c]];
                                                repeat
                                                    local cE=Z%4294967296;
                                                    if cE~=cE then
                                                        UE=0;
                                                        break;
                                                    end;
                                                    UE=cE-cE%1;
                                                until true;
                                                a[f]=UE;
                                            end;
                                        end;
                                    else
                                        if s>=97 then
                                            if s~=98 then
                                                a[G[c]]=U;
                                            else
                                                g=H[X[c]];
                                                g[5][g[4]][a[G[c]]]=N[c];
                                            end;
                                        else
                                            if s~=96 then
                                                if Y then
                                                    for s in W,Y,nil do
                                                        if Y then
                                                            local f=Y[s];
                                                            if f then
                                                                f[5]=f;
                                                                f[6]=a[s];
                                                                f[4]=6;
                                                                Y[s]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if P then
                                                    for s,f in W,P,nil do
                                                        local Z=f[6];
                                                        if P then
                                                            local f=P[s];
                                                            if f then
                                                                local UE=z(Z);
                                                                t(a,s,s+Z-1,1,UE);
                                                                f[5]=UE;
                                                                f[4]=1;
                                                                P[s]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return;
                                            else
                                                a[X[c]]=X;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    c=c+1;
                end;
            else
            end;
            if K==14 then
                while true do
                    local s=h[c];
                    if s<60 then
                        if s<30 then
                            if s<15 then
                                if s>=7 then
                                    if s>=11 then
                                        if s>=13 then
                                            if s~=14 then
                                                c=a[N[c]];
                                            else
                                                U[v[c]]=O[c];
                                            end;
                                        else
                                            if s==12 then
                                                a[X[c]]=U;
                                            else
                                                a[G[c]]=a[X[c]]-A[c];
                                            end;
                                        end;
                                    else
                                        if s>=9 then
                                            if s==10 then
                                                a[N[c]]=a[X[c]]//G[c];
                                            else
                                                g=H[X[c]];
                                                g[5][g[4]]=O[c];
                                            end;
                                        else
                                            if s==8 then
                                                a[X[c]]=y;
                                            else
                                                a[N[c]](a[X[c]],a[G[c]]);
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=3 then
                                        if s<5 then
                                            if s==4 then
                                                if Y then
                                                    for f in W,Y,nil do
                                                        if Y then
                                                            local Z=Y[f];
                                                            if Z then
                                                                Z[5]=Z;
                                                                Z[6]=a[f];
                                                                Z[4]=6;
                                                                Y[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if P then
                                                    for f,Z in W,P,nil do
                                                        local UE=Z[6];
                                                        if P then
                                                            local Z=P[f];
                                                            if Z then
                                                                local cE,sE=f+UE,z(UE);
                                                                t(a,f,cE-1,1,sE);
                                                                Z[5]=sE;
                                                                Z[4]=1;
                                                                P[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[X[c]];
                                            else
                                                C,g=(D(X[c],(S(D(y,(S(F(y,29),7))),536870911)))),N[c]+1;
                                                for f=1,G[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    N[g]=D(N[g],(S(F(C,0),127)));
                                                    X[g]=D(X[g],(S(F(C,7),127)));
                                                    G[g]=D(G[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=37;
                                            end;
                                        else
                                            if s~=6 then
                                                a[N[c]]=S(a[G[c]],X[c]);
                                            else
                                                a[N[c]]=O[c]>v[c];
                                            end;
                                        end;
                                    else
                                        if s>=1 then
                                            if s==2 then
                                                local f,Z,UE=N[c],D(X[c],(S(D(B,(S(F(B,29),7))),536870911))),k[4];
                                                local cE=D(UE[f],223337262);
                                                UE[f]=cE;
                                                f,UE=k[7],cE+1;
                                                cE=l(f,UE);
                                                local sE,hE;
                                                if cE<128 then
                                                    sE,hE=cE,UE+1;
                                                else
                                                    local mE=l(f,UE+1);
                                                    if mE<128 then
                                                        sE,hE=cE-128+mE*128,UE+2;
                                                    else
                                                        local fE=l(f,UE+2);
                                                        if fE<128 then
                                                            sE,hE=cE-128+(mE-128)*16384+fE*128,UE+3;
                                                        else
                                                            local XE=l(f,UE+3);
                                                            sE,hE=cE-128+(mE-128)*128+(fE-128)*2097152+XE%128*16384+(XE-XE%128)*2097152,UE+4;
                                                        end;
                                                    end;
                                                end;
                                                cE,UE=Z*16843009,hE+sE;
                                                local mE=UE-sE%4;
                                                for sE=hE,mE-1,4 do
                                                    n(f,sE,(D(x(f,sE),cE)));
                                                end;
                                                for cE=mE,UE-1,1 do
                                                    u(f,cE,(D(l(f,cE),Z)));
                                                end;
                                                N[c]=3;
                                                X[c]=130;
                                                G[c]=74;
                                                h[c]=37;
                                            else
                                                local f,Z,UE=G[c],a[N[c]],X[c];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local UE,hE,mE,fE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                Z=S(UE*mE+J(S(UE*fE+hE*mE,65535),16),4294967295);
                                                cE=nil;
                                                repeat
                                                    fE=Z%4294967296;
                                                    if fE~=fE then
                                                        cE=0;
                                                        break;
                                                    end;
                                                    cE=fE-fE%1;
                                                until true;
                                                a[f]=cE;
                                            end;
                                        else
                                            a[G[c]]=T[A[c]];
                                        end;
                                    end;
                                end;
                            else
                                if s<22 then
                                    if s<18 then
                                        if s>=16 then
                                            if s~=17 then
                                                e=a[G[c]];
                                            else
                                                g=H[X[c]];
                                                a[G[c]]=g[5][g[4]];
                                            end;
                                        else
                                            a[G[c]]=N[c]+a[X[c]];
                                        end;
                                    else
                                        if s>=20 then
                                            if s==21 then
                                                a[G[c]][a[X[c]]]=a[N[c]];
                                            else
                                                a[G[c]]=X[c];
                                                a[N[c+1]]=a[G[c+1]];
                                                c+=1;
                                            end;
                                        else
                                            if s~=19 then
                                                local f,Z,UE=X[c],a[N[c]],a[G[c]];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local Z,UE,hE,mE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                sE=S(Z*hE+J(S(Z*mE+UE*hE,65535),16),4294967295);
                                                hE=nil;
                                                repeat
                                                    Z=sE%4294967296;
                                                    if Z~=Z then
                                                        hE=0;
                                                        break;
                                                    end;
                                                    hE=Z-Z%1;
                                                until true;
                                                a[f]=hE;
                                            else
                                                a[N[c]]=a[G[c]]();
                                            end;
                                        end;
                                    end;
                                else
                                    if s<26 then
                                        if s>=24 then
                                            if s~=25 then
                                                C,g=G[c],N[c]+1;
                                                for f=1,X[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    N[g]=D(N[g],(S(F(C,0),127)));
                                                    X[g]=D(X[g],(S(F(C,7),127)));
                                                    G[g]=D(G[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=37;
                                            else
                                                a[N[c]]=D(a[G[c]],a[X[c]]);
                                            end;
                                        else
                                            if s==23 then
                                                a[X[c]]=N[c]-a[G[c]];
                                            else
                                                a[N[c]][O[c]]=v[c];
                                            end;
                                        end;
                                    else
                                        if s>=28 then
                                            if s~=29 then
                                                if Y then
                                                    for f in W,Y,nil do
                                                        if Y then
                                                            local Z=Y[f];
                                                            if Z then
                                                                Z[5]=Z;
                                                                Z[6]=a[f];
                                                                Z[4]=6;
                                                                Y[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if P then
                                                    for f,Z in W,P,nil do
                                                        local UE=Z[6];
                                                        if P then
                                                            local Z=P[f];
                                                            if Z then
                                                                local cE=z(UE);
                                                                t(a,f,f+UE-1,1,cE);
                                                                Z[5]=cE;
                                                                Z[4]=1;
                                                                P[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return a[G[c]],a[X[c]];
                                            else
                                                a[N[c]]=a[X[c]][O[c]];
                                            end;elseif s==27 then
                                            local f=G[c];
                                            if Y then
                                                local Z=Y[f];
                                                if Z then
                                                    Z[5]=Z;
                                                    Z[6]=a[f];
                                                    Z[4]=6;
                                                    Y[f]=nil;
                                                end;
                                            end;
                                        else
                                            a[G[c]]=a[X[c]]-a[N[c]];
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s<45 then
                                if s>=37 then
                                    if s>=41 then
                                        if s>=43 then
                                            if s==44 then
                                                a[N[c]]={};
                                            else
                                                a[N[c]]=a[G[c]]%X[c];
                                            end;elseif s~=42 then
                                            a[X[c]]=a[N[c]]*G[c];
                                        else
                                            U[X[c]]=a[N[c]];
                                        end;
                                    else
                                        if s<39 then
                                            if s==38 then
                                                g,C,_=X[c],N[c],G[c];
                                                I=g+C;
                                                a[g]=M(a[g](E(a,g+1,I)));
                                            else
                                            end;
                                        else
                                            if s~=40 then
                                                a[X[c]][O[c]]=N[c];
                                            else
                                                local f,Z,UE=X[c],A[c],O[c];
                                                local cE,sE=S(Z,4294967295),S(UE,4294967295);
                                                local hE,mE,fE,XE=S(cE,65535),F(cE,16),S(sE,65535),F(sE,16);
                                                UE=S(hE*fE+J(S(hE*XE+mE*fE,65535),16),4294967295);
                                                Z=nil;
                                                repeat
                                                    hE=UE%4294967296;
                                                    if hE~=hE then
                                                        Z=0;
                                                        break;
                                                    end;
                                                    Z=hE-hE%1;
                                                until true;
                                                a[f]=Z;
                                            end;
                                        end;
                                    end;
                                else
                                    if s>=33 then
                                        if s<35 then
                                            if s==34 then
                                                a[N[c]]=a[G[c]];
                                            else
                                                a[G[c]]=a[X[c]]<a[N[c]];
                                            end;
                                        else
                                            if s~=36 then
                                                q,g,C={[6]=q,[9]=i,[8]=V,[5]=w},X[c],L(r);
                                                C(U,a[g],a[g+1],a[g+2]);
                                                c,i=N[c],C;
                                            else
                                                a[X[c]]=not a[N[c]];
                                            end;
                                        end;
                                    else
                                        if s<31 then
                                            a[N[c]](a[G[c]],v[c]);elseif s==32 then
                                            a[X[c]]=a[G[c]]==N[c];
                                        else
                                            if Y then
                                                for f in W,Y,nil do
                                                    if Y then
                                                        local Z=Y[f];
                                                        if Z then
                                                            Z[5]=Z;
                                                            Z[6]=a[f];
                                                            Z[4]=6;
                                                            Y[f]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if P then
                                                for f,Z in W,P,nil do
                                                    local L=Z[6];
                                                    if P then
                                                        local Z=P[f];
                                                        if Z then
                                                            local r,UE=f+L-1,z(L);
                                                            t(a,f,r,1,UE);
                                                            Z[5]=UE;
                                                            Z[4]=1;
                                                            P[f]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;
                                    end;
                                end;
                            else
                                if s>=52 then
                                    if s>=56 then
                                        if s>=58 then
                                            if s~=59 then
                                                a[N[c]]=a[G[c]]<=X[c];
                                            else
                                                c=X[c];
                                            end;
                                        else
                                            if s~=57 then
                                                g,C,_=X[c],N[c],G[c];
                                                I,d=a[g],g+C;
                                                p=a[d];
                                                t(a,g+1,d-1,_+1,I);
                                                t(p,1,p.n,_+C,I);
                                            else
                                                a[N[c]]=a[G[c]][X[c]];
                                            end;
                                        end;
                                    else
                                        if s>=54 then
                                            if s==55 then
                                                a[N[c]]=X[c]*a[G[c]];
                                            else
                                                a[N[c]]=a[X[c]]+G[c];
                                            end;
                                        else
                                            if s==53 then
                                                a[X[c]]=h;
                                            else
                                                g,C=G[c],a[X[c]];
                                                a[g+1]=C;
                                                a[g]=C[A[c]];
                                            end;
                                        end;
                                    end;
                                else
                                    if s<48 then
                                        if s>=46 then
                                            if s~=47 then
                                                a[G[c]][X[c]]=a[N[c]];
                                            else
                                                a[G[c]]=a[X[c]]~=A[c];
                                            end;
                                        else
                                            a[G[c]]=a[X[c]]>=a[N[c]];
                                        end;
                                    else
                                        if s<50 then
                                            if s~=49 then
                                                g,C,_=N[c],G[c],X[c];
                                                I,d,p=g+_-1,g+C,M(a[g](E(a,g+1,g+C)));
                                                t(p,1,_,g,a);
                                            else
                                                a[G[c]]=v[c];
                                            end;
                                        else
                                            if s~=51 then
                                                a[G[c]]=a[N[c]]~=a[X[c]];
                                            else
                                                g,C,_,I=N[c],D(B,S(F(B,14),262143),(S(F(B,28),15))),X[c],G[c];
                                                d=g<2097152 and 7 or 14;
                                                p,R=F(g,d),S(g,J(1,d)-1);
                                                h[c]=D(p,95,(S(F(C,21),127)));
                                                X[c]=D(_,14,(S(F(C,7),127)));
                                                N[c]=D(R,65,(S(C,127)));
                                                G[c]=D(I,26,(S(F(C,14),127)));
                                                c=c-1;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if s>=90 then
                            if s<105 then
                                if s<97 then
                                    if s>=93 then
                                        if s<95 then
                                            if s~=94 then
                                                g=X[c];
                                                local f,Z,L=i();
                                                if f then
                                                    a[g+1]=Z;
                                                    a[g+2]=L;
                                                    c=G[c];
                                                else
                                                end;
                                                C,_,I=f,Z,L;
                                            else
                                                a[G[c]]=X[c];
                                                a[G[c+1]]=X[c+1];
                                                c=c+1;
                                            end;
                                        else
                                            local f=c;
                                            if s==96 then
                                                K=G[f];
                                                c=N[f]+1;
                                                break;
                                            else
                                                a[N[f]]=a[X[f]]-G[f];
                                            end;
                                        end;
                                    else
                                        if s<91 then
                                            a[X[c]]=U[G[c]];elseif s==92 then
                                            a[G[c]]=a[N[c]]//a[X[c]];
                                        else
                                            local f,Z,L=G[c],A[c],a[X[c]];
                                            local r,UE=S(Z,4294967295),S(L,4294967295);
                                            local Z,L,cE,sE=S(r,65535),F(r,16),S(UE,65535),F(UE,16);
                                            UE=S(Z*cE+J(S(Z*sE+L*cE,65535),16),4294967295);
                                            Z=nil;
                                            repeat
                                                cE=UE%4294967296;
                                                if cE~=cE then
                                                    Z=0;
                                                    break;
                                                end;
                                                Z=cE-cE%1;
                                            until true;
                                            a[f]=Z;
                                        end;
                                    end;
                                else
                                    if s<101 then
                                        if s>=99 then
                                            if s==100 then
                                                a[N[c]][X[c]]=O[c];
                                            else
                                                c=if a[G[c]]==X[c]then N[c]else c;
                                            end;
                                        else
                                            if s~=98 then
                                                local f,Z,L=N[c],G[c],v[c];
                                                local r,UE=S(Z,4294967295),S(L,4294967295);
                                                local L,cE,sE,hE=S(r,65535),F(r,16),S(UE,65535),F(UE,16);
                                                Z=S(L*sE+J(S(L*hE+cE*sE,65535),16),4294967295);
                                                hE=nil;
                                                repeat
                                                    sE=Z%4294967296;
                                                    if sE~=sE then
                                                        hE=0;
                                                        break;
                                                    end;
                                                    hE=sE-sE%1;
                                                until true;
                                                a[f]=hE;
                                            else
                                                a[X[c]]=U[O[c]];
                                            end;
                                        end;
                                    else
                                        if s<103 then
                                            if s~=102 then
                                                a[N[c]]=a[X[c]]+O[c];
                                            else
                                                g,C,_=N[c],X[c],G[c];
                                                I=a[g];
                                                t(a,g+1,g+C,_+1,I);
                                            end;
                                        else
                                            if s~=104 then
                                                a[N[c]](O[c]);
                                            else
                                                a[N[c]](a[G[c]]);
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s<112 then
                                    if s>=108 then
                                        if s<110 then
                                            if s~=109 then
                                                a[X[c]]=j;
                                            else
                                                a[N[c]]=a[G[c]][a[X[c]]];
                                            end;
                                        else
                                            if s==111 then
                                                a[N[c]]=a[G[c]];
                                                a[N[c+1]]=a[G[c+1]];
                                                c+=1;
                                            else
                                                local f,Z,L=N[c],a[G[c]];
                                                repeat
                                                    local r=Z%4294967296;
                                                    if r~=r then
                                                        L=0;
                                                        break;
                                                    end;
                                                    L=r-r%1;
                                                until true;
                                                a[f]=L;
                                            end;
                                        end;
                                    else
                                        if s>=106 then
                                            if s~=107 then
                                                a[G[c]]=a[N[c]]*v[c];
                                            else
                                                a[G[c]]=X[c];
                                            end;
                                        else
                                            a[N[c]]=a;
                                        end;
                                    end;
                                else
                                    if s>=116 then
                                        if s<118 then
                                            if s==117 then
                                                g,C,_,I=D(B,S(F(B,14),262143),(S(F(B,28),15))),X[c],N[c],G[c];
                                                d=C<16384 and 7 or(C<2097152 and 14 or 21);
                                                p,R=S(C,J(1,d)-1),F(C,d);
                                                G[c]=D(I,95,(S(F(g,14),127)));
                                                h[c]=D(R,41,(S(F(g,21),127)));
                                                X[c]=D(p,65,(S(F(g,7),127)));
                                                N[c]=D(_,107,(S(g,127)));
                                                c=c-1;
                                            else
                                                a[G[c]]=a[N[c]]==v[c];
                                            end;
                                        else
                                            if s~=119 then
                                                a[G[c]]=a[X[c]](A[c]);
                                            else
                                                a[G[c]]=a[X[c]]~=N[c];
                                            end;
                                        end;
                                    else
                                        if s>=114 then
                                            if s==115 then
                                                g=H[N[c]];
                                                g[5][g[4]]=a[X[c]];
                                            else
                                                a[N[c]]=a[G[c]]<=a[X[c]];
                                            end;
                                        else
                                            if s~=113 then
                                                local f,Z,L=X[c],G[c],k[4];
                                                local r=D(L[f],223337262);
                                                L[f]=r;
                                                L,f=k[7],r+1;
                                                r=l(L,f);
                                                local UE,cE;
                                                if r<128 then
                                                    UE,cE=r,f+1;
                                                else
                                                    local sE=l(L,f+1);
                                                    if sE<128 then
                                                        UE,cE=r-128+sE*128,f+2;
                                                    else
                                                        local hE=l(L,f+2);
                                                        if hE<128 then
                                                            UE,cE=r-128+(sE-128)*16384+hE*128,f+3;
                                                        else
                                                            local mE=l(L,f+3);
                                                            UE,cE=r-128+(sE-128)*128+(hE-128)*2097152+mE%128*16384+(mE-mE%128)*2097152,f+4;
                                                        end;
                                                    end;
                                                end;
                                                r,f=Z*16843009,cE+UE;
                                                local sE=f-UE%4;
                                                for UE=cE,sE-1,4 do
                                                    n(L,UE,(D(x(L,UE),r)));
                                                end;
                                                for r=sE,f-1,1 do
                                                    u(L,r,(D(l(L,r),Z)));
                                                end;
                                                X[c]=19;
                                                G[c]=95;
                                                N[c]=216;
                                                h[c]=37;
                                            else
                                                a[G[c]]=a[N[c]]*a[X[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        else
                            if s>=75 then
                                if s<82 then
                                    if s<78 then
                                        if s<76 then
                                            local f;
                                            local Z,L=O[c];
                                            if Z then
                                                local r=#Z/3;
                                                if r>0 then
                                                    f={};
                                                    local UE,cE=Y,P;
                                                    for sE=1,r,1 do
                                                        local r=(sE-1)*3;
                                                        local hE,mE=Z[r+3],Z[r+2];
                                                        if hE==2 then
                                                            UE=if not UE then{}else UE;
                                                            local fE,XE=UE[mE];
                                                            if not fE then
                                                                fE={[5]=a,[4]=mE};
                                                                UE[mE]=fE;
                                                                XE=fE;
                                                            else
                                                                XE=fE;
                                                            end;
                                                            f[sE]=XE;
                                                        else
                                                            if hE==1 then
                                                                f[sE]=a[mE];
                                                            else
                                                                if hE==3 then
                                                                    f[sE]=H[mE];
                                                                else
                                                                    if hE==0 then
                                                                        cE=if not cE then{}else cE;
                                                                        local hE,fE=cE[mE];
                                                                        if not hE then
                                                                            hE={[6]=Z[r+1],[4]=mE,[5]=a};
                                                                            cE[mE]=hE;
                                                                            fE=hE;
                                                                        else
                                                                            fE=hE;
                                                                        end;
                                                                        f[sE]=fE;
                                                                    else
                                                                    end;
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                    Y,P,L=UE,cE,f;
                                                else
                                                    L=f;
                                                end;
                                            else
                                                L=f;
                                            end;
                                            C=v[c](nil,nil,L);
                                            o(C,T);
                                            a[N[c]]=C;
                                            g=L;
                                        else
                                            if s~=77 then
                                                a[N[c]]=a[G[c]];
                                                g,C,_=N[c+1],G[c+1],X[c+1];
                                                I,d,p=g+_-1,g+C,M(a[g](E(a,g+1,g+C)));
                                                t(p,1,_,g,a);
                                                c=c+1;
                                            else
                                                a[G[c]]=a[X[c]]+a[N[c]];
                                            end;
                                        end;
                                    else
                                        if s<80 then
                                            if s~=79 then
                                                a[X[c]]=a[N[c]]<G[c];
                                            else
                                                c=if a[X[c]]<=N[c]then G[c]else c;
                                            end;
                                        else
                                            if s==81 then
                                                a[N[c]]=a[G[c]](a[X[c]]);
                                            else
                                                c=if a[N[c]]then G[c]else X[c];
                                            end;
                                        end;
                                    end;
                                else
                                    if s<86 then
                                        if s<84 then
                                            if s~=83 then
                                                a[N[c]][a[G[c]]]=v[c];
                                            else
                                                c=a[X[c]];
                                            end;
                                        else
                                            if s~=85 then
                                                j=a[X[c]];
                                            else
                                                a[G[c]]=z(X[c]);
                                            end;
                                        end;
                                    else
                                        if s<88 then
                                            if s~=87 then
                                                a[N[c]][v[c]]=a[G[c]];
                                            else
                                                a[X[c]]=e;
                                            end;
                                        else
                                            if s==89 then
                                                B=a[N[c]];
                                            else
                                                local f,e,j=N[c],D(X[c],(S(D(y,(S(F(y,29),7))),536870911))),k[4];
                                                local o=D(j[f],223337262);
                                                j[f]=o;
                                                f,j=k[7],o+1;
                                                o=l(f,j);
                                                local k,Z;
                                                if o<128 then
                                                    k,Z=o,j+1;
                                                else
                                                    local L=l(f,j+1);
                                                    if L<128 then
                                                        k,Z=o-128+L*128,j+2;
                                                    else
                                                        local r=l(f,j+2);
                                                        if r<128 then
                                                            k,Z=o-128+(L-128)*16384+r*128,j+3;
                                                        else
                                                            local UE=l(f,j+3);
                                                            k,Z=o-128+(L-128)*128+(r-128)*2097152+UE%128*16384+(UE-UE%128)*2097152,j+4;
                                                        end;
                                                    end;
                                                end;
                                                j,o=e*16843009,Z+k;
                                                local L=o-k%4;
                                                for k=Z,L-1,4 do
                                                    n(f,k,(D(x(f,k),j)));
                                                end;
                                                for k=L,o-1,1 do
                                                    u(f,k,(D(l(f,k),e)));
                                                end;
                                                N[c]=68;
                                                X[c]=94;
                                                G[c]=86;
                                                h[c]=37;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                if s>=67 then
                                    if s<71 then
                                        if s<69 then
                                            if s==68 then
                                                a[G[c]]=v[c]+a[N[c]];
                                            else
                                                i,V,w=q[9],q[8],q[5];
                                                q=q[6];
                                            end;
                                        else
                                            if s~=70 then
                                                c=if X[c]<a[N[c]]then G[c]else c;
                                            else
                                                a[X[c]](O[c],A[c]);
                                            end;
                                        end;
                                    else
                                        if s>=73 then
                                            if s~=74 then
                                                C,g=(D(X[c],(S(D(B,(S(F(B,29),7))),536870911)))),N[c]+1;
                                                for f=1,G[c],1 do
                                                    C=S(D(C,(J(C,13))),536870911);
                                                    C=D(C,(F(C,13)));
                                                    C=S(D(C,(J(C,14))),536870911);
                                                    N[g]=D(N[g],(S(F(C,0),127)));
                                                    X[g]=D(X[g],(S(F(C,7),127)));
                                                    G[g]=D(G[g],(S(F(C,14),127)));
                                                    h[g]=D(h[g],(S(F(C,21),127)));
                                                    g=g+1;
                                                end;
                                                h[c]=37;
                                            else
                                                g,C,_=N[c],X[c],G[c];
                                                I=g+C;
                                                d=a[I];
                                                p=d.n;
                                                R=C+p-1;
                                                d.n=R;
                                                t(d,1,p,C,d);
                                                t(a,g+1,I-1,1,d);
                                                a[g]=M(a[g](E(d,1,d.n)));
                                            end;
                                        else
                                            if s~=72 then
                                                if Y then
                                                    for f in W,Y,nil do
                                                        if Y then
                                                            local v=Y[f];
                                                            if v then
                                                                v[5]=v;
                                                                v[6]=a[f];
                                                                v[4]=6;
                                                                Y[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                if P then
                                                    for f,v in W,P,nil do
                                                        local k=v[6];
                                                        if P then
                                                            local v=P[f];
                                                            if v then
                                                                local w,e=f+k-1,z(k);
                                                                t(a,f,w,1,e);
                                                                v[5]=e;
                                                                v[4]=1;
                                                                P[f]=nil;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                                return A[c];
                                            else
                                                a[N[c]]=a[G[c]]==a[X[c]];
                                            end;
                                        end;
                                    end;
                                else
                                    if s<63 then
                                        if s>=61 then
                                            if s~=62 then
                                                a[X[c]]=O[c]+A[c];
                                            else
                                                g,C,_=G[c],N[c],X[c];
                                                I,d=g+_-1,g+C;
                                                p=a[d];
                                                R=p.n;
                                                b=C+R-1;
                                                p.n=b;
                                                t(p,1,R,C,p);
                                                t(a,g+1,d-1,1,p);
                                                Q=M(a[g](E(p,1,p.n)));
                                                t(Q,1,_,g,a);
                                            end;
                                        else
                                            a[X[c]]=B;
                                        end;
                                    else
                                        if s>=65 then
                                            if s~=66 then
                                                y=a[N[c]];
                                            else
                                                local f,v,k=N[c],G[c],a[X[c]];
                                                local w,Q=S(v,4294967295),S(k,4294967295);
                                                local e,i,V,q=S(w,65535),F(w,16),S(Q,65535),F(Q,16);
                                                v=S(e*V+J(S(e*q+i*V,65535),16),4294967295);
                                                w=nil;
                                                repeat
                                                    k=v%4294967296;
                                                    if k~=k then
                                                        w=0;
                                                        break;
                                                    end;
                                                    w=k-k%1;
                                                until true;
                                                a[f]=w;
                                            end;
                                        else
                                            if s~=64 then
                                                a[N[c]]();
                                            else
                                                a[X[c]]=#a[G[c]];
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    c=c+1;
                end;
            else
            end;
            if K==117 then
                while true do
                    T=X[c];
                    if T>=19 then
                        if T>=29 then
                            if T>=34 then
                                if T<36 then
                                    if T==35 then
                                        for s=N[c],G[c],1 do
                                            a[s]=nil;
                                        end;
                                    else
                                        a[h[c]]=a[G[c]]+N[c];
                                    end;
                                else
                                    if T>=37 then
                                        if T~=38 then
                                            a[G[c]]=y;
                                        else
                                            a[G[c]]=a[N[c]]-m[c];
                                        end;
                                    else
                                        C,g=N[c],h[c]+1;
                                        for s=1,G[c],1 do
                                            C=S(D(C,(J(C,13))),536870911);
                                            C=D(C,(F(C,13)));
                                            C=S(D(C,(J(C,14))),536870911);
                                            N[g]=D(N[g],(S(F(C,0),127)));
                                            G[g]=D(G[g],(S(F(C,7),127)));
                                            h[g]=D(h[g],(S(F(C,14),127)));
                                            X[g]=D(X[g],(S(F(C,21),127)));
                                            g=g+1;
                                        end;
                                        X[c]=22;
                                    end;
                                end;
                            else
                                if T>=31 then
                                    if T>=32 then
                                        if T==33 then
                                            if Y then
                                                for s in W,Y,nil do
                                                    if Y then
                                                        local f=Y[s];
                                                        if f then
                                                            f[5]=f;
                                                            f[6]=a[s];
                                                            f[4]=6;
                                                            Y[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if P then
                                                for s,f in W,P,nil do
                                                    local v=f[6];
                                                    if P then
                                                        local f=P[s];
                                                        if f then
                                                            local k,w=s+v,z(v);
                                                            t(a,s,k-1,1,w);
                                                            f[5]=w;
                                                            f[4]=1;
                                                            P[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        else
                                            if Y then
                                                for s in W,Y,nil do
                                                    if Y then
                                                        local f=Y[s];
                                                        if f then
                                                            f[5]=f;
                                                            f[6]=a[s];
                                                            f[4]=6;
                                                            Y[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if P then
                                                for s,f in W,P,nil do
                                                    local v=f[6];
                                                    if P then
                                                        local f=P[s];
                                                        if f then
                                                            local k=z(v);
                                                            t(a,s,s+v-1,1,k);
                                                            f[5]=k;
                                                            f[4]=1;
                                                            P[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return A[c];
                                        end;
                                    else
                                        a[G[c]]=U[A[c]];
                                    end;elseif T~=30 then
                                    a[N[c]](O[c],m[c]);
                                else
                                    a[h[c]]=not a[G[c]];
                                end;
                            end;
                        else
                            if T>=24 then
                                if T<26 then
                                    if T~=25 then
                                        a[G[c]]=A[c];
                                    else
                                        if Y then
                                            for s in W,Y,nil do
                                                if Y then
                                                    local f=Y[s];
                                                    if f then
                                                        f[5]=f;
                                                        f[6]=a[s];
                                                        f[4]=6;
                                                        Y[s]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        if P then
                                            for s,f in W,P,nil do
                                                local A=f[6];
                                                if P then
                                                    local f=P[s];
                                                    if f then
                                                        local v=z(A);
                                                        t(a,s,s+A-1,1,v);
                                                        f[5]=v;
                                                        f[4]=1;
                                                        P[s]=nil;
                                                    end;
                                                end;
                                            end;
                                        end;
                                        return a[N[c]](E(a[h[c]],1,a[h[c]].n));
                                    end;
                                else
                                    if T>=27 then
                                        if T==28 then
                                            local s=N[c];
                                            if Y then
                                                local f=Y[s];
                                                if f then
                                                    f[5]=f;
                                                    f[6]=a[s];
                                                    f[4]=6;
                                                    Y[s]=nil;
                                                end;
                                            end;
                                        else
                                            a[G[c]]=B;
                                        end;
                                    else
                                        g,C,_=h[c],N[c],G[c];
                                        I,d,p=g+_-1,g+C,M(a[g](E(a,g+1,g+C)));
                                        t(p,1,_,g,a);
                                    end;
                                end;
                            else
                                if T<21 then
                                    if T~=20 then
                                        B=a[N[c]];
                                    else
                                        c=a[N[c]];
                                    end;
                                else
                                    if T<22 then
                                        y=a[N[c]];
                                    else
                                        if T~=23 then
                                         else
                                            g,C,_,I=N[c],G[c],D(B,S(F(B,14),262143),(S(F(B,28),15))),h[c];
                                            d=g<16384 and 7 or(g<2097152 and 14 or 21);
                                            p,R=S(g,J(1,d)-1),F(g,d);
                                            X[c]=D(R,65,(S(F(_,21),127)));
                                            N[c]=D(p,49,(S(_,127)));
                                            G[c]=D(C,67,(S(F(_,7),127)));
                                            h[c]=D(I,43,(S(F(_,14),127)));
                                            c=c-1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        if T<9 then
                            if T>=4 then
                                if T>=6 then
                                    if T>=7 then
                                        if T~=8 then
                                            if Y then
                                                for s in W,Y,nil do
                                                    if Y then
                                                        local f=Y[s];
                                                        if f then
                                                            f[5]=f;
                                                            f[6]=a[s];
                                                            f[4]=6;
                                                            Y[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if P then
                                                for s,f in W,P,nil do
                                                    local A=f[6];
                                                    if P then
                                                        local f=P[s];
                                                        if f then
                                                            local v=z(A);
                                                            t(a,s,s+A-1,1,v);
                                                            f[5]=v;
                                                            f[4]=1;
                                                            P[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return E(a[N[c]],1,a[N[c]].n);
                                        else
                                            C,g=(D(G[c],(S(D(y,(S(F(y,29),7))),536870911)))),N[c]+1;
                                            for s=1,h[c],1 do
                                                C=S(D(C,(J(C,13))),536870911);
                                                C=D(C,(F(C,13)));
                                                C=S(D(C,(J(C,14))),536870911);
                                                N[g]=D(N[g],(S(F(C,0),127)));
                                                G[g]=D(G[g],(S(F(C,7),127)));
                                                h[g]=D(h[g],(S(F(C,14),127)));
                                                X[g]=D(X[g],(S(F(C,21),127)));
                                                g=g+1;
                                            end;
                                            X[c]=22;
                                        end;
                                    else
                                        a[h[c]]=a[N[c]]+a[G[c]];
                                    end;
                                else
                                    if T==5 then
                                        a[G[c]]=N[c]*a[h[c]];
                                    else
                                        g=H[h[c]];
                                        g[5][g[4]]=a[G[c]];
                                    end;
                                end;
                            else
                                if T<2 then
                                    if T==1 then
                                        a[G[c]]();
                                    else
                                        g=H[N[c]];
                                        g[5][g[4]]=O[c];
                                    end;
                                else
                                    if T==3 then
                                        C,g=(D(G[c],(S(D(B,(S(F(B,29),7))),536870911)))),N[c]+1;
                                        for s=1,h[c],1 do
                                            C=S(D(C,(J(C,13))),536870911);
                                            C=D(C,(F(C,13)));
                                            C=S(D(C,(J(C,14))),536870911);
                                            N[g]=D(N[g],(S(F(C,0),127)));
                                            G[g]=D(G[g],(S(F(C,7),127)));
                                            h[g]=D(h[g],(S(F(C,14),127)));
                                            X[g]=D(X[g],(S(F(C,21),127)));
                                            g=g+1;
                                        end;
                                        X[c]=22;
                                    else
                                        a[h[c]]=G[c];
                                    end;
                                end;
                            end;
                        else
                            if T>=14 then
                                if T>=16 then
                                    if T<17 then
                                        U[G[c]]=a[h[c]];
                                    else
                                        if T~=18 then
                                            c=if a[N[c]]then h[c]else G[c];
                                        else
                                            U[m[c]]=a[N[c]];
                                        end;
                                    end;
                                else
                                    if T~=15 then
                                        local s,m,f=N[c],a[h[c]];
                                        repeat
                                            local X=m%4294967296;
                                            if X~=X then
                                                f=0;
                                                break;
                                            end;
                                            f=X-X%1;
                                        until true;
                                        a[s]=f;
                                    else
                                        a[h[c]]=a[N[c]]%G[c];
                                    end;
                                end;
                            else
                                if T<11 then
                                    if T~=10 then
                                        c=G[c];
                                    else
                                        g=H[G[c]];
                                        a[N[c]]=g[5][g[4]];
                                    end;
                                else
                                    if T>=12 then
                                        if T==13 then
                                            if Y then
                                                for s in W,Y,nil do
                                                    if Y then
                                                        local m=Y[s];
                                                        if m then
                                                            m[5]=m;
                                                            m[6]=a[s];
                                                            m[4]=6;
                                                            Y[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if P then
                                                for s,m in W,P,nil do
                                                    local f=m[6];
                                                    if P then
                                                        local m=P[s];
                                                        if m then
                                                            local X=z(f);
                                                            t(a,s,s+f-1,1,X);
                                                            m[5]=X;
                                                            m[4]=1;
                                                            P[s]=nil;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            return a[h[c]];
                                        else
                                            a[N[c]]=a[h[c]];
                                        end;
                                    else
                                        a[h[c]]=U[G[c]];
                                    end;
                                end;
                            end;
                        end;
                    end;
                    c=c+1;
                end;
            end;
        end;
    end;
end